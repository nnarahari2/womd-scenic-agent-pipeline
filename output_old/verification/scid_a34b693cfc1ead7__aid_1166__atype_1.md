# Verification report: scid_a34b693cfc1ead7__aid_1166__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | a34b693cfc1ead7 |
| `ego_id` | 1166 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 999 |
| `related_agent_ids[1]` | 1166 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 2 lanes on the side of the road the ego agent is currently on.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 2 |

**Not specified (null), 13 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 10 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the 1 lane from the left.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1166 |
| `ego.speed_mps` | 10 |
| `ego.motion` | constant speed |
| `ego.lane.description` | 1 lane from the left |
| `ego.lane.index_from_left` | 1 |
| `ego.intersection_state` | approaching |
| `ego.heading.relative_to_intersection` | towards the intersection |

**Not specified (null), 15 fields:** `ego.maneuver`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 14 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Can you specify the position of surrounding agent #0 relative to the ego agent?

**A4:** It is 4 meters on the right and 4 meters behind the ego agent.

**Q5:** Where is surrounding agent #0 in relation to the intersection?

**A5:** It is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** It is 37 meters away from the intersection center.

**Q7:** What is the status of the traffic light for surrounding agent #0?

**A7:** The traffic light for it is green.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 999 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 14 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 4 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 4 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 37 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[0].traffic_controls.traffic_light.state` | green |

**Not specified (null), 19 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will overtake the ego agent because it is traveling faster and is currently behind the ego agent. The green traffic light for surrounding agent #0 indicates it has the right of way to proceed through the intersection without yielding.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue towards the intersection at a constant speed. It will be overtaken by surrounding agent #0, which has a green light and is not required to yield to the ego agent. Therefore, the ego agent will proceed with caution as surrounding agent #0 passes through the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 999 |
| `interactions[0].type` | overtaking |
| `interactions[0].priority_agent` | 999 |
| `interactions[0].ego_action` | Continue toward the intersection at a constant speed and proceed with caution as surrounding agent #0 passes. |
| `interactions[0].surrounding_action` | Overtake the ego agent and proceed through the intersection without yielding. |
| `behaviors.ego.name` | continue |
| `behaviors.ego.parameters.speed` | constant |
| `behaviors.ego.parameters.direction` | toward the intersection |
| `behaviors.ego.parameters.caution` | true |
| `behaviors.surrounding_agents[0].agent_id` | 999 |
| `behaviors.surrounding_agents[0].name` | overtake and proceed through the intersection |
| `behaviors.surrounding_agents[0].parameters.right_of_way` | green light, as stated in the interaction Q&A |
| `behaviors.surrounding_agents[0].parameters.yielding` | false |
| `behaviors.surrounding_agents[0].parameters.relative_speed` | faster than the ego, as stated in the interaction Q&A |
| `behaviors.surrounding_agents[0].parameters.recorded_motion` | decelerating |

**Not specified (null), 4 fields:** `interactions[0].yielding_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
