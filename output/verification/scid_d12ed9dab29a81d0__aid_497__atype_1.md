# Verification report: scid_d12ed9dab29a81d0__aid_497__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | d12ed9dab29a81d0 |
| `ego_id` | 497 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 358 |
| `related_agent_ids[1]` | 497 |
| `related_agent_ids[2]` | 377 |
| `related_agent_ids[3]` | 379 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is 1 stop sign at the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 18 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** The ego agent is going straight.

**Q5:** Is there a stop sign affecting the ego agent's movement?

**A5:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 497 |
| `ego.speed_mps` | 18 |
| `ego.motion` | moving at a constant speed |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | false |
| `ego.future_action` | continue exiting the intersection at a constant speed |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** Surrounding agent #0's current speed is 18 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 20 meters behind the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is on the left of the intersection.

**Q6:** What is the facing direction of surrounding agent #0 relative to the intersection?

**A6:** Surrounding agent #0 is heading towards the intersection.

**Q7:** What type of agent is surrounding agent #2?

**A7:** Surrounding agent #2 is a vehicle.

**Q8:** What is the speed of surrounding agent #2?

**A8:** Surrounding agent #2's current speed is 13 m/s.

**Q9:** What is the motion status of surrounding agent #2?

**A9:** Surrounding agent #2 is moving at a constant speed.

**Q10:** Where is surrounding agent #2 in relation to the ego agent?

**A10:** Surrounding agent #2 is 29 meters in front of the ego agent.

**Q11:** What is the position of surrounding agent #2 in relation to the intersection?

**A11:** Surrounding agent #2 is on the right of the intersection.

**Q12:** What is the facing direction of surrounding agent #2 relative to the intersection?

**A12:** Surrounding agent #2 is heading towards the intersection.

**Q13:** What type of agent is surrounding agent #3?

**A13:** Surrounding agent #3 is a vehicle.

**Q14:** What is the speed of surrounding agent #3?

**A14:** Surrounding agent #3's current speed is 14 m/s.

**Q15:** What is the motion status of surrounding agent #3?

**A15:** Surrounding agent #3 is accelerating.

**Q16:** Where is surrounding agent #3 in relation to the ego agent?

**A16:** Surrounding agent #3 is 41 meters in front of the ego agent.

**Q17:** What is the position of surrounding agent #3 in relation to the intersection?

**A17:** Surrounding agent #3 is on the right of the intersection.

**Q18:** What is the facing direction of surrounding agent #3 relative to the intersection?

**A18:** Surrounding agent #3 is heading towards the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 358 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 18 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 20 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 377 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 13 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 29 |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].heading.relative_to_ego` | opposite_direction |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 379 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 14 |
| `surrounding_agents[2].motion` | accelerating |
| `surrounding_agents[2].intersection_state` | approaching |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 41 |
| `surrounding_agents[2].heading.relative_to_intersection` | toward |
| `surrounding_agents[2].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 68 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.right_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they both exit the intersection?

**A1:** Surrounding agent #0 will follow the ego agent as they are both on the same lane and heading in the same direction at a constant speed.

**Q2:** Considering their trajectories and positions, what interactions will occur between the ego agent and surrounding agent #2?

**A2:** There will be no interaction between the ego agent and surrounding agent #2 as they are heading in opposite directions and the ego agent is exiting the intersection while surrounding agent #2 is approaching it.

**Q3:** How will the ego agent and surrounding agent #3 interact given their current and future positions?

**A3:** Surrounding agent #3 will have no interaction with the ego agent as they are heading in opposite directions and the ego agent is exiting the intersection while surrounding agent #3 is approaching it.

**Q4:** What is the ego agent's plan of action for the immediate future?

**A4:** The ego agent intends to continue exiting the intersection at a constant speed since there are no stop signs affecting its movement and no interactions requiring it to yield or change its course.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 358 |
| `interactions[0].type` | following |
| `interactions[0].leader_agent` | 497 |
| `interactions[0].follower_agent` | 358 |
| `interactions[0].ego_action` | continue exiting the intersection at a constant speed |
| `interactions[0].surrounding_action` | follow the ego at a constant speed |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.motion` | constant_speed |
| `behaviors.ego.parameters.speed_mps` | 18 |
| `behaviors.surrounding_agents[0].agent_id` | 358 |
| `behaviors.surrounding_agents[0].name` | follow the ego |
| `behaviors.surrounding_agents[0].parameters.motion` | constant_speed |
| `behaviors.surrounding_agents[0].parameters.speed_mps` | 18 |
| `behaviors.surrounding_agents[1].agent_id` | 377 |
| `behaviors.surrounding_agents[1].name` | no interaction |
| `behaviors.surrounding_agents[1].parameters` | {} |
| `behaviors.surrounding_agents[2].agent_id` | 379 |
| `behaviors.surrounding_agents[2].name` | no interaction |
| `behaviors.surrounding_agents[2].parameters` | {} |

**Not specified (null), 3 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].collision_risk`
