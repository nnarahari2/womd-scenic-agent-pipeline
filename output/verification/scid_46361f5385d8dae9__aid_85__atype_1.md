# Verification report: scid_46361f5385d8dae9__aid_85__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 46361f5385d8dae9 |
| `ego_id` | 85 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 29 |
| `related_agent_ids[1]` | 85 |
| `related_agent_ids[2]` | 28 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the crosswalk in relation to surrounding agent #0?

**A2:** There is a crosswalk 3 meters ahead of surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.road_features.crosswalk.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 2 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent currently positioned in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent currently turning?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent entering or exiting the intersection?

**A5:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 85 |
| `ego.speed_mps` | 2 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 3 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 20 meters on the left and 8 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is on the left of the intersection.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** Surrounding agent #0 is 17 meters away from the intersection center.

**Q7:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A7:** Surrounding agent #0 is heading right of the ego agent.

**Q8:** What type of agent is surrounding agent #2?

**A8:** Surrounding agent #2 is a vehicle.

**Q9:** What is the current speed of surrounding agent #2?

**A9:** Surrounding agent #2 is not moving.

**Q10:** What is the motion status of surrounding agent #2?

**A10:** Surrounding agent #2 is not moving.

**Q11:** Where is surrounding agent #2 located in relation to the ego agent?

**A11:** Surrounding agent #2 is 22 meters on the left and 2 meters in front of the ego agent.

**Q12:** What is the position of surrounding agent #2 in relation to the intersection?

**A12:** Surrounding agent #2 is on the left of the intersection.

**Q13:** How far is surrounding agent #2 from the intersection center?

**A13:** Surrounding agent #2 is 19 meters away from the intersection center.

**Q14:** What is the facing direction of surrounding agent #2 in relation to the ego agent?

**A14:** Surrounding agent #2 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 29 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 3 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 8 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 20 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 17 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 3 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 28 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 2 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 22 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 19 |
| `surrounding_agents[1].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 43 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].intersection_state`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because they are both in the intersection and surrounding agent #0 is approaching a crosswalk, indicating it may slow down or stop for pedestrians, while the ego agent is already in the process of exiting the intersection.

**Q2:** Considering their respective positions and movements, how will the ego agent and surrounding agent #2 interact?

**A2:** There will be no interaction between the ego agent and surrounding agent #2 as surrounding agent #2 is not moving and they are not on a collision course.

**Q3:** What is the ego agent's next move in this driving scenario?

**A3:** The ego agent intends to complete its right turn and exit the intersection. It will continue to decelerate as it is already in the process of exiting the intersection and there is no indication of a need to yield to surrounding agent #0 or #2 based on their current positions and movements.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 29 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 29 |
| `interactions[0].ego_action` | Complete the right turn and exit the intersection while decelerating; no need to yield to agent 29 is indicated. |
| `interactions[0].surrounding_action` | Yield to the ego; may slow down or stop for pedestrians near the crosswalk. |
| `interactions[1].surrounding_agent_id` | 28 |
| `interactions[1].type` | no interaction |
| `interactions[1].surrounding_action` | Not moving; not on a collision course with the ego. |
| `interactions[1].collision_risk` | false |
| `behaviors.ego.name` | Complete the right turn and exit the intersection |
| `behaviors.ego.parameters.motion` | decelerating |
| `behaviors.ego.parameters.maneuver` | turning right |
| `behaviors.ego.parameters.intersection_state` | exiting |
| `behaviors.surrounding_agents[0].agent_id` | 29 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.yielding_to` | ego |
| `behaviors.surrounding_agents[0].parameters.possible_pedestrian_response` | may slow down or stop |
| `behaviors.surrounding_agents[0].parameters.crosswalk_distance_m` | 3 |
| `behaviors.surrounding_agents[1].agent_id` | 28 |
| `behaviors.surrounding_agents[1].name` | stationary |
| `behaviors.surrounding_agents[1].parameters` | {} |

**Not specified (null), 9 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].ego_action`
