#!/usr/bin/env python3
"""
run_metrics.py - run Scenic files in CARLA and log metrics to a CSV.

Run it from the carla_run folder, with CARLA already running and the
carla-scenic conda env active:

    python run_metrics.py                      # every scid_*.scenic in this folder
    python run_metrics.py 3feee611 ef36a770    # only these scenario ids
    python run_metrics.py --runs 3 6a996c80    # repeat a scenario 3 times
    python run_metrics.py 73eeff15 --cam top --height 70 --min-seconds 15
                                               # record for at least 15 s

For each run it writes one row to metrics.csv:
  - ran / error
  - sim_seconds, ego_distance_m
  - collision (true/false) and with whom
  - min_gap_m: closest edge-to-edge distance between the ego and any other car
  - the ego's heading change vs. what the Scenic file says it should do
  - for each surrounding car: whether the file makes it yield, its peak speed,
    its lowest speed after the peak, and whether it slowed down a lot (yield seen)

Python 3.7 compatible (the carla-scenic env).
"""
import argparse
import csv
import glob
import json
import math
import os
import re
import subprocess
import sys
import time
import traceback

CAR_LENGTH = 4.9   # m, Lincoln MKZ (approx)
CAR_WIDTH = 1.9    # m
TURN_DEG = 90.0
TURN_TOL = 30.0    # +/- degrees counted as "did the maneuver"
YIELD_DIP = 0.5    # car counts as having slowed if it lost >50% of its peak speed
MOVING = 1.0       # m/s, a car with a lower peak speed is "stationary"

COLUMNS = [
    "scenario", "run", "status", "error", "sim_seconds", "ego_distance_m",
    "collision", "collision_with", "min_gap_m", "car_car_overlap",
    "ego_intent_spec", "ego_heading_change_deg", "maneuver_ok",
    "ego_yield", "adversaries", "yields_in_spec", "yields_seen",
]


# ------------------------------------------------------------------ parsing

def read_meta(text):
    """Pull the things we need out of the generated Scenic file."""
    adversaries = re.findall(r"^(adversary\d+)\s*=\s*(?:new\s+)?Car", text, re.M)
    yields = {}
    for name in adversaries:
        block = re.search(r"^%s\s*=\s*(?:new\s+)?Car.*?(?=\n\s*\n|\Z)" % name, text, re.M | re.S)
        yields[name] = bool(block and "YieldTo" in block.group(0))
    ego_block = re.search(r"^ego\s*=\s*(?:new\s+)?Car.*?(?=\n\s*\n|\Z)", text, re.M | re.S)
    yields["ego"] = bool(ego_block and "YieldTo" in ego_block.group(0))
    m = re.search(r"ego_maneuver\s*=\s*Uniform\(\*filter\(lambda m: m\.type is ManeuverType\.(\w+)", text)
    intent = m.group(1) if m else "UNKNOWN"
    return {"adversaries": adversaries, "yields": yields, "ego_intent": intent}


CAMERA_LINES = '''
## CAMERA (appended by run_metrics.py)
def _follow_cam(obj, mode):
    try:
        import carla
        if mode == "top":
            c = intersection.polygon.centroid
            loc = carla.Location(x=c.x, y=-c.y, z=@HEIGHT@)
            rot = carla.Rotation(pitch=-90, yaw=-90, roll=0)
        else:
            t = obj.carlaActor.get_transform()
            fwd = t.get_forward_vector()
            if mode == "driver":
                loc = t.location + carla.Location(x=fwd.x * 1.2, y=fwd.y * 1.2, z=1.4)
                rot = carla.Rotation(pitch=-3, yaw=t.rotation.yaw, roll=0)
            else:
                loc = t.location + carla.Location(x=-fwd.x * 9, y=-fwd.y * 9, z=4.5)
                rot = carla.Rotation(pitch=-18, yaw=t.rotation.yaw, roll=0)
        simulation().world.get_spectator().set_transform(carla.Transform(loc, rot))
    except Exception:
        pass
    return 0
record _follow_cam(@NAME@, "@MODE@") as _cam
'''


def camera_lines(args):
    if not args.follow and args.cam != "top":
        return ""
    return (CAMERA_LINES.replace("@NAME@", args.follow or "ego")
            .replace("@MODE@", args.cam).replace("@HEIGHT@", str(args.height)))


# The generated files stop the run when the ego is more than 60 m from its
# start. --min-seconds keeps the run going until at least that much simulated
# time has passed (and the ego is past 60 m), so slow cars can finish.
TERMINATE_DIST_RE = re.compile(
    r"^terminate when \(distance from ego to ego_spawn\) > ([0-9.]+)[ \t]*$", re.M)
TERMINATE_TIME_RE = re.compile(r"^terminate after ([0-9.]+) seconds[ \t]*$", re.M)


def stretch_termination(text, min_seconds, timestep):
    if not min_seconds:
        return text
    out, n = TERMINATE_DIST_RE.subn(
        lambda m: ("terminate when ((distance from ego to ego_spawn) > %s "
                   "and simulation().currentTime * %s >= %s)"
                   % (m.group(1), timestep, min_seconds)), text)
    out, k = TERMINATE_TIME_RE.subn(
        lambda m: "terminate after %s seconds" % max(float(m.group(1)), min_seconds), out)
    if n + k == 0:
        print("    | note: no 'terminate' line found in this file; --min-seconds ignored")
    else:
        print("    | --min-seconds %s: run will last at least that long" % min_seconds)
    return out


def record_lines(names):
    lines = ["", "## METRICS (appended by run_metrics.py)"]
    for n in names:
        lines.append("record %s.position as %s_pos" % (n, n))
        lines.append("record %s.heading as %s_head" % (n, n))
        lines.append("record %s.speed as %s_spd" % (n, n))
    return "\n".join(lines) + "\n"


# ------------------------------------------------------------------ analysis

def _values(records, key):
    return [v for (_, v) in records[key]]


def _xy(v):
    return (float(v[0]), float(v[1]))


def box(pos, heading):
    """Oriented rectangle for a car at pos facing heading (0 = north, CCW positive)."""
    from shapely.geometry import Polygon
    x, y = pos
    fx, fy = -math.sin(heading), math.cos(heading)
    rx, ry = math.cos(heading), math.sin(heading)
    hl, hw = CAR_LENGTH / 2.0, CAR_WIDTH / 2.0
    pts = []
    for sf, sr in ((1, 1), (1, -1), (-1, -1), (-1, 1)):
        pts.append((x + sf * hl * fx + sr * hw * rx, y + sf * hl * fy + sr * hw * ry))
    return Polygon(pts)


def wrap_deg(a):
    while a > 180.0:
        a -= 360.0
    while a < -180.0:
        a += 360.0
    return a


def expected_change(intent):
    return {"LEFT_TURN": TURN_DEG, "RIGHT_TURN": -TURN_DEG, "STRAIGHT": 0.0}.get(intent)


def drawdown(speeds):
    """Largest drop in speed from any earlier speed: returns (peak_before_drop, low, fraction)."""
    run_max = 0.0
    best = (max(speeds) if speeds else 0.0, max(speeds) if speeds else 0.0, 0.0)
    for v in speeds:
        run_max = max(run_max, v)
        if run_max >= MOVING:
            frac = (run_max - v) / run_max
            if frac > best[2]:
                best = (run_max, v, frac)
    return best


def analyze(records, meta, dt):
    """records: dict name -> [(step, value), ...]. Returns a dict of metrics."""
    names = ["ego"] + meta["adversaries"]
    pos = {n: [_xy(v) for v in _values(records, n + "_pos")] for n in names}
    head = {n: [float(v) for v in _values(records, n + "_head")] for n in names}
    spd = {n: [float(v) for v in _values(records, n + "_spd")] for n in names}
    steps = min(len(pos[n]) for n in names)

    out = {}
    out["sim_seconds"] = round(steps * dt, 1)

    # ego distance driven
    dist = 0.0
    for i in range(1, steps):
        dist += math.hypot(pos["ego"][i][0] - pos["ego"][i - 1][0],
                           pos["ego"][i][1] - pos["ego"][i - 1][1])
    out["ego_distance_m"] = round(dist, 1)

    # heading change vs. what the Scenic file says the ego should do
    change = wrap_deg(math.degrees(head["ego"][steps - 1] - head["ego"][0]))
    out["ego_heading_change_deg"] = round(change, 0)
    want = expected_change(meta["ego_intent"])
    out["maneuver_ok"] = "" if want is None else (abs(wrap_deg(change - want)) <= TURN_TOL)

    # collisions and closest gap
    min_gap = float("inf")
    hit = {}
    for i in range(steps):
        pe = box(pos["ego"][i], head["ego"][i])
        for n in meta["adversaries"]:
            pa = box(pos[n][i], head[n][i])
            if pe.intersects(pa):
                hit[n] = True
                min_gap = 0.0
            else:
                min_gap = min(min_gap, pe.distance(pa))
    # overlap between two surrounding cars (ego is covered above)
    pairs = set()
    advs = meta["adversaries"]
    for i in range(steps):
        boxes = {n: box(pos[n][i], head[n][i]) for n in advs}
        for a in range(len(advs)):
            for b in range(a + 1, len(advs)):
                if boxes[advs[a]].intersects(boxes[advs[b]]):
                    pairs.add("%s+%s" % (advs[a], advs[b]))
    out["car_car_overlap"] = " ".join(sorted(pairs))
    out["collision"] = bool(hit)
    out["collision_with"] = " ".join(sorted(hit))
    out["min_gap_m"] = "" if min_gap == float("inf") else round(min_gap, 1)

    # surrounding cars: speed profile and yield
    parts = []
    yields_in_spec = 0
    yields_seen = 0
    # the ego can yield too (e.g. waits for an oncoming car)
    es = spd["ego"][:steps]
    epeak, elow, edip = drawdown(es)
    ego_yields = meta["yields"].get("ego", False)
    if ego_yields and epeak >= MOVING:
        yields_in_spec += 1
        if edip > YIELD_DIP:
            yields_seen += 1
    out["ego_yield"] = "%s peak=%.1f low=%.1f %s" % (
        "yield" if ego_yields else "no yield", epeak, elow,
        "slowed" if edip > YIELD_DIP else "kept going")
    for n in meta["adversaries"]:
        s = spd[n][:steps]
        peak, low, dip = drawdown(s)
        spec_yield = meta["yields"].get(n, False)
        if peak < MOVING:
            state = "stationary"
        else:
            state = "slowed" if dip > YIELD_DIP else "kept going"
        if spec_yield and peak >= MOVING:
            yields_in_spec += 1
            if dip > YIELD_DIP:
                yields_seen += 1
        parts.append("%s[%s peak=%.1f low=%.1f %s]" % (
            n, "yield" if spec_yield else "follow", peak, low, state))
    out["adversaries"] = " ".join(parts)
    out["yields_in_spec"] = yields_in_spec
    out["yields_seen"] = yields_seen
    return out


# ------------------------------------------------------------------ running

def run_one(path, args, scenic):
    with open(path) as f:
        text = f.read()
    meta = read_meta(text)
    tmp = os.path.join(os.path.dirname(path), "_metrics_tmp_" + os.path.basename(path))
    with open(tmp, "w") as f:
        extra = camera_lines(args)
        text = stretch_termination(text, args.min_seconds, args.timestep)
        f.write(text + record_lines(["ego"] + meta["adversaries"]) + extra)
    sim = None
    try:
        params = {"render": 0, "timestep": args.timestep}
        scenario = scenic.scenarioFromFile(tmp, params=params)
        scene, _ = scenario.generate()
        sim = scenario.getSimulator()
        result = sim.simulate(scene, maxSteps=args.max_steps)
        if result is None:
            raise RuntimeError("simulation was rejected (no result)")
        row = analyze(result.records, meta, args.timestep)
        row["ego_intent_spec"] = meta["ego_intent"]
        row["status"] = "ok"
        return row
    finally:
        try:
            if sim is not None and hasattr(sim, "destroy"):
                sim.destroy()
        except Exception:
            pass
        try:
            os.remove(tmp)
        except OSError:
            pass


def run_isolated(path, args):
    """Run one scenario in a fresh Python process (Scenic caches imports, so a
    second scenario in the same process can fail)."""
    cmd = [sys.executable, os.path.abspath(__file__), "--child", path,
           "--timestep", str(args.timestep), "--max-steps", str(args.max_steps)]
    if args.follow:
        cmd += ["--follow", args.follow]
    cmd += ["--cam", args.cam, "--height", str(args.height),
            "--min-seconds", str(args.min_seconds)]
    proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          universal_newlines=True)
    row = None
    for line in proc.stdout.splitlines():
        if line.startswith("ROW_JSON "):
            row = json.loads(line[len("ROW_JSON "):])
        else:
            print("    | " + line)
    if row is None:
        row = {"status": "error", "error": "child process died (exit %s)" % proc.returncode}
    return row


def child_main(args):
    import scenic
    try:
        row = run_one(args.child, args, scenic)
    except Exception as e:
        traceback.print_exc()
        row = {"status": "error", "error": "%s: %s" % (type(e).__name__, e)}
    print("ROW_JSON " + json.dumps(row, default=str))
    return 0


def find_files(folder, ids):
    if ids:
        files = []
        for i in ids:
            hits = sorted(glob.glob(os.path.join(folder, "scid_%s*.scenic" % i)))
            if not hits:
                print("no file for id %s in %s" % (i, folder))
            files.extend(hits)
        return files
    return sorted(glob.glob(os.path.join(folder, "scid_*.scenic")))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("ids", nargs="*", help="scenario ids (first 8 characters are enough)")
    p.add_argument("--dir", default=".", help="folder with the .scenic files")
    p.add_argument("--runs", type=int, default=1, help="repeat each scenario this many times")
    p.add_argument("--timestep", type=float, default=0.02)
    p.add_argument("--max-steps", type=int, default=6000)
    p.add_argument("--out", default="metrics.csv")
    p.add_argument("--follow", default=None, metavar="CAR",
                   help="move CARLA's view onto this car while it runs, e.g. adversary3 or ego")
    p.add_argument("--cam", default="chase", choices=["chase", "driver", "top"],
                   help="chase = behind the followed car, driver = from its hood, "
                        "top = fixed bird's-eye view above the intersection (north is up)")
    p.add_argument("--height", type=float, default=55.0, help="camera height in metres for --cam top")
    p.add_argument("--min-seconds", type=float, default=0.0,
                   help="keep each run going until at least this many simulated seconds "
                        "(and the ego is past 60 m); 0 = stop as soon as the ego is done")
    p.add_argument("--child", default=None, help=argparse.SUPPRESS)
    args = p.parse_args()

    if args.child:
        return child_main(args)

    files = find_files(args.dir, args.ids)
    if not files:
        print("nothing to run")
        return 1

    rows = []
    with open(args.out, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=COLUMNS)
        w.writeheader()
        for path in files:
            sid = os.path.basename(path)[5:13]
            for r in range(1, args.runs + 1):
                print("=== %s run %d" % (sid, r))
                t0 = time.time()
                row = run_isolated(path, args)
                row["scenario"] = sid
                row["run"] = r
                w.writerow({k: row.get(k, "") for k in COLUMNS})
                f.flush()
                rows.append(row)
                print("    %s  collision=%s  car_overlap=%s  maneuver_ok=%s  min_gap=%s  yields seen %s/%s  (%.0fs)" % (
                    row.get("status"), row.get("collision"), row.get("car_car_overlap") or "none", row.get("maneuver_ok"),
                    row.get("min_gap_m"), row.get("yields_seen"), row.get("yields_in_spec"),
                    time.time() - t0))

    ran = [r for r in rows if r.get("status") == "ok"]
    print("\n========== SUMMARY ==========")
    print("runs: %d, completed: %d, errors: %d" % (len(rows), len(ran), len(rows) - len(ran)))
    print("collisions: %d" % sum(1 for r in ran if r.get("collision")))
    print("runs where two surrounding cars overlap: %d" % sum(1 for r in ran if r.get("car_car_overlap")))
    judged = [r for r in ran if r.get("maneuver_ok") != ""]
    print("ego did the right maneuver: %d / %d" % (sum(1 for r in judged if r["maneuver_ok"]), len(judged)))
    print("yielding cars that slowed: %d / %d" % (
        sum(r.get("yields_seen", 0) for r in ran), sum(r.get("yields_in_spec", 0) for r in ran)))
    print("written to %s" % args.out)
    return 0


if __name__ == "__main__":
    sys.exit(main())