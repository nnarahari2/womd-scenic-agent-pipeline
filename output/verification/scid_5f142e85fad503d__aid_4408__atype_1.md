# Verification report: scid_5f142e85fad503d__aid_4408__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 5f142e85fad503d |
| `ego_id` | 4408 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1584 |
| `related_agent_ids[1]` | 1626 |
| `related_agent_ids[2]` | 4408 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There are 2 stop signs in the intersection.

**Q3:** Is there a stop sign applicable to the ego agent's side at the intersection?

**A3:** No.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 2 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent turning?

**A4:** The ego agent is turning left.

**Q5:** Is the ego agent entering or exiting the intersection?

**A5:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 4408 |
| `ego.speed_mps` | 2 |
| `ego.motion` | constant speed |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Its current speed is 4 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 14 meters in front of the ego agent and 6 meters on the left.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** It is on the left of the intersection and 12 meters away from the intersection center.

**Q6:** In which direction is surrounding agent #0 heading relative to the intersection?

**A6:** It is heading towards the intersection.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** How fast is surrounding agent #1 currently moving?

**A8:** Its current speed is 14 m/s.

**Q9:** What is the motion status of surrounding agent #1?

**A9:** It is moving at a constant speed.

**Q10:** Where is surrounding agent #1 in relation to the ego agent?

**A10:** It is 48 meters behind the ego agent and 6 meters on the left.

**Q11:** How is surrounding agent #1 positioned with respect to the intersection?

**A11:** It is on the same side of the intersection as the ego agent and 53 meters away from the intersection center.

**Q12:** In which direction is surrounding agent #1 heading relative to the intersection?

**A12:** It is heading towards the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1584 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 4 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 14 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 12 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 1626 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 14 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 48 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 53 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |

**Not specified (null), 43 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are on different paths with no conflict.

**Q2:** Considering their respective speeds and directions, what interaction is likely to occur between the ego agent and surrounding agent #1?

**A2:** Surrounding agent #1 will overtake the ego agent as it is approaching the intersection from behind at a higher speed.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to complete its left turn and exit the intersection. It will continue at a constant speed since there are no stop signs on its side and no immediate interactions that require it to change its behavior.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1584 |
| `interactions[0].type` | no interaction |
| `interactions[0].surrounding_action` | no interaction with ego; paths do not conflict |
| `interactions[0].collision_risk` | no conflict |
| `interactions[1].surrounding_agent_id` | 1626 |
| `interactions[1].type` | overtaking |
| `interactions[1].ego_action` | complete left turn and exit the intersection at constant speed |
| `interactions[1].surrounding_action` | overtake the ego vehicle |
| `behaviors.ego.name` | complete left turn and exit the intersection |
| `behaviors.ego.parameters.speed` | constant |
| `behaviors.surrounding_agents[0].agent_id` | 1584 |
| `behaviors.surrounding_agents[0].name` | no interaction with ego |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 1626 |
| `behaviors.surrounding_agents[1].name` | overtake the ego vehicle |
| `behaviors.surrounding_agents[1].parameters` | {} |

**Not specified (null), 10 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].ego_action`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
