# Scenario Schema v1

All English scenarios must be written as YAML conforming to this schema before translation to Scenic. This is the contract between the human-authored scenario and the LLM translation pipeline.

## Required top-level sections

Every scenario YAML file must contain:
1. `location`
2. `agents`
3. `interaction`
4. `termination`

Optional:
- `title`, `description`, `source` (metadata)

---

## 1. `location`

```yaml
location:
  map: Town05              # fixed for now
  site: PRIMARY_4WAY       # one of: PRIMARY_4WAY, SECONDARY_4WAY, PRIMARY_STRAIGHT
```

Site names refer to entries in `cheat_sheet.py`. Do not invent new sites.

---

## 2. `agents`

A list. Every agent must specify every field below (no optional fields within an agent).

### For intersection sites (`PRIMARY_4WAY`, `SECONDARY_4WAY`):

```yaml
agents:
  - id: ego                    # must be 'ego' for one agent; others: adversary1, adversary2, ...
    spawn:
      approach: south          # south | east | north | west
      lane: outside            # outside (curb-side) | inside (center-line-side)
      distance_from_intersection: 10    # meters before intersection boundary
    initial_speed: 8           # m/s
    target_speed: 8            # m/s
    intent: straight           # straight | left_turn | right_turn
    vehicle_model: vehicle.lincoln.mkz_2017
```

### For straight-road sites (`PRIMARY_STRAIGHT`):

```yaml
agents:
  - id: ego
    spawn:
      lane: 0                  # lane index per cheat_sheet.py
      distance_from_start: 10  # meters from road start point
    initial_speed: 8
    target_speed: 8
    intent: follow_lane        # follow_lane | change_lane_left | change_lane_right
    vehicle_model: vehicle.lincoln.mkz_2017
```

### Rules

- Exactly one agent must have `id: ego`.
- Adversary IDs are `adversary1`, `adversary2`, etc., in order.
- `left_turn` / `right_turn` are relative to the agent's direction of travel.
- `left_turn` always means "the turn that crosses oncoming traffic."
- Up to 3 adversaries (4 cars in total, one per approach) are supported. More than that is untested.
- Cars on the same `approach` and `lane` must have `distance_from_intersection` values at least 8 m apart, so they do not overlap when spawned.
- Cars are declared in this order: `adversary1`, `adversary2`, ..., then `ego` last.

---

## 3. `interaction`

An ordered list. Every agent must appear exactly once. Each entry is one behavior call.

```yaml
interaction:
  - agent: ego
    behavior: yield_to adversary1
  - agent: adversary1
    behavior: follow_trajectory
```

An entry for a yield behavior may also carry an optional `stop_buffer` (metres). It is written by `to_spec.py` when a yielding car is queued behind another yielding car in the same lane, so the rear car stops further back:

```yaml
  - agent: adversary2
    behavior: yield_to ego
    stop_buffer: 10
```

Leave it out for every other entry. The library default is 2 m.

### Rules for referring to other agents

- Every agent still has exactly one behavior entry.
- An agent may only refer to an adversary with a LOWER number than its own (`adversary2` may refer to `adversary1`, not the reverse). The ego may refer to any adversary.
- An adversary may refer to `ego` only inside `yield_to` (for example `yield_to ego` or `yield_to ego, adversary1`). Other behaviors that name `ego` from an adversary are not supported.

### Supported behaviors (see `behaviors.md` for canonical definitions)

| Behavior | Syntax | Notes |
|---|---|---|
| Follow trajectory | `follow_trajectory` | Drive the intent at target_speed |
| Yield to agent | `yield_to <agent_id>` | Stop before intersection, wait for clearance, resume |
| Yield to several agents | `yield_to <agent_id>, <agent_id>[, ...]` | Same, but waits for all listed agents. Multi-agent form (needs CARLA verification) |
| Brake when close | `brake_when_distance_to <agent_id> <= <meters>` | Stop when close, stay stopped |
| Accelerate conditionally | `accelerate_to <speed> when <condition>` | Change target speed on trigger |
| Stop at point | `stop_at <location>` | Brake and hold at named location |
| Drive then brake | `drive_then_brake after <meters>` | Drive, then suddenly brake after traveling distance |

Conditions for `accelerate_to ... when ...`:
- `distance_to <agent_id> <= <meters>`
- `distance_to <agent_id> >= <meters>`
- `agent <agent_id> has_entered_intersection`
- `agent <agent_id> has_cleared_intersection`
- `time_elapsed >= <seconds>`

Locations for `stop_at`:
- `stop_line_of_own_approach`
- `intersection_center`

---

## 4. `termination`

A list of conditions. Scenario ends when ANY condition is met. Collision termination is always implicitly enabled.

```yaml
termination:
  - distance_traveled: 30      # ego travels N meters past spawn
  - time_elapsed: 30           # seconds (safety timeout)
```

### Supported termination conditions

- `distance_traveled: <meters>` — ego has moved N meters from spawn
- `time_elapsed: <seconds>` — simulation time limit
- `agent_stopped: <seconds>` — scenario ends N seconds after any agent stops moving
- `collision` — always implicitly on; adding explicitly is a no-op but documents intent

---

## 5. Optional metadata

```yaml
title: Yield to vehicle approaching from right
description: >
  Free-text English description. Typically the original pre-schema scenario.
source: user-defined    # or NHTSA #30, etc.
```

---

## Defaults (applied if field is omitted where marked optional)

| Field | Default |
|---|---|
| `vehicle_model` | `vehicle.lincoln.mkz_2017` |
| `initial_speed` | Equals `target_speed` |
| Collision termination | Always on |

No other fields have defaults. Omitting a required field is an error the validator must catch.

---

## Canonical example

```yaml
title: Yield to vehicle approaching from right
description: >
  Ego is 10m from a 4-way intersection approaching from south. Adversary
  approaches same intersection from west (ego's right). Ego yields.

location:
  map: Town05
  site: PRIMARY_4WAY

agents:
  - id: ego
    spawn:
      approach: south
      lane: inside
      distance_from_intersection: 10
    initial_speed: 8
    target_speed: 8
    intent: straight
    vehicle_model: vehicle.lincoln.mkz_2017

  - id: adversary1
    spawn:
      approach: west
      lane: outside
      distance_from_intersection: 15
    initial_speed: 8
    target_speed: 8
    intent: straight
    vehicle_model: vehicle.lincoln.mkz_2017

interaction:
  - agent: ego
    behavior: yield_to adversary1
  - agent: adversary1
    behavior: follow_trajectory

termination:
  - distance_traveled: 30
  - time_elapsed: 30
```