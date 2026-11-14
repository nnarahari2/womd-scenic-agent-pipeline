# Verification report: scid_395d1ff9f0c3c1d7__aid_787__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 395d1ff9f0c3c1d7 |
| `ego_id` | 787 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 738 |
| `related_agent_ids[1]` | 739 |
| `related_agent_ids[2]` | 787 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the stop sign in relation to the intersection?

**A2:** The stop sign is at the intersection.

**Q3:** How many stop signs are there at the intersection?

**A3:** There is one stop sign at the intersection.

**Q4:** Is there a speed bump in the vicinity of the ego agent, and if so, where is it located?

**A4:** The ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 2 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent currently doing in terms of movement?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent performing at the moment?

**A4:** The ego agent is turning right.

**Q5:** What is the status of the traffic control device that the ego agent is at?

**A5:** The ego agent is at a stop sign.

**Q6:** Where is the ego agent in relation to the speed bump?

**A6:** The ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 787 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 2 |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 18 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 15 meters in front of the ego agent and 7 meters on the right.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is departing from the intersection and is on the right of the intersection.

**Q6:** What type of agent is surrounding agent #1?

**A6:** Surrounding agent #1 is a vehicle.

**Q7:** What is the current speed of surrounding agent #1?

**A7:** Surrounding agent #1's current speed is 9 m/s.

**Q8:** Can you describe the motion status of surrounding agent #1?

**A8:** Surrounding agent #1 is decelerating.

**Q9:** Where is surrounding agent #1 located in relation to the ego agent?

**A9:** Surrounding agent #1 is 25 meters in front of the ego agent and 18 meters on the right.

**Q10:** What is the position of surrounding agent #1 in relation to the intersection?

**A10:** Surrounding agent #1 is heading towards the intersection and is on the right of the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 738 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 18 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 15 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 7 |
| `surrounding_agents[0].heading.relative_to_intersection` | away |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 739 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 9 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 25 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 18 |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |

**Not specified (null), 46 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as it is departing from the intersection and their paths do not interfere with each other.

**Q2:** How will the ego agent and surrounding agent #1 interact as they approach and navigate through the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because it is decelerating and heading towards the intersection while the ego agent is already in the intersection and accelerating.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to complete its right turn and exit the intersection. It is currently at a stop sign but since it is accelerating and there is no mention of other traffic controls affecting its movement, it will likely proceed after stopping. The ego agent will also navigate over the speed bump ahead. It does not need to interact with surrounding agent #0 as their paths do not interfere. Surrounding agent #1 will yield to the ego agent as it is already in the intersection and has the right of way.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 739 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 739 |
| `interactions[0].priority_agent` | 787 |
| `interactions[0].ego_action` | complete its right turn and exit the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | complete_right_turn_and_exit_intersection |
| `behaviors.ego.parameters.proceed_after_stopping` | likely |
| `behaviors.ego.parameters.navigate_speed_bump` | true |
| `behaviors.surrounding_agents[0].agent_id` | 738 |
| `behaviors.surrounding_agents[0].name` | no_interaction |
| `behaviors.surrounding_agents[0].parameters.paths_do_not_interfere` | true |
| `behaviors.surrounding_agents[0].parameters.departing_intersection` | true |
| `behaviors.surrounding_agents[1].agent_id` | 739 |
| `behaviors.surrounding_agents[1].name` | yield |
| `behaviors.surrounding_agents[1].parameters.yield_to` | 787 |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
