# Canonical Behavior Definitions

These definitions are authoritative. Every behavior name in `schema.md` maps to exactly one implementation in `scenic_lib/behaviors.scenic`. LLM-generated scenarios MUST call these library behaviors, not re-implement the logic.

## Constants (defined once in `scenic_lib/behaviors.scenic`)

| Constant | Value | Meaning |
|---|---|---|
| `BRAKE_DECEL` | 4 m/s² | Nominal deceleration for all braking |
| `STOP_BUFFER` | 2 m | Distance before intersection boundary where vehicle stops when yielding |
| `CLEARED_MARGIN` | 1 m | Rear of other vehicle must be this far past intersection boundary to count as "cleared" |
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

The agent yields right-of-way to `<agent_id>` at the intersection.

**Sequence:**
1. Drive `follow_trajectory` while distance to intersection boundary > `STOP_BUFFER`.
2. When front of vehicle is `STOP_BUFFER` meters from intersection boundary: brake at `BRAKE_DECEL` until fully stopped.
3. Hold stop (throttle=0, brake engaged) until `<agent_id>` has fully cleared the intersection.
   - "Fully cleared" = rear of `<agent_id>` is more than `CLEARED_MARGIN` meters past the intersection boundary on its exit side.
4. Resume trajectory, accelerating at `RESUME_ACCEL` back to `target_speed`.

**Notes:**
- If `<agent_id>` never enters the intersection (e.g., stopped agent), the yielding agent will wait indefinitely until scenario termination.
- The yielding agent ignores everything except `<agent_id>` for the purpose of this behavior. To yield to several agents, use the multi-agent form below.

---

## `yield_to <agent_id>, <agent_id>[, ...]`  (multi-agent form)

> Added after the verified v1 set. Implemented as `YieldToAny` in `scenic_lib/behaviors.scenic`. Needs its own CARLA verification; `yield_to <agent_id>` with a single agent still uses the verified `YieldTo`.

Same sequence as `yield_to`, but the agent holds its stop until NONE of the listed agents is in or at the intersection.

**Sequence:**
1. Drive `follow_trajectory` while distance to intersection boundary > `STOP_BUFFER`.
2. At `STOP_BUFFER` meters from the intersection boundary: brake at `BRAKE_DECEL` until fully stopped.
3. Hold stop while ANY listed agent is within `CLEARED_MARGIN` of the intersection (the same test `yield_to` uses, applied to every listed agent).
4. Resume trajectory, accelerating back to `target_speed`.

**Notes:**
- A non-ego agent can yield to `ego` by listing `ego` (for example `yield_to ego` or `yield_to ego, adversary1`). The translator passes `yield_to_ego=True` for this, because the ego is declared last and cannot be named when the adversary is built.
- A listed adversary must have a LOWER number than the yielding adversary (`adversary2` may yield to `adversary1`, not the reverse), because cars are declared in order.
- `yield_to ego` is the only supported way for an adversary to refer to the ego. `brake_when_distance_to ego`, `accelerate_to ... ego` and similar are not supported for adversaries.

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
