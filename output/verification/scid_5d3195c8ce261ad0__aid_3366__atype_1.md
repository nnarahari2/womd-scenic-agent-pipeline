# Verification report: scid_5d3195c8ce261ad0__aid_3366__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 5d3195c8ce261ad0 |
| `ego_id` | 3366 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 949 |
| `related_agent_ids[1]` | 3366 |
| `related_agent_ids[2]` | 947 |
| `related_agent_ids[3]` | 960 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is 1 stop sign at the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 12 m/s.

**Q2:** Is the ego agent accelerating or decelerating?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent currently performing?

**A4:** The ego agent is turning right.

**Q5:** Is there a stop sign affecting the ego agent's movement?

**A5:** Yes, the ego agent is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 3366 |
| `ego.speed_mps` | 12 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0 is not moving.

**Q3:** Where is surrounding agent #0 located in relation to the ego agent?

**A3:** Surrounding agent #0 is 17 meters in front of the ego agent and 5 meters on the left.

**Q4:** What is the position of surrounding agent #0 with respect to the intersection?

**A4:** Surrounding agent #0 is on the right of the intersection and 10 meters away from the intersection center.

**Q5:** What type of agent is surrounding agent #2?

**A5:** Surrounding agent #2 is a vehicle.

**Q6:** What is the current speed of surrounding agent #2?

**A6:** Surrounding agent #2's current speed is 1 m/s.

**Q7:** Where is surrounding agent #2 located in relation to the ego agent?

**A7:** Surrounding agent #2 is 14 meters behind the ego agent and 5 meters on the right.

**Q8:** What is the position of surrounding agent #2 with respect to the intersection?

**A8:** Surrounding agent #2 is on the same side of the intersection as the ego agent and 29 meters away from the intersection center.

**Q9:** Is surrounding agent #2 approaching any traffic control devices?

**A9:** Surrounding agent #2 is approaching a stop sign 7 meters ahead.

**Q10:** What type of agent is surrounding agent #3?

**A10:** Surrounding agent #3 is a vehicle.

**Q11:** What is the current speed of surrounding agent #3?

**A11:** Surrounding agent #3's current speed is 17 m/s.

**Q12:** Where is surrounding agent #3 located in relation to the ego agent?

**A12:** Surrounding agent #3 is 16 meters in front of the ego agent and 14 meters on the right.

**Q13:** What is the position of surrounding agent #3 with respect to the intersection?

**A13:** Surrounding agent #3 is on the right of the intersection and 26 meters away from the intersection center.

**Q14:** What is the motion status of surrounding agent #3?

**A14:** Surrounding agent #3 is moving at a constant speed.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 949 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 17 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 5 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 10 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 947 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 1 |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 14 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 5 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 29 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 960 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 17 |
| `surrounding_agents[2].motion` | constant_speed |
| `surrounding_agents[2].intersection_state` | exiting |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 16 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 14 |
| `surrounding_agents[2].position_relative_to_intersection.distance_m` | 26 |

**Not specified (null), 69 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].motion`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because it is not moving and the ego agent is already in the intersection.

**Q2:** How will the ego agent and surrounding agent #2 interact as they approach the intersection?

**A2:** Surrounding agent #2 will yield to the ego agent because it is approaching a stop sign and the ego agent is already in the intersection.

**Q3:** What will be the nature of the interaction between the ego agent and surrounding agent #3?

**A3:** There will be no interaction between the ego agent and surrounding agent #3 as surrounding agent #3 is departing from the intersection and they are not on a collision course.

**Q4:** What is the ego agent's plan in the immediate future?

**A4:** The ego agent intends to complete its right turn and exit the intersection. It will continue to accelerate as it exits the intersection, and it does not need to yield to surrounding agent #0 or #2 as they are not moving or are approaching a stop sign. Surrounding agent #3 is departing the intersection and does not influence the ego agent's movement.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 949 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 949 |
| `interactions[0].priority_agent` | 3366 |
| `interactions[0].ego_action` | Continue accelerating to complete the right turn and exit the intersection; does not need to yield. |
| `interactions[0].surrounding_action` | Yield to the ego; the vehicle is not moving. |
| `interactions[1].surrounding_agent_id` | 947 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 947 |
| `interactions[1].priority_agent` | 3366 |
| `interactions[1].ego_action` | Continue accelerating to complete the right turn and exit the intersection; does not need to yield. |
| `interactions[1].surrounding_action` | Yield to the ego while approaching a stop sign. |
| `interactions[2].surrounding_agent_id` | 960 |
| `interactions[2].type` | no_interaction |
| `interactions[2].ego_action` | Complete the right turn and exit the intersection; agent #3 does not influence the ego's movement. |
| `interactions[2].surrounding_action` | Depart the intersection. |
| `interactions[2].collision_risk` | false |
| `behaviors.ego.name` | complete_right_turn_and_exit_intersection |
| `behaviors.ego.parameters.action` | continue accelerating |
| `behaviors.ego.parameters.yielding` | false |
| `behaviors.surrounding_agents[0].agent_id` | 949 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.reason` | stationary while the ego is already in the intersection |
| `behaviors.surrounding_agents[1].agent_id` | 947 |
| `behaviors.surrounding_agents[1].name` | yield |
| `behaviors.surrounding_agents[1].parameters.reason` | approaching a stop sign while the ego is already in the intersection |
| `behaviors.surrounding_agents[2].agent_id` | 960 |
| `behaviors.surrounding_agents[2].name` | depart_intersection |
| `behaviors.surrounding_agents[2].parameters.interaction_with_ego` | none |

**Not specified (null), 10 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`
