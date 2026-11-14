# Verification report: scid_8a770397c6ee33b9__aid_563__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 8a770397c6ee33b9 |
| `ego_id` | 563 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 430 |
| `related_agent_ids[1]` | 437 |
| `related_agent_ids[2]` | 563 |
| `related_agent_ids[3]` | 440 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the intersection where the ego agent is currently located?

**A2:** The input does not specify the number of lanes on the ego agent's side of the intersection.

**Q3:** Is there a traffic light present at the intersection, and if so, what is its status for the ego agent?

**A3:** Yes, there is a traffic light, and it is green for the ego agent.

**Q4:** Where is the crosswalk in relation to the ego agent?

**A4:** The crosswalk is 3 meters ahead of the ego agent.

**Q5:** Does the scenario mention the presence of any stop signs or speed bumps?

**A5:** No, there are no stop signs or speed bumps mentioned for the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | green |
| `environment.traffic_controls.stop_sign.present` | false |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 3 |
| `environment.road_features.speed_bump.present` | false |

**Not specified (null), 8 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection center?

**A3:** The ego agent is 24.0 meters in front of and 7.0 meters to the left of the intersection center.

**Q4:** What is the ego agent's current lane?

**A4:** The input does not specify the ego agent's current lane.

**Q5:** In which direction is the ego agent facing?

**A5:** The ego agent is going straight.

**Q6:** What is the status of the traffic light affecting the ego agent?

**A6:** The traffic light is green for the ego agent.

**Q7:** Is there a stop sign or speed bump affecting the ego agent's movement?

**A7:** No, there is no stop sign or speed bump mentioned for the ego agent.

**Q8:** Is the ego agent approaching a crosswalk?

**A8:** Yes, the ego agent is approaching a crosswalk 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 563 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.maneuver` | going straight |
| `ego.position_relative_to_intersection.front_m` | 24.0 |
| `ego.position_relative_to_intersection.left_m` | 7.0 |
| `ego.heading.relative_to_intersection` | going straight |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green |
| `ego.traffic_controls.stop_sign.present` | false |
| `ego.traffic_controls.crosswalk.present` | true |
| `ego.traffic_controls.crosswalk.distance_m` | 3 |
| `ego.traffic_controls.speed_bump.present` | false |

**Not specified (null), 9 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.intersection_state`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** Surrounding agent #0's current speed is 12 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 12 meters behind and 3 meters to the right of the ego agent.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** Surrounding agent #0 is on the same side of the intersection as the ego agent and 37 meters away from the intersection center.

**Q6:** What is the facing direction of surrounding agent #0 relative to the intersection?

**A6:** Surrounding agent #0 is heading towards the intersection.

**Q7:** What is the status of the traffic light for surrounding agent #0?

**A7:** The traffic light is green for surrounding agent #0.

**Q8:** Is there a stop sign or speed bump affecting the movement of surrounding agent #0?

**A8:** No, there is no stop sign or speed bump mentioned for surrounding agent #0.

**Q9:** What type of agent is surrounding agent #1?

**A9:** Surrounding agent #1 is a vehicle.

**Q10:** What is the speed of surrounding agent #1?

**A10:** Surrounding agent #1's current speed is 1 m/s.

**Q11:** What is the motion status of surrounding agent #1?

**A11:** Surrounding agent #1 is decelerating.

**Q12:** Where is surrounding agent #1 in relation to the ego agent?

**A12:** Surrounding agent #1 is 32 meters in front of and 9 meters to the left of the ego agent.

**Q13:** How is surrounding agent #1 positioned in relation to the intersection?

**A13:** Surrounding agent #1 is at the opposite side of the intersection and 8 meters away from the intersection center.

**Q14:** What is the facing direction of surrounding agent #1 relative to the intersection?

**A14:** Surrounding agent #1 is heading towards the intersection.

**Q15:** Is surrounding agent #1 approaching a crosswalk?

**A15:** Yes, surrounding agent #1 is approaching a crosswalk 4 meters ahead.

**Q16:** What type of agent is surrounding agent #3?

**A16:** Surrounding agent #3 is a vehicle.

**Q17:** What is the speed of surrounding agent #3?

**A17:** Surrounding agent #3's current speed is 3 m/s.

**Q18:** What is the motion status of surrounding agent #3?

**A18:** Surrounding agent #3 is decelerating.

**Q19:** Where is surrounding agent #3 in relation to the ego agent?

**A19:** Surrounding agent #3 is 26 meters in front of and 19 meters to the right of the ego agent.

**Q20:** How is surrounding agent #3 positioned in relation to the intersection?

**A20:** Surrounding agent #3 is on the right of the intersection and 27 meters away from the intersection center.

**Q21:** What is the facing direction of surrounding agent #3 relative to the intersection?

**A21:** Surrounding agent #3 is heading towards the intersection.

**Q22:** Is surrounding agent #3 approaching a crosswalk?

**A22:** Yes, surrounding agent #3 is approaching a crosswalk 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 430 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 12 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 3 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 37 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[0].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[0].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | false |
| `surrounding_agents[0].road_features.speed_bump.present` | false |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 437 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 1 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 32 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 9 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 8 |
| `surrounding_agents[1].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 4 |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 440 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 3 |
| `surrounding_agents[2].motion` | decelerating |
| `surrounding_agents[2].intersection_state` | approaching |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 26 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 19 |
| `surrounding_agents[2].position_relative_to_intersection.distance_m` | 27 |
| `surrounding_agents[2].heading.relative_to_intersection` | toward |
| `surrounding_agents[2].road_features.crosswalk.present` | true |
| `surrounding_agents[2].road_features.crosswalk.distance_m` | 3 |

**Not specified (null), 56 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are expected between the ego agent and surrounding agent #0 as they both navigate the intersection?

**A1:** Surrounding agent #0 will follow the ego agent as they are both heading in the same direction and the traffic light is green for both.

**Q2:** How will the ego agent and surrounding agent #1 interact within the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because the ego agent is already exiting the intersection while surrounding agent #1 is still approaching it.

**Q3:** What is the nature of the interaction between the ego agent and surrounding agent #3 at the intersection?

**A3:** Surrounding agent #3 will yield to the ego agent as the ego agent is exiting the intersection and surrounding agent #3 is still approaching it.

**Q4:** What is the anticipated course of action for the ego agent in the near future?

**A4:** The ego agent intends to continue exiting the intersection as it has the right of way with a green traffic light and no stop sign or speed bump to consider. Surrounding agents #0, #1, and #3 will yield to the ego agent as they are either following or still approaching the intersection while the ego agent is already exiting it.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 430 |
| `interactions[0].type` | following |
| `interactions[0].yielding_agent` | surrounding_agent |
| `interactions[0].priority_agent` | ego |
| `interactions[0].leader_agent` | ego |
| `interactions[0].follower_agent` | surrounding_agent |
| `interactions[0].ego_action` | continue exiting the intersection |
| `interactions[0].surrounding_action` | follow the ego vehicle; also described as yielding to the ego vehicle |
| `interactions[1].surrounding_agent_id` | 437 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | surrounding_agent |
| `interactions[1].priority_agent` | ego |
| `interactions[1].ego_action` | continue exiting the intersection |
| `interactions[1].surrounding_action` | yield to the ego vehicle |
| `interactions[2].surrounding_agent_id` | 440 |
| `interactions[2].type` | yielding |
| `interactions[2].yielding_agent` | surrounding_agent |
| `interactions[2].priority_agent` | ego |
| `interactions[2].ego_action` | continue exiting the intersection |
| `interactions[2].surrounding_action` | yield to the ego vehicle |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.right_of_way` | true |
| `behaviors.ego.parameters.traffic_light` | green |
| `behaviors.ego.parameters.stop_sign_present` | false |
| `behaviors.ego.parameters.speed_bump_present` | false |
| `behaviors.ego.parameters.maneuver` | going straight |
| `behaviors.surrounding_agents[0].agent_id` | 430 |
| `behaviors.surrounding_agents[0].name` | follow the ego vehicle |
| `behaviors.surrounding_agents[0].parameters.relative_direction` | same direction |
| `behaviors.surrounding_agents[0].parameters.traffic_light` | green |
| `behaviors.surrounding_agents[0].parameters.also_described_as_yielding` | true |
| `behaviors.surrounding_agents[1].agent_id` | 437 |
| `behaviors.surrounding_agents[1].name` | yield to the ego vehicle |
| `behaviors.surrounding_agents[1].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[1].parameters.ego_is_exiting_intersection` | true |
| `behaviors.surrounding_agents[2].agent_id` | 440 |
| `behaviors.surrounding_agents[2].name` | yield to the ego vehicle |
| `behaviors.surrounding_agents[2].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[2].parameters.ego_is_exiting_intersection` | true |

**Not specified (null), 7 fields:** `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
