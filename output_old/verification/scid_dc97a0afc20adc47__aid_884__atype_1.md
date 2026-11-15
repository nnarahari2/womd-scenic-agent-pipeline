# Verification report: scid_dc97a0afc20adc47__aid_884__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | dc97a0afc20adc47 |
| `ego_id` | 884 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 860 |
| `related_agent_ids[1]` | 864 |
| `related_agent_ids[2]` | 884 |
| `related_agent_ids[3]` | 862 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the proximity of the ego agent to the intersection center?

**A2:** The intersection center is 5.0 meters on the left and 5.0 meters in front of the ego agent.

**Q3:** Are there any speed bumps in the vicinity of the ego agent?

**A3:** The ego agent is approaching a speed bump 4 meters ahead.

**Q4:** How many stop signs are there in the intersection?

**A4:** There are 2 stop signs in the intersection.

**Q5:** Is there a stop sign on the ego agent's side within the intersection?

**A5:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |
| `environment.intersection_center.front_m` | 5.0 |
| `environment.intersection_center.left_m` | 5.0 |

**Not specified (null), 9 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 2 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** What maneuver is the ego agent currently performing?

**A3:** The ego agent is turning right.

**Q4:** What is the ego agent's position relative to the intersection?

**A4:** The ego agent is exiting the intersection.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is approaching a speed bump 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 884 |
| `ego.speed_mps` | 2 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 4 |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0 is not moving.

**Q3:** Where is surrounding agent #0 positioned relative to the ego agent?

**A3:** Surrounding agent #0 is 13 meters on the left and 4 meters in front of the ego agent.

**Q4:** What is the direction of travel for surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is heading right of the ego agent.

**Q5:** Where is surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is in the intersection.

**Q6:** Is surrounding agent #0 at a stop sign?

**A6:** Yes, surrounding agent #0 is at a stop sign.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the current speed of surrounding agent #1?

**A8:** Surrounding agent #1's current speed is 7 m/s.

**Q9:** Where is surrounding agent #1 positioned relative to the ego agent?

**A9:** Surrounding agent #1 is 16 meters in front and 7 meters on the left of the ego agent.

**Q10:** What is the direction of travel for surrounding agent #1 in relation to the ego agent?

**A10:** Surrounding agent #1 is heading the opposite direction as the ego agent.

**Q11:** Where is surrounding agent #1 in relation to the intersection?

**A11:** Surrounding agent #1 is in the intersection.

**Q12:** What type of agent is surrounding agent #3?

**A12:** Surrounding agent #3 is a vehicle.

**Q13:** What is the current speed of surrounding agent #3?

**A13:** Surrounding agent #3's current speed is 7 m/s.

**Q14:** Where is surrounding agent #3 positioned relative to the ego agent?

**A14:** Surrounding agent #3 is 25 meters behind and 8 meters on the left of the ego agent.

**Q15:** What is the direction of travel for surrounding agent #3 in relation to the ego agent?

**A15:** Surrounding agent #3 is heading the opposite direction as the ego agent.

**Q16:** Where is surrounding agent #3 in relation to the intersection?

**A16:** Surrounding agent #3 is in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 860 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 4 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 13 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 864 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 7 |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 16 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 7 |
| `surrounding_agents[1].heading.relative_to_ego` | opposite_direction |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 862 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 7 |
| `surrounding_agents[2].intersection_state` | inside |
| `surrounding_agents[2].position_relative_to_ego.behind_m` | 25 |
| `surrounding_agents[2].position_relative_to_ego.left_m` | 8 |
| `surrounding_agents[2].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 71 fields:** `surrounding_agents[0].speed_mps`, `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].motion`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].motion`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.front_m`, `surrounding_agents[2].position_relative_to_ego.right_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is at a stop sign and not moving while the ego agent is actively exiting the intersection.

**Q2:** How will the ego agent and surrounding agent #1 interact within the intersection?

**A2:** Surrounding agent #1 will pass by the ego agent without any yielding interaction as they are heading in opposite directions and there is no indication of a conflict in their paths.

**Q3:** What is the expected interaction between the ego agent and surrounding agent #3 in the intersection?

**A3:** Surrounding agent #3 will have no interaction with the ego agent as they are heading in opposite directions and there is a significant distance between them.

**Q4:** What is the ego agent's intended course of action in the immediate future?

**A4:** The ego agent intends to complete its right turn and exit the intersection. It will slow down for the speed bump ahead. There are no stop signs for the ego agent to consider, and the surrounding agents are either yielding or not in a position to interact with the ego agent's path.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 860 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 860 |
| `interactions[0].priority_agent` | 884 |
| `interactions[0].ego_action` | complete right turn and exit the intersection; slow down for the speed bump |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `interactions[1].surrounding_agent_id` | 864 |
| `interactions[1].type` | passing |
| `interactions[1].ego_action` | complete right turn and exit the intersection |
| `interactions[1].surrounding_action` | pass by the ego agent without yielding |
| `interactions[2].surrounding_agent_id` | 862 |
| `interactions[2].type` | no interaction |
| `interactions[2].ego_action` | complete right turn and exit the intersection |
| `interactions[2].surrounding_action` | no interaction with the ego agent |
| `behaviors.ego.name` | complete right turn and exit the intersection; slow down for the speed bump |
| `behaviors.ego.parameters.maneuver` | turning right |
| `behaviors.ego.parameters.intersection_state` | exiting |
| `behaviors.ego.parameters.speed_bump_distance_m` | 4 |
| `behaviors.surrounding_agents[0].agent_id` | 860 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | stationary |
| `behaviors.surrounding_agents[0].parameters.stop_sign` | present |
| `behaviors.surrounding_agents[1].agent_id` | 864 |
| `behaviors.surrounding_agents[1].name` | pass by the ego agent without yielding |
| `behaviors.surrounding_agents[1].parameters.heading_relative_to_ego` | opposite_direction |
| `behaviors.surrounding_agents[2].agent_id` | 862 |
| `behaviors.surrounding_agents[2].name` | no interaction with the ego agent |
| `behaviors.surrounding_agents[2].parameters.heading_relative_to_ego` | opposite_direction |
| `behaviors.surrounding_agents[2].parameters.distance_behind_ego_m` | 25 |

**Not specified (null), 13 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
