# Verification report: scid_634d6caa4be78da__aid_294__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 634d6caa4be78da |
| `ego_id` | 294 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 4 |
| `related_agent_ids[1]` | 294 |
| `related_agent_ids[2]` | 25 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There are 3 lanes on the ego agent's side.

**Q3:** Is there a stop sign present in the scenario, and if so, where is it located?

**A3:** The ego agent is at a stop sign.

**Q4:** How many stop signs are there in the intersection?

**A4:** There is 1 stop sign in the intersection.

**Q5:** Is the ego agent approaching any other traffic calming features?

**A5:** The ego agent is approaching a speed bump 1 meter ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 3 |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 1 |

**Not specified (null), 10 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection, 9.0 meters to the left and 5.0 meters in front of the intersection center.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the 1 lane from the right.

**Q5:** What is the ego agent's current direction of travel?

**A5:** The ego agent is heading towards the intersection.

**Q6:** Is there a stop sign affecting the ego agent's movement?

**A6:** Yes, the ego agent is at a stop sign.

**Q7:** Is there a speed bump in the vicinity of the ego agent?

**A7:** Yes, the ego agent is approaching a speed bump 1 meter ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 294 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.lane.description` | 1 lane from the right |
| `ego.lane.index_from_right` | 1 |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 5 |
| `ego.position_relative_to_intersection.left_m` | 9 |
| `ego.heading.relative_to_intersection` | towards the intersection |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 1 |

**Not specified (null), 10 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 3 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 10 meters behind the ego agent and on the same lane.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** It is heading towards the intersection, on the same side as the ego agent, and 18 meters away from the intersection center.

**Q6:** What direction is surrounding agent #0 facing in relation to the intersection?

**A6:** It is heading left of the ego agent.

**Q7:** Is surrounding agent #0 approaching any traffic control devices?

**A7:** It is approaching a stop sign 2 meters ahead.

**Q8:** What type of agent is surrounding agent #2?

**A8:** Surrounding agent #2 is a vehicle.

**Q9:** What is the current speed of surrounding agent #2?

**A9:** Its current speed is 16 m/s.

**Q10:** What is the motion status of surrounding agent #2?

**A10:** It is moving at a constant speed.

**Q11:** Where is surrounding agent #2 in relation to the ego agent?

**A11:** It is 12 meters on the left and 11 meters in front of the ego agent.

**Q12:** How is surrounding agent #2 positioned with respect to the intersection?

**A12:** It is departing from the intersection, at the opposite side of the intersection, and 6 meters away from the intersection center.

**Q13:** What direction is surrounding agent #2 facing in relation to the intersection?

**A13:** It is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 4 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 3 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].lane.description` | same lane as ego |
| `surrounding_agents[0].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 10 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 18 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 25 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 16 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 11 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 12 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 6 |
| `surrounding_agents[1].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[1].heading.relative_to_ego` | left |

**Not specified (null), 39 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is approaching a stop sign and is behind the ego agent.

**Q2:** How will the ego agent and surrounding agent #2 interact as they are in the vicinity of the intersection?

**A2:** Surrounding agent #2 will have no interaction with the ego agent as it is departing from the intersection and they are not on a collision course.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to proceed through the intersection after stopping at the stop sign and crossing the speed bump. It will continue its path while surrounding agent #0 yields to it at the stop sign, and there is no need to interact with surrounding agent #2 as it is departing from the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 4 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | surrounding_agent_0 |
| `interactions[0].ego_action` | stop at the stop sign, cross the speed bump, then proceed through the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent at the stop sign |
| `interactions[1].surrounding_agent_id` | 25 |
| `interactions[1].type` | no interaction |
| `interactions[1].surrounding_action` | depart from the intersection |
| `interactions[1].collision_risk` | false |
| `behaviors.ego.name` | proceed through the intersection |
| `behaviors.ego.parameters.sequence[0]` | stop at the stop sign |
| `behaviors.ego.parameters.sequence[1]` | cross the speed bump |
| `behaviors.ego.parameters.sequence[2]` | proceed through the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 4 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.reason` | approaching a stop sign and behind the ego agent |
| `behaviors.surrounding_agents[1].agent_id` | 25 |
| `behaviors.surrounding_agents[1].name` | depart from the intersection |
| `behaviors.surrounding_agents[1].parameters.interaction_with_ego` | none |
| `behaviors.surrounding_agents[1].parameters.collision_course_with_ego` | false |

**Not specified (null), 9 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].ego_action`
