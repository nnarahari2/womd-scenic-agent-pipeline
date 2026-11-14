# Verification report: scid_ad121b23159f59c9__aid_777__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | ad121b23159f59c9 |
| `ego_id` | 777 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 15 |
| `related_agent_ids[1]` | 777 |
| `related_agent_ids[2]` | 5 |
| `related_agent_ids[3]` | 6 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the number of lanes available for the ego agent's side of the road?

**A2:** The number of lanes on the ego agent's side is not specified.

**Q3:** Is there a stop sign present at the intersection for any of the agents?

**A3:** There is no stop sign mentioned for any of the agents.

**Q4:** Where is the crosswalk located in relation to the ego agent?

**A4:** The ego agent is approaching a crosswalk 3 meters ahead.

**Q5:** Are there any speed bumps indicated in the current driving environment?

**A5:** There are no speed bumps mentioned.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 3 |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 5 m/s.

**Q2:** Could you tell me about the ego agent's motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current maneuver?

**A4:** The ego agent is turning left.

**Q5:** What is the status of the traffic light affecting the ego agent?

**A5:** The traffic light for the ego agent is a green arrow.

**Q6:** Is there a stop sign that the ego agent is approaching?

**A6:** There is no stop sign mentioned for the ego agent.

**Q7:** Is the ego agent approaching a crosswalk?

**A7:** Yes, the ego agent is approaching a crosswalk 3 meters ahead.

**Q8:** Is there a speed bump in the ego agent's immediate path?

**A8:** There is no speed bump mentioned for the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 777 |
| `ego.speed_mps` | 5 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green arrow |
| `ego.traffic_controls.crosswalk.present` | true |
| `ego.traffic_controls.crosswalk.distance_m` | 3 |

**Not specified (null), 13 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 2 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 16 meters in front of the ego agent and 10 meters on the right.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** Surrounding agent #0 is on the same side of the intersection as the ego agent and is heading towards the intersection.

**Q6:** What is the direction of surrounding agent #0 in relation to the ego agent?

**A6:** Surrounding agent #0 is heading left of the ego agent.

**Q7:** Is there a traffic light influencing surrounding agent #0?

**A7:** There is no traffic light mentioned for surrounding agent #0.

**Q8:** Is surrounding agent #0 approaching a crosswalk?

**A8:** Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead.

**Q9:** What type of agent is surrounding agent #2?

**A9:** Surrounding agent #2 is a vehicle.

**Q10:** How fast is surrounding agent #2 currently moving?

**A10:** Surrounding agent #2 is not moving.

**Q11:** What is the motion status of surrounding agent #2?

**A11:** Surrounding agent #2 is stationary.

**Q12:** Where is surrounding agent #2 in relation to the ego agent?

**A12:** Surrounding agent #2 is 11 meters on the right of the ego agent and 6 meters in front.

**Q13:** How is surrounding agent #2 positioned with respect to the intersection?

**A13:** Surrounding agent #2 is on the left of the intersection and is 15 meters away from the intersection center.

**Q14:** What is the direction of surrounding agent #2 in relation to the ego agent?

**A14:** Surrounding agent #2 is heading left of the ego agent.

**Q15:** Is there a traffic light influencing surrounding agent #2?

**A15:** There is no traffic light mentioned for surrounding agent #2.

**Q16:** Is surrounding agent #2 approaching a crosswalk?

**A16:** Yes, surrounding agent #2 is approaching a crosswalk 2 meters ahead.

**Q17:** What type of agent is surrounding agent #3?

**A17:** Surrounding agent #3 is a vehicle.

**Q18:** How fast is surrounding agent #3 currently moving?

**A18:** Surrounding agent #3 is not moving.

**Q19:** What is the motion status of surrounding agent #3?

**A19:** Surrounding agent #3 is stationary.

**Q20:** Where is surrounding agent #3 in relation to the ego agent?

**A20:** Surrounding agent #3 is 10 meters in front of the ego agent and 9 meters on the right.

**Q21:** How is surrounding agent #3 positioned with respect to the intersection?

**A21:** Surrounding agent #3 is on the left of the intersection and is 16 meters away from the intersection center.

**Q22:** What is the direction of surrounding agent #3 in relation to the ego agent?

**A22:** Surrounding agent #3 is heading left of the ego agent.

**Q23:** Is there a traffic light influencing surrounding agent #3?

**A23:** There is no traffic light mentioned for surrounding agent #3.

**Q24:** Is surrounding agent #3 approaching a crosswalk?

**A24:** Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead.

**Q25:** Are there any speed bumps in the paths of surrounding agents #0, #2, and #3?

**A25:** There are no speed bumps mentioned for surrounding agents #0, #2, and #3.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 15 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 2 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 16 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 10 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 5 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 6 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 11 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 15 |
| `surrounding_agents[1].heading.relative_to_ego` | left |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 6 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 0 |
| `surrounding_agents[2].motion` | stationary |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 10 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 9 |
| `surrounding_agents[2].position_relative_to_intersection.distance_m` | 16 |
| `surrounding_agents[2].heading.relative_to_ego` | left |
| `surrounding_agents[2].road_features.crosswalk.present` | true |
| `surrounding_agents[2].road_features.crosswalk.distance_m` | 2 |

**Not specified (null), 61 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].intersection_state`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].intersection_state`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What will be the nature of the interaction between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because the ego agent has a green arrow traffic light indicating the right of way to continue its left turn, while surrounding agent #0 is approaching the intersection.

**Q2:** How will the interaction between the ego agent and surrounding agent #2 unfold?

**A2:** Surrounding agent #2 will yield to the ego agent as it is not moving and the ego agent has the right of way with a green arrow traffic light.

**Q3:** What interaction is expected between the ego agent and surrounding agent #3?

**A3:** Surrounding agent #3 will yield to the ego agent as it is stationary and the ego agent is actively exiting the intersection with a green arrow traffic light.

**Q4:** What is the anticipated course of action for the ego agent in the near future?

**A4:** The ego agent intends to complete its left turn and exit the intersection, as indicated by the green arrow traffic light. It will proceed without the need to yield to surrounding agents #0, #2, and #3, as they are either yielding or not moving.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 15 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 15 |
| `interactions[0].priority_agent` | 777 |
| `interactions[0].ego_action` | complete left turn and exit the intersection without yielding |
| `interactions[0].surrounding_action` | yield to the ego |
| `interactions[1].surrounding_agent_id` | 5 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 5 |
| `interactions[1].priority_agent` | 777 |
| `interactions[1].ego_action` | complete left turn and exit the intersection without yielding |
| `interactions[1].surrounding_action` | yield to the ego |
| `interactions[2].surrounding_agent_id` | 6 |
| `interactions[2].type` | yielding |
| `interactions[2].yielding_agent` | 6 |
| `interactions[2].priority_agent` | 777 |
| `interactions[2].ego_action` | complete left turn and exit the intersection without yielding |
| `interactions[2].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | complete left turn and exit the intersection |
| `behaviors.ego.parameters.traffic_light` | green arrow |
| `behaviors.ego.parameters.yield_to_surrounding_agents` | false |
| `behaviors.surrounding_agents[0].agent_id` | 15 |
| `behaviors.surrounding_agents[0].name` | yield to the ego |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 5 |
| `behaviors.surrounding_agents[1].name` | yield to the ego |
| `behaviors.surrounding_agents[1].parameters.current_motion` | stationary |
| `behaviors.surrounding_agents[2].agent_id` | 6 |
| `behaviors.surrounding_agents[2].name` | yield to the ego |
| `behaviors.surrounding_agents[2].parameters.current_motion` | stationary |

**Not specified (null), 9 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
