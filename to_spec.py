"""
to_spec.py - convert a pipeline YAML (output of Agents 1-4) into the old
"scenario spec" YAML that the Scenic translator expects (schema.md v1).

This is a deterministic adapter: no LLM call. Every default or guess it makes
is recorded in the spec's `description`, so you can see what the source YAML
did not say.

Usage:
    python to_spec.py output/yaml/<file>.yaml [more.yaml ...] [--out output/spec]
    python to_spec.py                      # all YAMLs in output/yaml/

From another script:
    from to_spec import convert_file
    spec_path, notes = convert_file(yaml_path)      # spec_path is None if skipped

Mapping (see the notes the script writes for what it actually did):
  - Ego always spawns on the SOUTH approach (heading north). Other cars are
    placed relative to that: same direction -> south, opposite direction ->
    north, heading left of ego -> east approach, heading right of ego -> west.
  - Spawn distance = straight-line distance from the car to the intersection
    centre, computed from the front/behind/left/right numbers.
  - Cars already exiting/past the intersection, u-turns and extra cars
    (more than 3) are skipped and logged.
  - Behaviors come from interactions (yielding_agent / priority_agent).
    Everything that is not a yield becomes follow_trajectory.
  - Maneuver text written by the agents ("turning right", "left turn", ...) is
    mapped to straight / left_turn / right_turn / u_turn by normalize_maneuver.
"""

import argparse
import math
import re
import sys
from pathlib import Path

import yaml

DEFAULT_SPEED = 8.0          # m/s, used when speed is missing
DEFAULT_DISTANCE = 15.0      # m from intersection, used when position is missing
MIN_DISTANCE = 4.0
MAX_DISTANCE = 45.0
STOP_BUFFER = 2.0            # m, stop distance used by the yield behaviors (library default)
QUEUE_GAP = 8.0              # m, extra stop distance for each yielding car already queued ahead in the same lane
MIN_GAP = 8.0                # m between cars on the same approach + lane
MAX_ADVERSARIES = 3
VEHICLE_MODEL = "vehicle.lincoln.mkz_2017"

DEFAULT_IN_DIR = Path("output/yaml")
DEFAULT_OUT_DIR = Path("output/spec")


class Unsupported(Exception):
    """The scenario cannot be expressed with the old Scenic library."""


# ---------------------------------------------------------------------------
# small helpers
# ---------------------------------------------------------------------------

def num(value):
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        return None
    return float(value)


def is_stationary(agent):
    """True when the YAML says the car is not moving (stationary, stopped, not moving)."""
    motion = str(agent.get("motion") or "").strip().lower().replace("_", " ")
    return motion in ("stationary", "not moving", "stopped", "standing still")


def get(d, *keys):
    for key in keys:
        if not isinstance(d, dict):
            return None
        d = d.get(key)
    return d


def clean(x):
    """Whole numbers print as ints in the spec."""
    x = round(float(x), 1)
    return int(x) if x == int(x) else x


def normalize_maneuver(value):
    """Map the agents' free text to straight / left_turn / right_turn / u_turn.
    Returns None if the text does not say (or is null)."""
    if value is None:
        return None
    text = str(value).lower().replace("-", " ").replace("_", " ")
    if "u turn" in text or "uturn" in text:
        return "u_turn"
    if "left" in text:
        return "left_turn"
    if "right" in text:
        return "right_turn"
    if "straight" in text:
        return "straight"
    return None


def offset_in_ego_frame(pos):
    """(forward, right) offset from ego, or None if there is no usable number."""
    if not isinstance(pos, dict):
        return None
    front, behind = num(pos.get("front_m")), num(pos.get("behind_m"))
    right, left = num(pos.get("right_m")), num(pos.get("left_m"))
    if front is None and behind is None and right is None and left is None:
        return None
    forward = (front or 0.0) - (behind or 0.0)
    side = (right or 0.0) - (left or 0.0)
    return forward, side


# ---------------------------------------------------------------------------
# conversion
# ---------------------------------------------------------------------------

def check_site(data, notes):
    text = get(data, "environment", "intersection_type")
    if text is None:
        notes.append("intersection_type missing: assumed 4-way (PRIMARY_4WAY)")
        return
    low = str(text).lower()
    if "4" in low or "four" in low:
        return
    raise Unsupported(f"intersection type '{text}' is not a 4-way intersection")


def ego_spawn(data, notes):
    ego = data.get("ego") or {}
    state = ego.get("intersection_state")
    if state in ("exiting", "past"):
        raise Unsupported(f"ego is already {state} the intersection")

    offset = offset_in_ego_frame(ego.get("position_relative_to_intersection"))
    from_env = False
    if offset is None:
        offset = offset_in_ego_frame(get(data, "environment", "intersection_center"))
        from_env = offset is not None
    if offset is not None:
        forward, side = offset
        distance = math.hypot(forward, side)
        source = "the environment's intersection center numbers" if from_env else "front/side numbers"
        notes.append(f"ego distance {clean(distance)} m from the intersection (from {source})")
    elif num(get(ego, "position_relative_to_intersection", "distance_m")) is not None:
        distance = num(get(ego, "position_relative_to_intersection", "distance_m"))
        notes.append(f"ego distance {clean(distance)} m (distance_m)")
    else:
        distance = DEFAULT_DISTANCE
        notes.append(f"ego distance missing: used default {clean(DEFAULT_DISTANCE)} m")

    distance, clamped = clamp(distance)
    if clamped:
        notes.append(f"ego distance clamped to {clean(distance)} m")

    maneuver = normalize_maneuver(ego.get("maneuver"))
    if maneuver == "u_turn":
        raise Unsupported("ego makes a u-turn")
    if maneuver in ("straight", "left_turn", "right_turn"):
        intent = maneuver
    else:
        intent = "straight"
        notes.append("ego maneuver missing: assumed straight")

    lane_left = get(ego, "lane", "index_from_left")
    lane_right = get(ego, "lane", "index_from_right")
    if lane_left == 1:
        lane = "inside"
    elif lane_left is not None or lane_right is not None:
        lane = "outside"
    elif intent == "left_turn":
        lane = "inside"
        notes.append("ego lane missing: assumed inside (the lane that allows a left turn)")
    else:
        lane = "outside"
        notes.append("ego lane missing: assumed outside")
    if intent == "left_turn" and lane == "outside":
        lane = "inside"
        notes.append("ego turns left, so its lane was set to inside (the outside lane has no left turn)")

    speed = num(ego.get("speed_mps"))
    if speed is None:
        speed = DEFAULT_SPEED
        notes.append(f"ego speed missing: used default {clean(DEFAULT_SPEED)} m/s")

    return {
        "approach": "south", "lane": lane, "distance": distance,
        "speed": speed, "intent": intent, "offset": offset,
        "inside": state == "inside",
    }


def clamp(distance):
    clamped = min(max(distance, MIN_DISTANCE), MAX_DISTANCE)
    return clamped, clamped != distance


def choose_approach(agent, ego_lane):
    """Return (approach, lane, reason) or None if the car cannot be placed."""
    heading = get(agent, "heading", "relative_to_ego")
    relation = get(agent, "lane", "relationship_to_ego_lane")
    side = get(agent, "position_relative_to_intersection", "side")
    offset = offset_in_ego_frame(agent.get("position_relative_to_ego"))
    lane_left = get(agent, "lane", "index_from_left")
    lane_right = get(agent, "lane", "index_from_right")

    approach = None
    if heading == "same_direction":
        approach = "south"
    elif heading == "opposite_direction":
        approach = "north"
    elif heading == "left":
        approach = "east"      # moving toward ego's left = coming from the east
    elif heading == "right":
        approach = "west"
    elif relation in ("same", "adjacent"):
        approach = "south"
    elif relation == "opposite":
        approach = "north"
    elif relation == "cross":
        if offset is not None and offset[1] < 0:
            approach = "west"
        else:
            approach = "east"
    elif side == "same_side_as_ego":
        approach = "south"
    elif side == "opposite_side":
        approach = "north"
    elif side == "left_of_intersection":
        approach = "west"
    elif side == "right_of_intersection":
        approach = "east"
    if approach is None:
        return None

    if relation == "same":
        lane = ego_lane
    elif relation == "adjacent":
        lane = "outside" if ego_lane == "inside" else "inside"
    elif lane_left == 1:
        lane = "inside"
    elif lane_left is not None or lane_right is not None:
        lane = "outside"
    else:
        lane = "inside"
    return approach, lane


def agent_distance(agent, ego):
    """Distance from the intersection centre for a surrounding agent."""
    own = num(get(agent, "position_relative_to_intersection", "distance_m"))
    offset = offset_in_ego_frame(agent.get("position_relative_to_ego"))
    if offset is not None and ego["offset"] is not None:
        # vector from the intersection centre to the car, in the ego's frame
        dx = offset[0] - ego["offset"][0]
        dy = offset[1] - ego["offset"][1]
        return math.hypot(dx, dy), "from position relative to ego"
    if own is not None:
        return own, "from distance_m"
    if offset is not None and ego.get("inside"):
        # the ego is inside the intersection, so its own position is about the centre
        return math.hypot(offset[0], offset[1]), "assuming the ego is at the intersection centre"
    return None, None


def build_agents(data, ego, notes):
    """Return a list of adversary dicts (not yet numbered)."""
    candidates = []
    for agent in data.get("surrounding_agents") or []:
        aid = agent.get("id")
        label = f"car {aid}"
        if aid is None:
            notes.append(f"skipped agent #{agent.get('agent_number')}: no car id (pedestrian or other, not supported)")
            continue
        if agent.get("type") not in (None, "vehicle"):
            notes.append(f"skipped {label}: type {agent.get('type')} is not a vehicle")
            continue
        if agent.get("intersection_state") in ("exiting", "past"):
            notes.append(f"skipped {label}: already {agent['intersection_state']} the intersection")
            continue
        maneuver = normalize_maneuver(agent.get("maneuver"))
        if maneuver == "u_turn":
            notes.append(f"skipped {label}: u-turn is not supported")
            continue
        placement = choose_approach(agent, ego["lane"])
        if placement is None:
            notes.append(f"skipped {label}: cannot tell which approach it is on")
            continue
        approach, lane = placement
        distance, how = agent_distance(agent, ego)
        if how and how.startswith("assuming"):
            notes.append(f"{label} distance {clean(distance)} m (assumed the ego is at the intersection centre)")
        if distance is None:
            distance = DEFAULT_DISTANCE
            notes.append(f"{label} distance missing: used default {clean(DEFAULT_DISTANCE)} m")
        distance, clamped = clamp(distance)
        if clamped:
            notes.append(f"{label} distance clamped to {clean(distance)} m")
        speed = num(agent.get("speed_mps"))
        if is_stationary(agent):
            speed = 0.0
            notes.append(f"{label} is stationary in the YAML: speed set to 0 m/s")
        elif speed is None:
            speed = DEFAULT_SPEED
            notes.append(f"{label} speed missing: used default {clean(DEFAULT_SPEED)} m/s")
        if maneuver in ("straight", "left_turn", "right_turn"):
            intent = maneuver
        else:
            intent = "straight"
            notes.append(f"{label} maneuver missing: assumed straight")
        candidates.append({
            "src_id": agent.get("id"), "approach": approach, "lane": lane,
            "distance": distance, "speed": speed, "intent": intent,
        })

    # keep the nearest cars if there are too many
    candidates.sort(key=lambda c: c["distance"])
    if len(candidates) > MAX_ADVERSARIES:
        for c in candidates[MAX_ADVERSARIES:]:
            notes.append(f"skipped car {c['src_id']}: only {MAX_ADVERSARIES} surrounding cars are supported")
        candidates = candidates[:MAX_ADVERSARIES]
    return candidates


def space_out(ego, cars, notes):
    """Make cars on the same approach+lane at least MIN_GAP metres apart."""
    occupied = {(ego["approach"], ego["lane"]): [ego["distance"]]}
    for car in sorted(cars, key=lambda c: c["distance"]):
        key = (car["approach"], car["lane"])
        taken = occupied.setdefault(key, [])
        moved = False
        changed = True
        while changed:
            changed = False
            for t in taken:
                if abs(car["distance"] - t) < MIN_GAP - 1e-6:
                    car["distance"] = t + MIN_GAP
                    moved = True
                    changed = True
        if car["distance"] > MAX_DISTANCE:
            raise Unsupported(f"no room to place car {car['src_id']} on {key[0]} {key[1]} lane")
        if moved:
            notes.append(
                f"car {car['src_id']} moved to {clean(car['distance'])} m to keep {clean(MIN_GAP)} m from other cars in its lane"
            )
        taken.append(car["distance"])


def limit_to_car_ahead(cars, notes):
    """Keep a car from driving into the car ahead of it in the same approach+lane.

    The yield behaviors have no car-following: every car just drives its own
    trajectory at its own target speed. So, for cars in the same lane (closest to
    the junction first):
      - behind a STATIONARY car: the car is made stationary too, since it would
        otherwise drive straight into it;
      - behind a slower MOVING car: its speed is lowered to that car's speed.
    """
    groups = {}
    for car in cars:
        groups.setdefault((car["approach"], car["lane"]), []).append(car)
    for group in groups.values():
        lead_speed = None
        blocked = False
        for car in sorted(group, key=lambda c: c["distance"]):
            if blocked and car["speed"] >= 1.0:
                notes.append(
                    f"car {car['src_id']} is behind a stationary car in its lane: made stationary "
                    f"(speed {clean(car['speed'])} -> 0 m/s) so it does not drive into it"
                )
                car["speed"] = 0.0
            elif lead_speed is not None and car["speed"] > lead_speed:
                notes.append(
                    f"car {car['src_id']} is behind a slower car in its lane: speed lowered from "
                    f"{clean(car['speed'])} to {clean(lead_speed)} m/s so it does not run into it"
                )
                car["speed"] = lead_speed
            if car["speed"] < 1.0:
                blocked = True
            else:
                lead_speed = car["speed"] if lead_speed is None else min(lead_speed, car["speed"])


def read_agent_id(value, item, data, ego_id):
    """The agents sometimes write a word instead of a car number in an
    interaction ("ego", "surrounding_agent", "surrounding agent #2"). Turn
    those into the real car id. Anything else is returned unchanged."""
    text = str(value).strip()
    low = text.lower().replace("_", " ")
    if low in ("ego", "ego agent", "ego vehicle", "ego car"):
        return str(ego_id)
    if low in ("surrounding agent", "surrounding"):
        sid = item.get("surrounding_agent_id")
        return str(sid) if sid is not None else text
    m = re.match(r"^surrounding agent\s*#?\s*(\d+)$", low)
    if m:
        for agent in data.get("surrounding_agents") or []:
            if str(agent.get("agent_number")) == m.group(1) and agent.get("id") is not None:
                return str(agent["id"])
    return text


def yield_relations(data, ego_id, kept_ids, notes):
    """{agent_id: [ids it yields to]} using only ego and kept cars."""
    valid = {str(ego_id)} | {str(k) for k in kept_ids}
    relations = {}
    for item in data.get("interactions") or []:
        yielding, priority = item.get("yielding_agent"), item.get("priority_agent")
        if yielding is None or priority is None:
            if item.get("type") == "yielding":
                notes.append(f"ignored yield {yielding} -> {priority}: yielding or priority agent is empty in the YAML")
            continue
        y, p = str(yielding), str(priority)
        y_new = read_agent_id(yielding, item, data, ego_id)
        p_new = read_agent_id(priority, item, data, ego_id)
        if (y_new, p_new) != (y, p):
            notes.append(f"yield {y} -> {p} read as car {y_new} -> car {p_new}")
            y, p = y_new, p_new
        if y not in valid or p not in valid or y == p:
            notes.append(f"ignored yield {y} -> {p}: one of the cars is not in the scenario")
            continue
        if y in relations.get(p, []):
            notes.append(f"ignored yield {y} -> {p}: {p} already yields to {y} (would deadlock)")
            continue
        relations.setdefault(y, [])
        if p not in relations[y]:
            relations[y].append(p)
    return relations


def order_adversaries(cars, relations):
    """Number cars so that a car only refers to lower-numbered adversaries."""
    ids = [str(c["src_id"]) for c in cars]
    by_id = {str(c["src_id"]): c for c in cars}
    ordered, placed = [], set()
    remaining = list(ids)
    while remaining:
        progress = False
        for cid in list(remaining):
            deps = [d for d in relations.get(cid, []) if d in by_id]
            if all(d in placed for d in deps):
                ordered.append(by_id[cid])
                placed.add(cid)
                remaining.remove(cid)
                progress = True
        if not progress:           # cycle: place the rest in current order
            for cid in remaining:
                ordered.append(by_id[cid])
            break
    return ordered


def queue_buffers(agents, behaviors):
    """{agent_name: stop_buffer} for yielding cars that are queued behind another
    moving yielding car in the same approach+lane.

    Each such car stops QUEUE_GAP metres earlier for every moving yielding car ahead
    of it, so the cars do not stop on the same spot. Cars that never move (speed
    below 1 m/s) need no buffer and do not count as a car ahead.
    """
    out = {}
    stationary = {a["id"]: (a.get("target_speed") or 0) < 1.0 for a in agents}
    for a in agents:
        if not behaviors.get(a["id"], "").startswith("yield_to") or stationary.get(a["id"]):
            continue
        key = (a["spawn"]["approach"], a["spawn"]["lane"])
        ahead = [
            b for b in agents
            if b is not a
            and (b["spawn"]["approach"], b["spawn"]["lane"]) == key
            and b["spawn"]["distance_from_intersection"] < a["spawn"]["distance_from_intersection"]
            and behaviors.get(b["id"], "").startswith("yield_to")
            and not stationary.get(b["id"])
        ]
        if ahead:
            out[a["id"]] = clean(STOP_BUFFER + QUEUE_GAP * len(ahead))
    return out


def convert(data):
    """Return (spec dict, notes). Raises Unsupported if the scenario is out of scope."""
    notes = []
    if not isinstance(data, dict):
        raise Unsupported("YAML is not a dictionary")
    check_site(data, notes)
    ego = ego_spawn(data, notes)
    cars = build_agents(data, ego, notes)
    space_out(ego, cars, notes)
    limit_to_car_ahead(cars, notes)

    ego_id = get(data, "ego", "id")
    relations = yield_relations(data, ego_id, [c["src_id"] for c in cars], notes)
    cars = order_adversaries(cars, relations)

    names = {str(ego_id): "ego"}
    for index, car in enumerate(cars, start=1):
        car["name"] = f"adversary{index}"
        names[str(car["src_id"])] = car["name"]

    # build behaviors
    behaviors = {}
    for agent_id, name in names.items():
        targets = []
        for target in relations.get(agent_id, []):
            target_name = names[target]
            if name != "ego" and target_name != "ego" and int(target_name[9:]) >= int(name[9:]):
                notes.append(f"{name} cannot refer to {target_name}: dropped that yield")
                continue
            targets.append(target_name)
        behaviors[name] = f"yield_to {', '.join(targets)}" if targets else "follow_trajectory"

    def agent_block(name, info):
        return {
            "id": name,
            "spawn": {
                "approach": info["approach"],
                "lane": info["lane"],
                "distance_from_intersection": clean(info["distance"]),
            },
            "initial_speed": clean(info["speed"]),
            "target_speed": clean(info["speed"]),
            "intent": info["intent"],
            "vehicle_model": VEHICLE_MODEL,
        }

    agents = [agent_block("ego", ego)] + [agent_block(c["name"], c) for c in cars]
    interaction = [{"agent": a["id"], "behavior": behaviors[a["id"]]} for a in agents]
    buffers = queue_buffers(agents, behaviors)
    for entry in interaction:
        if entry["agent"] in buffers:
            entry["stop_buffer"] = buffers[entry["agent"]]
            notes.append(
                f"{entry['agent']} queues behind another yielding car in its lane: "
                f"stops {clean(buffers[entry['agent']])} m before the intersection instead of {clean(STOP_BUFFER)} m"
            )

    sid = get(data, "scenario", "sid")
    description = (
        f"Auto-generated from pipeline YAML (scenario {sid}). "
        + "Assumptions: " + "; ".join(notes) + "."
        if notes else f"Auto-generated from pipeline YAML (scenario {sid})."
    )
    spec = {
        "title": f"WOMD scenario {sid}",
        "description": description,
        "location": {"map": "Town05", "site": "PRIMARY_4WAY"},
        "agents": agents,
        "interaction": interaction,
        "termination": [{"distance_traveled": 30}, {"time_elapsed": 30}],
    }
    return spec, notes


def convert_file(yaml_path, out_dir=DEFAULT_OUT_DIR):
    """
    Convert one pipeline YAML and write the spec to out_dir/<name>.yaml.
    Returns (spec_path, notes); spec_path is None if the scenario was skipped
    (the reason is then the only entry in notes).
    """
    yaml_path = Path(yaml_path)
    data = yaml.safe_load(yaml_path.read_text(encoding="utf-8"))
    try:
        spec, notes = convert(data)
    except Unsupported as reason:
        return None, [f"skipped scenario: {reason}"]
    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    spec_path = out_dir / f"{yaml_path.stem}.yaml"
    spec_path.write_text(
        yaml.safe_dump(spec, sort_keys=False, allow_unicode=True, width=88),
        encoding="utf-8",
    )
    return spec_path, notes


def main():
    parser = argparse.ArgumentParser(description="Pipeline YAML -> Scenic spec YAML")
    parser.add_argument("yaml_files", nargs="*", type=Path)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT_DIR)
    args = parser.parse_args()

    files = args.yaml_files or sorted(DEFAULT_IN_DIR.glob("*.yaml"))
    if not files:
        sys.exit(f"No YAML files found in {DEFAULT_IN_DIR}")

    made = skipped = 0
    for path in files:
        spec_path, notes = convert_file(path, args.out)
        if spec_path is None:
            skipped += 1
            print(f"SKIP  {path.name}: {notes[0]}")
        else:
            made += 1
            print(f"OK    {path.name} -> {spec_path}")
            for note in notes:
                print(f"        - {note}")
    print(f"\n{made} spec(s) written, {skipped} skipped")


if __name__ == "__main__":
    main()