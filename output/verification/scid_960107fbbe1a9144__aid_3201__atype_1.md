# Verification report: scid_960107fbbe1a9144__aid_3201__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 960107fbbe1a9144 |
| `ego_id` | 3201 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1278 |
| `related_agent_ids[1]` | 1300 |
| `related_agent_ids[2]` | 3201 |
| `related_agent_ids[3]` | 1297 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is one stop sign at the intersection.

**Q3:** Where is the stop sign located in relation to the intersection?

**A3:** The stop sign is on the left of the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 4 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current lane position?

**A4:** The ego agent's current lane position is not specified.

**Q5:** Which direction is the ego agent facing?

**A5:** The ego agent is going straight.

**Q6:** Is there a stop sign affecting the ego agent's movement?

**A6:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 3201 |
| `ego.speed_mps` | 4 |
| `ego.motion` | decelerating |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | false |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** The speed of surrounding agent #0 is 19 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 4 meters on the right and 2 meters behind the ego agent.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** Surrounding agent #0 is heading towards the intersection on the same side as the ego agent.

**Q6:** What is the lane position of surrounding agent #0?

**A6:** The lane position of surrounding agent #0 is not specified.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the speed of surrounding agent #1?

**A8:** The speed of surrounding agent #1 is 1 m/s.

**Q9:** What is the motion status of surrounding agent #1?

**A9:** Surrounding agent #1 is moving at a constant speed.

**Q10:** Where is surrounding agent #1 in relation to the ego agent?

**A10:** Surrounding agent #1 is 39 meters in front and 16 meters on the left of the ego agent.

**Q11:** How is surrounding agent #1 positioned in relation to the intersection?

**A11:** Surrounding agent #1 is heading towards the intersection on the left of the intersection.

**Q12:** What is the lane position of surrounding agent #1?

**A12:** The lane position of surrounding agent #1 is not specified.

**Q13:** Is there a stop sign affecting the movement of surrounding agent #1?

**A13:** Yes, surrounding agent #1 is at a stop sign.

**Q14:** What type of agent is surrounding agent #3?

**A14:** Surrounding agent #3 is a vehicle.

**Q15:** What is the speed of surrounding agent #3?

**A15:** Surrounding agent #3 is not moving.

**Q16:** What is the motion status of surrounding agent #3?

**A16:** Surrounding agent #3 is stationary.

**Q17:** Where is surrounding agent #3 in relation to the ego agent?

**A17:** Surrounding agent #3 is 22 meters in front and 19 meters on the right of the ego agent.

**Q18:** How is surrounding agent #3 positioned in relation to the intersection?

**A18:** Surrounding agent #3 is departing from the intersection on the right of the intersection.

**Q19:** What is the lane position of surrounding agent #3?

**A19:** The lane position of surrounding agent #3 is not specified.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1278 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 19 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 2 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 4 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 1300 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 1 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 39 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 16 |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 1297 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].motion` | stationary |
| `surrounding_agents[2].intersection_state` | exiting |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 22 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 19 |
| `surrounding_agents[2].heading.relative_to_intersection` | away |

**Not specified (null), 68 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].speed_mps`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will overtake the ego agent as it is moving faster and is currently behind the ego agent.

**Q2:** How will the ego agent and surrounding agent #1 interact as they navigate the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because it is at a stop sign and the ego agent is not.

**Q3:** What is the nature of the interaction between the ego agent and surrounding agent #3?

**A3:** There will be no interaction between the ego agent and surrounding agent #3 as surrounding agent #3 is stationary and not in the path of the ego agent.

**Q4:** What is the intended course of action for the ego agent in the near future?

**A4:** The ego agent intends to continue exiting the intersection. It will not be affected by the stop sign as there is none on its side. Surrounding agent #0 will overtake it, and surrounding agent #1 will yield to it due to the stop sign. Surrounding agent #3 is stationary and will not interact with the ego agent. Therefore, the ego agent will proceed straight through the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1278 |
| `interactions[0].type` | overtaking |
| `interactions[0].ego_action` | proceed straight through the intersection |
| `interactions[0].surrounding_action` | overtake the ego agent |
| `interactions[1].surrounding_agent_id` | 1300 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 1300 |
| `interactions[1].priority_agent` | 3201 |
| `interactions[1].ego_action` | proceed straight through the intersection |
| `interactions[1].surrounding_action` | yield to the ego agent because it is at a stop sign |
| `interactions[2].surrounding_agent_id` | 1297 |
| `interactions[2].type` | no interaction |
| `interactions[2].ego_action` | proceed straight through the intersection |
| `interactions[2].surrounding_action` | no interaction; stationary and not in the ego agent's path |
| `behaviors.ego.name` | proceed straight through the intersection |
| `behaviors.ego.parameters.action` | continue exiting the intersection |
| `behaviors.ego.parameters.maneuver` | going straight |
| `behaviors.surrounding_agents[0].agent_id` | 1278 |
| `behaviors.surrounding_agents[0].name` | overtake the ego agent |
| `behaviors.surrounding_agents[0].parameters.reason` | moving faster and currently behind the ego agent |
| `behaviors.surrounding_agents[1].agent_id` | 1300 |
| `behaviors.surrounding_agents[1].name` | yield to the ego agent |
| `behaviors.surrounding_agents[1].parameters.reason` | at a stop sign while the ego agent is not |
| `behaviors.surrounding_agents[2].agent_id` | 1297 |
| `behaviors.surrounding_agents[2].name` | no interaction |
| `behaviors.surrounding_agents[2].parameters.reason` | stationary and not in the ego agent's path |

**Not specified (null), 13 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
