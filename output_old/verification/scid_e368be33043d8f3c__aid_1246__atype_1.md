# Verification report: scid_e368be33043d8f3c__aid_1246__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | e368be33043d8f3c |
| `ego_id` | 1246 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 680 |
| `related_agent_ids[1]` | 682 |
| `related_agent_ids[2]` | 1246 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the ego agent's proximity to the crosswalk?

**A2:** The ego agent is approaching a crosswalk 3 meters ahead.

**Q3:** Is there any information about the presence of stop signs or speed bumps in the current scenario?

**A3:** There is no information about stop signs or speed bumps.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way intersection |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 3 |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 6 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** It is moving at a constant speed.

**Q3:** What is the ego agent's current activity in relation to the intersection?

**A3:** It is exiting the intersection.

**Q4:** Which direction is the ego agent turning?

**A4:** It is turning left.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is approaching a crosswalk.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1246 |
| `ego.speed_mps` | 6 |
| `ego.motion` | constant speed |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.crosswalk.present` | true |
| `ego.traffic_controls.crosswalk.distance_m` | 3 |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** It is not moving.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is not moving.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 12 meters on the right and 5 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** It is departing from the intersection and is on the left of the intersection.

**Q6:** What is the distance of surrounding agent #0 from the intersection center?

**A6:** It is 17 meters away from the intersection center.

**Q7:** Is surrounding agent #0 approaching any traffic control devices or road features?

**A7:** It is approaching a crosswalk 2 meters ahead.

**Q8:** What type of agent is surrounding agent #1?

**A8:** Surrounding agent #1 is a vehicle.

**Q9:** What is the current speed of surrounding agent #1?

**A9:** Its current speed is 5 m/s.

**Q10:** What is the motion status of surrounding agent #1?

**A10:** It is moving at a constant speed.

**Q11:** Where is surrounding agent #1 in relation to the ego agent?

**A11:** It is 33 meters in front and 14 meters on the left of the ego agent.

**Q12:** What is the position of surrounding agent #1 in relation to the intersection?

**A12:** It is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q13:** What is the distance of surrounding agent #1 from the intersection center?

**A13:** It is 45 meters away from the intersection center.

**Q14:** Is surrounding agent #1 approaching any traffic control devices or road features?

**A14:** There is no information about surrounding agent #1 approaching any traffic control devices or road features.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 680 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 5 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 12 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 17 |
| `surrounding_agents[0].heading.relative_to_intersection` | away |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 682 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 5 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 33 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 14 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 45 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |

**Not specified (null), 41 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions can be anticipated between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as it is not moving and is departing from the intersection while the ego agent is also exiting the intersection.

**Q2:** How will the ego agent and surrounding agent #1 interact as they are both in proximity to the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because the ego agent is already exiting the intersection while surrounding agent #1 is still approaching it.

**Q3:** What is the anticipated intention of the ego agent in the near future?

**A3:** The ego agent intends to continue its left turn and exit the intersection. It will proceed past the crosswalk as there are no indications of a need to stop. Surrounding agent #0 is stationary and will not interact with the ego agent. Surrounding agent #1 will yield to the ego agent as it is already in the process of exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 682 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 682 |
| `interactions[0].priority_agent` | 1246 |
| `interactions[0].ego_action` | continue left turn and exit the intersection |
| `interactions[0].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | continue left turn and exit the intersection |
| `behaviors.ego.parameters.proceed_past_crosswalk` | true |
| `behaviors.ego.parameters.need_to_stop` | false |
| `behaviors.surrounding_agents[0].agent_id` | 680 |
| `behaviors.surrounding_agents[0].name` | no interaction |
| `behaviors.surrounding_agents[0].parameters.motion` | stationary |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | exiting |
| `behaviors.surrounding_agents[1].agent_id` | 682 |
| `behaviors.surrounding_agents[1].name` | yield |
| `behaviors.surrounding_agents[1].parameters.yielding_to` | 1246 |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
