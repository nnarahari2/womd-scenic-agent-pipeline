# Agent 2 — Environment Extraction

## Purpose

Agent 2 extracts environment information from the WOMD-Reasoning JSON file.

Agent 2 only looks at:

- `env_q`
- `env_a`

It uses each question in `env_q` together with its matching answer in `env_a`.

Example:

`env_q[0]` goes with `env_a[0]`.

Agent 2 uses these question-answer pairs to fill the `environment` section of the YAML file.

Agent 2 must not guess information that is not provided.


## Input

Agent 2 reads:

- `env_q`
- `env_a`


## Output

Agent 2 only updates:

```yaml
environment:
  intersection_type: null
  lane_count: null
  road_lane_description: null

  traffic_controls:
    traffic_light:
      present: null
      state: null

    stop_sign:
      present: null

  road_features:
    crosswalk:
      present: null
      distance_m: null

    speed_bump:
      present: null
      distance_m: null

  intersection_center:
    front_m: null
    behind_m: null
    left_m: null
    right_m: null