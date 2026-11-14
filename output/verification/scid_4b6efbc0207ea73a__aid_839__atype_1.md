# Verification report: scid_4b6efbc0207ea73a__aid_839__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 4b6efbc0207ea73a |
| `ego_id` | 839 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 757 |
| `related_agent_ids[1]` | 839 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is one stop sign at the intersection.

**Q3:** Is there a crosswalk in the vicinity of the intersection?

**A3:** Yes, there is a crosswalk.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.crosswalk.present` | true |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** The ego agent is going straight.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 839 |
| `ego.speed_mps` | 11 |
| `ego.motion` | moving at a constant speed |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | false |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0 is not moving.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is stationary.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** Surrounding agent #0 is 21 meters in front of the ego agent and 13 meters on the left.

**Q5:** How far is surrounding agent #0 from the intersection center?

**A5:** Surrounding agent #0 is 9 meters away from the intersection center.

**Q6:** What is the facing direction of surrounding agent #0 relative to the ego agent?

**A6:** Surrounding agent #0 is heading right of the ego agent.

**Q7:** Is surrounding agent #0 at a stop sign?

**A7:** Yes, surrounding agent #0 is at a stop sign.

**Q8:** Is surrounding agent #0 approaching a crosswalk?

**A8:** Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 757 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 21 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 13 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 9 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 2 |

**Not specified (null), 21 fields:** `surrounding_agents[0].speed_mps`, `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because it is at a stop sign and not moving while the ego agent is already inside the intersection and moving at a constant speed.

**Q2:** What is the ego agent's plan in the immediate future?

**A2:** The ego agent intends to continue exiting the intersection. Since there is no stop sign on its side and surrounding agent #0 is at a stop sign and not moving, the ego agent will proceed without the need to yield.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 757 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 757 |
| `interactions[0].priority_agent` | 839 |
| `interactions[0].ego_action` | continue exiting the intersection without yielding |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 757 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
