# Verification report: scid_5332ebaae52c1391__aid_88__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 5332ebaae52c1391 |
| `ego_id` | 88 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 5 |
| `related_agent_ids[1]` | 88 |
| `related_agent_ids[2]` | 0 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |

**Not specified (null), 14 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 7 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** It is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current action within the intersection?

**A4:** It is turning left.

**Q5:** What is the ego agent's current direction of travel?

**A5:** It is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 88 |
| `ego.speed_mps` | 7 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | exiting the intersection |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 1 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** It is 15 meters on the left of the ego agent and 9 meters in front of the ego agent.

**Q5:** What is the current position of surrounding agent #0 with respect to the intersection?

**A5:** It is in the intersection.

**Q6:** What direction is surrounding agent #0 facing in relation to the ego agent?

**A6:** It is heading right of the ego agent.

**Q7:** What type of agent is surrounding agent #2?

**A7:** Surrounding agent #2 is a vehicle.

**Q8:** What is the current speed of surrounding agent #2?

**A8:** It is not moving.

**Q9:** What is the motion status of surrounding agent #2?

**A9:** It is stationary.

**Q10:** Where is surrounding agent #2 located in relation to the ego agent?

**A10:** It is 11 meters in front of the ego agent and 3 meters on the left of the ego agent.

**Q11:** What is the current position of surrounding agent #2 with respect to the intersection?

**A11:** It is in the intersection.

**Q12:** What direction is surrounding agent #2 facing in relation to the ego agent?

**A12:** It is heading right of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 5 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 1 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 9 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 15 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 0 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 11 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 3 |
| `surrounding_agents[1].heading.relative_to_ego` | right |

**Not specified (null), 47 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].speed_mps`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is decelerating and the ego agent is accelerating while exiting the intersection.

**Q2:** How will the ego agent and surrounding agent #2 interact within the intersection?

**A2:** Surrounding agent #2 will yield to the ego agent because it is stationary and the ego agent is moving through the intersection.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to complete its left turn and exit the intersection. It will continue to accelerate as it exits the intersection, and the surrounding agents will yield to it due to their respective states of deceleration and being stationary.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 5 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 5 |
| `interactions[0].priority_agent` | 88 |
| `interactions[0].ego_action` | continue accelerating while completing its left turn and exiting the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `interactions[1].surrounding_agent_id` | 0 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 0 |
| `interactions[1].priority_agent` | 88 |
| `interactions[1].ego_action` | continue accelerating while completing its left turn and exiting the intersection |
| `interactions[1].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | complete left turn and exit the intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.surrounding_agents[0].agent_id` | 5 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[1].agent_id` | 0 |
| `behaviors.surrounding_agents[1].name` | yield to the ego agent |
| `behaviors.surrounding_agents[1].parameters.motion` | stationary |

**Not specified (null), 6 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
