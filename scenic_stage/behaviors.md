# Canonical Behavior Definitions

These definitions are authoritative. Every behavior name in `schema.md` maps to exactly one implementation in `scenic_lib/behaviors.scenic`. LLM-generated scenarios MUST call these library behaviors, not re-implement the logic.

## Constants (defined once in `scenic_lib/behaviors.scenic`)

| Constant | Value | Meaning |
|---|---|---|
| `BRAKE_DECEL` | 4 m/s² | Nominal deceleration for all braking |
| `STOP_BUFFER` | 2 m | Distance before intersection boundary where vehicle stops when yielding |
| `CLEARED_MARGIN` | 15 m | The other vehicle must have driven this far past the intersection boundary (measured as distance travelled from its own spawn point) to count as "cleared" |
| `RESUME_ACCEL` | 2 m/s² | Acceleration back to target_speed after a yield |

Changing these constants changes behavior globally. This is intentional.

---

## `follow_trajectory`

Drive the agent's specified intent at `target_speed` using Scenic's built-in trajectory-following.

- For intersection sites: trajectory is `[approach_lane, connecting_lane, exit_lane]` based on the `intent` field.
- For straight-road sites: trajectory is the specified lane; lane-change intents trigger a scripted lateral maneuver.
- No reactive braking. No awareness of other agents.

---

## `yield_to <agent_id>`

The agent yields right-of-way to `<agent_id>` at the intersection. Implemented as `YieldTo` (the other agent is an adversary) or `YieldToEgo` (an adversary yields to the ego).

**Sequence:**
1. Drive `follow_trajectory` while distance to intersection boundary > `STOP_BUFFER`.
2. When the vehicle is `STOP_BUFFER` meters from the intersection boundary (or already inside it): brake until fully stopped.
3. Hold stop (throttle=0, brake engaged) until `<agent_id>` has driven more than `distance_from_intersection + CLEARED_MARGIN` meters from ITS OWN spawn point.
   - This works even when `<agent_id>` has not reached the intersection yet, and for right turns that never enter the middle of the intersection.
4. Resume trajectory at `target_speed`.

**Arguments:**
- `YieldTo(trajectory, target_speed, other, other_spawn, other_distance_to_intersection, intersection, stop_buffer=STOP_BUFFER)`.
- `YieldToEgo(trajectory, target_speed, ego_spawn, ego_distance_to_intersection, intersection, stop_buffer=STOP_BUFFER)`. The ego is declared last and cannot be passed in, so the behavior reads the global `ego` object.

**Notes:**
- `stop_buffer` (optional, default `STOP_BUFFER` = 2 m) is where the car starts braking, measured from the intersection boundary. A car queued behind another yielding car in the same lane gets a larger value (2 m + 8 m per car ahead) so the cars do not stop on top of each other. All three yield behaviors accept it.
- If `<agent_id>` never moves (a stopped agent), the yielding agent waits until scenario termination.
- The yielding agent ignores everything except `<agent_id>`. To yield to several agents, use the multi-agent form below.

---

## `yield_to <agent_id>, <agent_id>[, ...]`  (multi-agent form)

> Implemented as `YieldToAny` in `scenic_lib/behaviors.scenic`. Needs its own CARLA verification; single-agent `yield_to` uses the verified `YieldTo` / `YieldToEgo`.

Same sequence as `yield_to`, but the agent holds its stop until EVERY listed agent has driven more than its own `distance_from_intersection + CLEARED_MARGIN` meters from its spawn point.

**Arguments:** `YieldToAny(trajectory, target_speed, others, other_spawns, other_distances, intersection, yield_to_ego=False, ego_spawn=None, ego_distance_to_intersection=0)`. The three lists are in the same order and hold only non-ego cars. With `yield_to_ego=True` the ego is added, using `ego_spawn` and `ego_distance_to_intersection`.

**Notes:**
- A listed adversary must have a LOWER number than the yielding adversary (`adversary2` may yield to `adversary1`, not the reverse), because cars are declared in order.
- `yield_to ego` (alone or in a list) is the only supported way for an adversary to refer to the ego.

---

## `brake_when_distance_to <agent_id> <= <meters>`

The agent drives its trajectory until it gets within the specified distance of another agent, then brakes to a stop and remains stopped.

**Sequence:**
1. Drive `follow_trajectory`.
2. Each tick: check `distance(self, <agent_id>) <= <meters>`.
3. When true: brake at `BRAKE_DECEL` to full stop.
4. Remain stopped for the remainder of the scenario.

**Use case:** rear-end avoidance where the agent does NOT resume (e.g., testing whether a following vehicle correctly stops behind a lead vehicle).

---

## `accelerate_to <speed> when <condition>`

The agent's `target_speed` changes to the new value when the condition becomes true. Uses `follow_trajectory` throughout; only the speed setpoint changes.

**Conditions:**
- `distance_to <agent_id> <= <meters>` — agent is within specified distance of another agent
- `distance_to <agent_id> >= <meters>` — agent is at least specified distance from another agent
- `agent <agent_id> has_entered_intersection` — front of `<agent_id>` has crossed intersection boundary
- `agent <agent_id> has_cleared_intersection` — rear of `<agent_id>` is past intersection boundary by `CLEARED_MARGIN`
- `time_elapsed >= <seconds>` — scenario time has passed threshold

**Notes:**
- Condition is checked every tick; the first tick it's true triggers the speed change.
- The change is permanent; no "back to original" is supported.

---

## `stop_at <location>`

The agent drives its trajectory until it reaches a specified location, then brakes to a stop and remains stopped.

**Locations:**
- `stop_line_of_own_approach` — point on own approach lane `STOP_BUFFER` meters before intersection boundary
- `intersection_center` — centroid of intersection polygon

**Sequence:**
1. Drive `follow_trajectory`.
2. Each tick: check distance from vehicle front to target location.
3. When ≤ 0.5 m: brake at `BRAKE_DECEL` to full stop.
4. Remain stopped for remainder of scenario.

---

## `drive_then_brake after <trigger_distance>`

The agent drives its trajectory until it has traveled `<trigger_distance>` meters from its spawn point, then brakes hard and remains stopped for the remainder of the scenario. Used to model adversaries that stop unexpectedly.

**Sequence:**
1. Drive `follow_trajectory` at `target_speed`.
2. Each tick: check `distance(self, spawn_point) >= trigger_distance`.
3. When true: brake at `BRAKE_DECEL` to full stop.
4. Remain stopped for remainder of scenario.

**Notes:**
- `trigger_distance` is Euclidean distance from spawn, not path distance. On a straight road these are equivalent; on a curved path, a vehicle could "travel" a longer path distance while Euclidean distance remains below the threshold. For the locations in our cheat sheet (`PRIMARY_STRAIGHT` and short approach lanes), this distinction is negligible.
- Because the agent is forever stopped after triggering, this behavior cannot be combined with other behaviors in the same scenario for the same agent.

---

## Summary of what each behavior produces

| Behavior | Awareness of others | Ends in motion? | Resumes after stop? |
|---|---|---|---|
| `follow_trajectory` | None | Yes | N/A |
| `yield_to` | One agent | Yes (after wait) | Yes |
| `yield_to a, b, ...` | Several agents | Yes (after wait) | Yes |
| `brake_when_distance_to` | One agent | No | No |
| `accelerate_to ... when ...` | Depends on condition | Yes | N/A |
| `stop_at` | None | No | No |
| `drive_then_brake` | None | No | No |