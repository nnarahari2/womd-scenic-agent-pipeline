# Verification report: scid_260f58b6316d6d0d__aid_782__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 260f58b6316d6d0d |
| `ego_id` | 782 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 203 |
| `related_agent_ids[1]` | 782 |
| `related_agent_ids[2]` | 188 |
| `related_agent_ids[3]` | 202 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** In what manner is the ego agent interacting with the intersection?

**A2:** It is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |

**Not specified (null), 14 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 3 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** It is decelerating.

**Q3:** What maneuver is the ego agent currently executing?

**A3:** It is turning right.

**Q4:** Where is the ego agent in relation to the intersection center?

**A4:** The intersection center is 18.0 meters behind the ego agent, and is 4.0 meters on the left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 782 |
| `ego.speed_mps` | 3 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | exiting |
| `ego.position_relative_to_intersection.behind_m` | 18.0 |
| `ego.position_relative_to_intersection.left_m` | 4.0 |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** It is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Its current speed is 3 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 10 meters on the right of the ego agent, and is 2 meters behind the ego agent.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** It is in the intersection.

**Q6:** What type of agent is surrounding agent #2?

**A6:** It is a vehicle.

**Q7:** Can you tell me the speed of surrounding agent #2?

**A7:** It is not moving.

**Q8:** Where is surrounding agent #2 located in relation to the ego agent?

**A8:** It is 15 meters on the right of the ego agent, and is 14 meters behind the ego agent.

**Q9:** What is the position of surrounding agent #2 with respect to the intersection?

**A9:** It is in the intersection.

**Q10:** What type of agent is surrounding agent #3?

**A10:** It is a vehicle.

**Q11:** What is the current speed of surrounding agent #3?

**A11:** It is not moving.

**Q12:** Where is surrounding agent #3 in relation to the ego agent?

**A12:** It is 18 meters on the right of the ego agent, and is 13 meters behind the ego agent.

**Q13:** What is the position of surrounding agent #3 with respect to the intersection?

**A13:** It is in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 203 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 3 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 2 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 10 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 188 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 14 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 15 |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 202 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].motion` | stationary |
| `surrounding_agents[2].intersection_state` | inside |
| `surrounding_agents[2].position_relative_to_ego.behind_m` | 13 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 18 |

**Not specified (null), 74 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].speed_mps`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].speed_mps`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.front_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are both in the intersection but will be on different paths after the ego agent completes its right turn.

**Q2:** Considering their current positions and statuses, how will surrounding agent #2 interact with the ego agent?

**A2:** Surrounding agent #2 will not interact with the ego agent as it is not moving and the ego agent is departing from the intersection.

**Q3:** What kind of interaction will occur between the ego agent and surrounding agent #3?

**A3:** Surrounding agent #3 will not interact with the ego agent as it is not moving and the ego agent is departing from the intersection.

**Q4:** What is the ego agent's next move in this driving scenario?

**A4:** The ego agent intends to complete its right turn and exit the intersection. Since surrounding agents #2 and #3 are not moving and are positioned behind the ego agent, they will not influence its immediate actions. Surrounding agent #0 is also in the intersection but on a different path, so the ego agent will not need to respond to it either. Therefore, the ego agent will continue to decelerate and complete its right turn to exit the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 203 |
| `interactions[0].type` | no interaction |
| `interactions[0].ego_action` | complete right turn and exit the intersection while continuing to decelerate |
| `interactions[0].surrounding_action` | will be on a different path after the ego completes its right turn |
| `interactions[1].surrounding_agent_id` | 188 |
| `interactions[1].type` | no interaction |
| `interactions[1].ego_action` | depart from the intersection while continuing to decelerate and complete the right turn |
| `interactions[1].surrounding_action` | stationary |
| `interactions[2].surrounding_agent_id` | 202 |
| `interactions[2].type` | no interaction |
| `interactions[2].ego_action` | depart from the intersection while continuing to decelerate and complete the right turn |
| `interactions[2].surrounding_action` | stationary |
| `behaviors.ego.name` | continue decelerating and complete the right turn to exit the intersection |
| `behaviors.ego.parameters.motion` | decelerating |
| `behaviors.ego.parameters.maneuver` | turning right |
| `behaviors.ego.parameters.speed_mps` | 3 |
| `behaviors.surrounding_agents[0].agent_id` | 203 |
| `behaviors.surrounding_agents[0].name` | no interaction with the ego |
| `behaviors.surrounding_agents[0].parameters.reason` | different paths after the ego completes its right turn |
| `behaviors.surrounding_agents[0].parameters.motion` | constant_speed |
| `behaviors.surrounding_agents[0].parameters.speed_mps` | 3 |
| `behaviors.surrounding_agents[1].agent_id` | 188 |
| `behaviors.surrounding_agents[1].name` | no interaction with the ego |
| `behaviors.surrounding_agents[1].parameters.motion` | stationary |
| `behaviors.surrounding_agents[1].parameters.position` | behind the ego |
| `behaviors.surrounding_agents[2].agent_id` | 202 |
| `behaviors.surrounding_agents[2].name` | no interaction with the ego |
| `behaviors.surrounding_agents[2].parameters.motion` | stationary |
| `behaviors.surrounding_agents[2].parameters.position` | behind the ego |

**Not specified (null), 15 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
