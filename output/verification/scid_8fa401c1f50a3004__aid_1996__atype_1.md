# Verification report: scid_8fa401c1f50a3004__aid_1996__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 8fa401c1f50a3004 |
| `ego_id` | 1996 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 139 |
| `related_agent_ids[1]` | 1996 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the ego agent's proximity to the intersection center at the current moment?

**A2:** The intersection center is 2.0 meters behind the ego agent, and is 1.0 meters on the right of the ego agent.

**Q3:** Is there a speed bump in the vicinity of the ego agent?

**A3:** Yes, the ego agent is approaching a speed bump 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |
| `environment.intersection_center.behind_m` | 2 |
| `environment.intersection_center.right_m` | 1 |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.left_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 0 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** What is the ego agent's current activity within the intersection?

**A3:** The ego agent is exiting the intersection.

**Q4:** In which direction is the ego agent moving?

**A4:** The ego agent is going straight.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1996 |
| `ego.speed_mps` | 0 |
| `ego.motion` | decelerating |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 2 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 26 meters behind the ego agent, and is 4 meters on the right of the ego agent.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is at the opposite side of the intersection, 24 meters away from the intersection center.

**Q6:** In which direction is surrounding agent #0 heading relative to the ego agent?

**A6:** Surrounding agent #0 is heading left of the ego agent.

**Q7:** What is the intended direction of travel for surrounding agent #0?

**A7:** Surrounding agent #0 is heading towards the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 139 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 2 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 26 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 4 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 24 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are on opposite sides of the intersection and the ego agent is exiting while surrounding agent #0 is approaching.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue exiting the intersection and will soon encounter a speed bump. There are no interactions with surrounding agent #0 as they are not on a collision course and are separated by the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions` | [] |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.upcoming_road_feature` | speed bump |
| `behaviors.surrounding_agents[0].agent_id` | 139 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 1 field:** `behaviors.surrounding_agents[0].name`
