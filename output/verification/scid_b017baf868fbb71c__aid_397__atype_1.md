# Verification report: scid_b017baf868fbb71c__aid_397__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | b017baf868fbb71c |
| `ego_id` | 397 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 397 |
| `related_agent_ids[1]` | 352 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There are 4 stop signs in the intersection.

**Q3:** Is there a crosswalk in the vicinity of the ego agent?

**A3:** The ego agent is approaching a crosswalk 2 meters ahead.

**Q4:** Is the ego agent approaching any other traffic calming features?

**A4:** The ego agent is approaching a speed bump 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 2 |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |

**Not specified (null), 9 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 11 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** It is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** It is going straight.

**Q5:** How far is the ego agent from the intersection center?

**A5:** The intersection center is 14.0 meters in front of the ego agent.

**Q6:** Is the ego agent approaching any traffic control devices?

**A6:** The ego agent is approaching a stop sign 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 397 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.position_relative_to_intersection.front_m` | 14.0 |
| `ego.position_relative_to_intersection.distance_m` | 14.0 |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #1?

**A1:** Surrounding agent #1 is a vehicle.

**Q2:** What is the current speed of surrounding agent #1?

**A2:** It is not moving.

**Q3:** What is the motion status of surrounding agent #1?

**A3:** It is stationary.

**Q4:** Where is surrounding agent #1 located in relation to the ego agent?

**A4:** It is 15 meters on the left of the ego agent and 12 meters behind the ego agent.

**Q5:** What is the position of surrounding agent #1 with respect to the intersection?

**A5:** It is on the same side of the intersection as the ego agent and 29 meters away from the intersection center.

**Q6:** What direction is surrounding agent #1 facing in relation to the ego agent?

**A6:** It is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 352 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 15 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 29 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 23 fields:** `surrounding_agents[0].speed_mps`, `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #1 as they navigate the intersection?

**A1:** Surrounding agent #1 will have no interaction with the ego agent as it is stationary and not in the path of the ego agent which is exiting the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue exiting the intersection. It will pass the stop sign, crosswalk, and speed bump that are ahead. Since surrounding agent #1 is stationary and not in its path, the ego agent does not need to respond to it and will proceed with exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions` | [] |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.maneuver` | going straight |
| `behaviors.ego.parameters.actions[0]` | pass the stop sign |
| `behaviors.ego.parameters.actions[1]` | pass the crosswalk |
| `behaviors.ego.parameters.actions[2]` | pass the speed bump |
| `behaviors.ego.parameters.response_to_surrounding_agent_1` | none needed |
| `behaviors.surrounding_agents[0].agent_id` | 352 |
| `behaviors.surrounding_agents[0].name` | stationary; no interaction with the ego |
| `behaviors.surrounding_agents[0].parameters` | {} |
