# Verification report: scid_10008eea95af27b0__aid_2273__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 10008eea95af27b0 |
| `ego_id` | 2273 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 755 |
| `related_agent_ids[1]` | 762 |
| `related_agent_ids[2]` | 2273 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the current position of the ego agent in relation to the intersection center?

**A2:** The ego agent is in the intersection.

**Q3:** Is there any traffic control device that the ego agent is approaching?

**A3:** The ego agent is approaching a speed bump.

**Q4:** Where is the speed bump located in relation to the ego agent?

**A4:** The speed bump is 3 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 3 |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 5 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** In which direction is the ego agent moving?

**A3:** The ego agent is going straight.

**Q4:** What is the ego agent's current action in relation to the intersection?

**A4:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2273 |
| `ego.speed_mps` | 5 |
| `ego.motion` | decelerating |
| `ego.maneuver` | straight |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 3 |
| `ego.future_action` | Continue exiting the intersection and likely slow down for the speed bump ahead. |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 4 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 17 meters on the right and 5 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is on the same side of the intersection as the ego agent and is 37 meters away from the intersection center.

**Q6:** What direction is surrounding agent #0 heading in relation to the ego agent?

**A6:** Surrounding agent #0 is heading left of the ego agent.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the current speed of surrounding agent #1?

**A8:** Surrounding agent #1 is not moving.

**Q9:** Where is surrounding agent #1 located in relation to the ego agent?

**A9:** Surrounding agent #1 is 32 meters in front and 16 meters on the left of the ego agent.

**Q10:** What is the position of surrounding agent #1 with respect to the intersection?

**A10:** Surrounding agent #1 is on the left of the intersection and is 16 meters away from the intersection center.

**Q11:** In which direction is surrounding agent #1 heading compared to the ego agent?

**A11:** Surrounding agent #1 is heading right of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 755 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 4 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 5 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 17 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 37 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 762 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 32 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 16 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 16 |
| `surrounding_agents[1].heading.relative_to_ego` | right |

**Not specified (null), 46 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].speed_mps`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].intersection_state`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are moving in different directions with no conflict in their paths.

**Q2:** How will the ego agent and surrounding agent #1 interact as they approach and move through the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because it is not moving and the ego agent is actively exiting the intersection.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to continue exiting the intersection and will likely slow down for the speed bump ahead. It will not need to interact with surrounding agent #0 as their paths do not conflict. Surrounding agent #1 will yield to the ego agent since it is stationary and the ego agent is moving through the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 755 |
| `interactions[0].type` | no_interaction |
| `interactions[0].collision_risk` | low |
| `interactions[1].surrounding_agent_id` | 762 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 762 |
| `interactions[1].priority_agent` | 2273 |
| `interactions[1].ego_action` | Continuing to exit the intersection; likely to slow for the speed bump ahead. |
| `interactions[1].surrounding_action` | Stationary and yielding to the ego vehicle. |
| `behaviors.ego.name` | FollowTrajectory |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 755 |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 762 |
| `behaviors.surrounding_agents[1].name` | YieldToEgo |
| `behaviors.surrounding_agents[1].parameters` | {} |

**Not specified (null), 10 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].ego_action`, `interactions[0].surrounding_action`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `behaviors.surrounding_agents[0].name`
