# Verification report: scid_320b998f9b591ecd__aid_2186__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 320b998f9b591ecd |
| `ego_id` | 2186 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 2026 |
| `related_agent_ids[1]` | 2186 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There is only one lane in the ego agent's direction.

**Q3:** Is there a speed bump present on the road for the ego agent?

**A3:** Yes, there is a speed bump.

**Q4:** Where is the speed bump located relative to the ego agent?

**A4:** The speed bump is 3 meters ahead of the ego agent.

**Q5:** Does a stop sign exist within the intersection for the ego agent?

**A5:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way intersection |
| `environment.lane_count` | 1 |
| `environment.traffic_controls.stop_sign.present` | false |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 3 |

**Not specified (null), 10 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 5 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** How far is the ego agent from the intersection center?

**A4:** The intersection center is 12.0 meters in front of the ego agent.

**Q5:** What is the ego agent's position in terms of lanes?

**A5:** The ego agent is on the only lane in this direction.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2186 |
| `ego.speed_mps` | 5 |
| `ego.motion` | moving at a constant speed |
| `ego.lane.description` | only lane in this direction |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 12.0 |
| `ego.position_relative_to_intersection.distance_m` | 12.0 |
| `ego.heading.relative_to_intersection` | towards |

**Not specified (null), 14 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0's current speed is 0 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** Surrounding agent #0 is 17 meters in front of the ego agent and 9 meters on the left.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** Surrounding agent #0 is at the opposite side of the intersection.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** Surrounding agent #0 is 6 meters away from the intersection center.

**Q7:** What is the facing direction of surrounding agent #0 with respect to the intersection?

**A7:** Surrounding agent #0 is heading towards the intersection.

**Q8:** What is the facing direction of surrounding agent #0 with respect to the ego agent?

**A8:** Surrounding agent #0 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 2026 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 17 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 9 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 21 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because they are on opposite sides of the intersection and surrounding agent #0 is not moving while the ego agent is proceeding through the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue through the intersection at a constant speed. It will pass over the speed bump and proceed without the need to stop, as there is no stop sign on its side. Surrounding agent #0 will yield to the ego agent since it is not moving and the ego agent has the right of way in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 2026 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 2026 |
| `interactions[0].priority_agent` | 2186 |
| `interactions[0].ego_action` | continue through the intersection at a constant speed, pass over the speed bump, and proceed without stopping |
| `interactions[0].surrounding_action` | yield to the ego agent while not moving |
| `behaviors.ego.name` | continue through the intersection |
| `behaviors.ego.parameters.speed` | constant |
| `behaviors.ego.parameters.stop` | false |
| `behaviors.ego.parameters.speed_bump` | pass over |
| `behaviors.surrounding_agents[0].agent_id` | 2026 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | not moving |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
