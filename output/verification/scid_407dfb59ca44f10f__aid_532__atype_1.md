# Verification report: scid_407dfb59ca44f10f__aid_532__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 407dfb59ca44f10f |
| `ego_id` | 532 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 511 |
| `related_agent_ids[1]` | 515 |
| `related_agent_ids[2]` | 532 |
| `related_agent_ids[3]` | 530 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 200 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** The number of lanes on the ego agent's side is not specified.

**Q3:** Is there a stop sign present at the intersection?

**A3:** Yes, there is a stop sign at the intersection.

**Q4:** Where is the stop sign located in relation to the intersection?

**A4:** The stop sign is on the left of the intersection.

**Q5:** For which direction is the stop sign intended?

**A5:** The stop sign is intended for vehicles heading right of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 9 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent facing?

**A4:** The ego agent is going straight.

**Q5:** Is there a stop sign affecting the ego agent's movement?

**A5:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 532 |
| `ego.speed_mps` | 9 |
| `ego.motion` | constant speed |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | false |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 16 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 27 meters behind and 3 meters on the right of the ego agent.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** Surrounding agent #0 is heading towards the intersection on the same side as the ego agent.

**Q6:** What is the facing direction of surrounding agent #0 to the intersection?

**A6:** Surrounding agent #0 is heading in the same direction as the ego agent.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the current speed of surrounding agent #1?

**A8:** Surrounding agent #1's current speed is 0 m/s.

**Q9:** Can you describe the motion status of surrounding agent #1?

**A9:** Surrounding agent #1 is decelerating.

**Q10:** Where is surrounding agent #1 located in relation to the ego agent?

**A10:** Surrounding agent #1 is 15 meters on the left and 13 meters in front of the ego agent.

**Q11:** How is surrounding agent #1 positioned with respect to the intersection?

**A11:** Surrounding agent #1 is heading towards the intersection on the left of the intersection.

**Q12:** What is the facing direction of surrounding agent #1 to the intersection?

**A12:** Surrounding agent #1 is heading right of the ego agent.

**Q13:** Is there a stop sign affecting the movement of surrounding agent #1?

**A13:** Yes, surrounding agent #1 is at a stop sign.

**Q14:** What type of agent is surrounding agent #200?

**A14:** Surrounding agent #200 is a pedestrian.

**Q15:** What is the speed of surrounding agent #200?

**A15:** Surrounding agent #200's current speed is 1 m/s.

**Q16:** What is the motion status of surrounding agent #200?

**A16:** Surrounding agent #200 is moving at a constant speed.

**Q17:** Where is surrounding agent #200 in relation to the ego agent?

**A17:** Surrounding agent #200 is 16 meters behind and 14 meters on the left of the ego agent.

**Q18:** How is surrounding agent #200 positioned in relation to the intersection?

**A18:** Surrounding agent #200 is heading towards the intersection on the same side as the ego agent.

**Q19:** What is the facing direction of surrounding agent #200 to the intersection?

**A19:** Surrounding agent #200 is heading in the same direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 511 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 16 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 27 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 3 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 515 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 13 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 15 |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].heading.relative_to_ego` | right |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[2].agent_number` | 200 |
| `surrounding_agents[2].type` | pedestrian |
| `surrounding_agents[2].speed_mps` | 1 |
| `surrounding_agents[2].motion` | constant_speed |
| `surrounding_agents[2].intersection_state` | approaching |
| `surrounding_agents[2].position_relative_to_ego.behind_m` | 16 |
| `surrounding_agents[2].position_relative_to_ego.left_m` | 14 |
| `surrounding_agents[2].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[2].heading.relative_to_intersection` | toward |
| `surrounding_agents[2].heading.relative_to_ego` | same_direction |

**Not specified (null), 64 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].id`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.front_m`, `surrounding_agents[2].position_relative_to_ego.right_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because they are both approaching the intersection, but the ego agent is closer to the intersection center and is already exiting the intersection.

**Q2:** Can you predict the interaction between the ego agent and surrounding agent #1?

**A2:** Surrounding agent #1 will yield to the ego agent as it is at a stop sign and the ego agent is already in the intersection.

**Q3:** What kind of interaction is expected between the ego agent and surrounding agent #200?

**A3:** There will be no interaction between the ego agent and surrounding agent #200 as they are heading in the same direction and there is no indication of a crosswalk or traffic control that would cause them to interact.

**Q4:** What is the ego agent's next move in this driving scenario?

**A4:** The ego agent intends to continue exiting the intersection. It will proceed without the need to yield to surrounding agent #0 or #200, as there are no traffic controls affecting its movement. However, it will be yielded to by surrounding agent #1 who is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 511 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 511 |
| `interactions[0].priority_agent` | 532 |
| `interactions[0].ego_action` | continue exiting the intersection without yielding |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `interactions[1].surrounding_agent_id` | 515 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 515 |
| `interactions[1].priority_agent` | 532 |
| `interactions[1].ego_action` | continue exiting the intersection without yielding |
| `interactions[1].surrounding_action` | yield to the ego agent |
| `interactions[2].type` | no_interaction |
| `interactions[2].ego_action` | continue exiting the intersection without yielding |
| `behaviors.ego.name` | continue |
| `behaviors.ego.parameters.action` | proceed exiting the intersection without yielding to surrounding agents 0 or 200 |
| `behaviors.surrounding_agents[0].agent_id` | 511 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.yields_to` | 532 |
| `behaviors.surrounding_agents[1].agent_id` | 515 |
| `behaviors.surrounding_agents[1].name` | yield |
| `behaviors.surrounding_agents[1].parameters.yields_to` | 532 |
| `behaviors.surrounding_agents[2].parameters` | {} |

**Not specified (null), 15 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].surrounding_agent_id`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].surrounding_action`, `interactions[2].collision_risk`, `behaviors.surrounding_agents[2].agent_id`, `behaviors.surrounding_agents[2].name`
