# Verification report: scid_9a2724950eb49dc2__aid_1081__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 9a2724950eb49dc2 |
| `ego_id` | 1081 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 3 |
| `related_agent_ids[1]` | 1081 |
| `related_agent_ids[2]` | 1 |
| `related_agent_ids[3]` | 4 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the intersection where the ego agent is currently located?

**A2:** The input does not specify the number of lanes on the side of the intersection where the ego agent is located.

**Q3:** Is there a traffic light present at the intersection for the ego agent?

**A3:** Yes, there is a traffic light for the ego agent.

**Q4:** What is the current status of the traffic light for the ego agent?

**A4:** The traffic light for the ego agent is green.

**Q5:** Is there a crosswalk that the ego agent is approaching?

**A5:** The input does not specify a crosswalk for the ego agent.

**Q6:** Are there any speed bumps mentioned in the current driving scenario for the ego agent?

**A6:** No, there are no speed bumps mentioned for the ego agent.

**Q7:** Is there a stop sign present at the intersection for the ego agent?

**A7:** No, there is no stop sign mentioned for the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | green |
| `environment.traffic_controls.stop_sign.present` | false |
| `environment.road_features.speed_bump.present` | false |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 16 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Can you tell me the ego agent's current position in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent facing?

**A4:** The ego agent is going straight.

**Q5:** What is the influence of the traffic light on the ego agent's movement?

**A5:** The traffic light is green, which allows the ego agent to proceed.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1081 |
| `ego.speed_mps` | 16 |
| `ego.motion` | accelerating |
| `ego.maneuver` | straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 15 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 3 meters on the right and 1 meter behind the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is on the same side of the intersection as the ego agent and is heading towards the intersection.

**Q6:** What is the current status of the traffic light for surrounding agent #0?

**A6:** The traffic light for surrounding agent #0 is green.

**Q7:** What type of agent is surrounding agent #2?

**A7:** Surrounding agent #2 is a vehicle.

**Q8:** How fast is surrounding agent #2 currently moving?

**A8:** Surrounding agent #2's current speed is 2 m/s.

**Q9:** What is the motion status of surrounding agent #2?

**A9:** Surrounding agent #2 is accelerating.

**Q10:** Where is surrounding agent #2 in relation to the ego agent?

**A10:** Surrounding agent #2 is 13 meters behind and 3 meters on the left of the ego agent.

**Q11:** What is the position of surrounding agent #2 in relation to the intersection?

**A11:** Surrounding agent #2 is on the same side of the intersection as the ego agent and is heading towards the intersection.

**Q12:** What is the current status of the traffic light for surrounding agent #2?

**A12:** The traffic light for surrounding agent #2 is green.

**Q13:** Is surrounding agent #2 approaching a crosswalk?

**A13:** Yes, surrounding agent #2 is approaching a crosswalk 2 meters ahead.

**Q14:** What type of agent is surrounding agent #3?

**A14:** Surrounding agent #3 is a vehicle.

**Q15:** How fast is surrounding agent #3 currently moving?

**A15:** Surrounding agent #3's current speed is 3 m/s.

**Q16:** What is the motion status of surrounding agent #3?

**A16:** Surrounding agent #3 is decelerating.

**Q17:** Where is surrounding agent #3 in relation to the ego agent?

**A17:** Surrounding agent #3 is 29 meters in front and 7 meters on the left of the ego agent.

**Q18:** What is the position of surrounding agent #3 in relation to the intersection?

**A18:** Surrounding agent #3 is at the opposite side of the intersection and is heading towards the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 3 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 15 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 1 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 3 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[0].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[0].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 1 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 2 |
| `surrounding_agents[1].motion` | accelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 13 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 3 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[1].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 4 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 3 |
| `surrounding_agents[2].motion` | decelerating |
| `surrounding_agents[2].intersection_state` | approaching |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 29 |
| `surrounding_agents[2].position_relative_to_ego.left_m` | 7 |
| `surrounding_agents[2].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[2].heading.relative_to_intersection` | toward |

**Not specified (null), 59 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.right_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will overtake the ego agent as they are both heading in the same direction and surrounding agent #0 is accelerating faster than the ego agent.

**Q2:** Can you predict the interaction between the ego agent and surrounding agent #2?

**A2:** Surrounding agent #2 will follow the ego agent as they are both heading towards the intersection on the same side and surrounding agent #2 is behind the ego agent.

**Q3:** What kind of interaction is expected between the ego agent and surrounding agent #3?

**A3:** Surrounding agent #3 will yield to the ego agent because they are on opposite sides of the intersection and surrounding agent #3 is decelerating while the ego agent is accelerating and already in the intersection.

**Q4:** What is the ego agent's next move in this driving scenario?

**A4:** The ego agent intends to continue exiting the intersection as it has the right of way with a green traffic light. Surrounding agent #0 will overtake it, and surrounding agent #2 will follow it. Surrounding agent #3 will yield to the ego agent as it is on the opposite side of the intersection and the ego agent is already in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 3 |
| `interactions[0].type` | overtaking |
| `interactions[0].ego_action` | continue exiting the intersection |
| `interactions[0].surrounding_action` | overtake the ego |
| `interactions[1].surrounding_agent_id` | 1 |
| `interactions[1].type` | following |
| `interactions[1].leader_agent` | 1081 |
| `interactions[1].follower_agent` | 1 |
| `interactions[1].ego_action` | continue exiting the intersection |
| `interactions[1].surrounding_action` | follow the ego |
| `interactions[2].surrounding_agent_id` | 4 |
| `interactions[2].type` | yielding |
| `interactions[2].yielding_agent` | 4 |
| `interactions[2].priority_agent` | 1081 |
| `interactions[2].ego_action` | continue exiting the intersection |
| `interactions[2].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.right_of_way` | true |
| `behaviors.ego.parameters.traffic_light` | green |
| `behaviors.surrounding_agents[0].agent_id` | 3 |
| `behaviors.surrounding_agents[0].name` | overtake the ego |
| `behaviors.surrounding_agents[0].parameters.same_direction_as_ego` | true |
| `behaviors.surrounding_agents[0].parameters.stated_accelerating_faster_than_ego` | true |
| `behaviors.surrounding_agents[1].agent_id` | 1 |
| `behaviors.surrounding_agents[1].name` | follow the ego |
| `behaviors.surrounding_agents[1].parameters.behind_ego` | true |
| `behaviors.surrounding_agents[1].parameters.heading_toward_intersection` | true |
| `behaviors.surrounding_agents[1].parameters.same_side_of_intersection_as_ego` | true |
| `behaviors.surrounding_agents[2].agent_id` | 4 |
| `behaviors.surrounding_agents[2].name` | yield to the ego |
| `behaviors.surrounding_agents[2].parameters.opposite_side_of_intersection` | true |
| `behaviors.surrounding_agents[2].parameters.decelerating` | true |

**Not specified (null), 11 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].collision_risk`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
