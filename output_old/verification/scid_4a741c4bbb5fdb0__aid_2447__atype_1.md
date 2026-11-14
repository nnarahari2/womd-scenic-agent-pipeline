# Verification report: scid_4a741c4bbb5fdb0__aid_2447__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 4a741c4bbb5fdb0 |
| `ego_id` | 2447 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1229 |
| `related_agent_ids[1]` | 2447 |
| `related_agent_ids[2]` | 1210 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 3 lanes on the side of the road the ego agent is on.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.lane_count` | 3 |

**Not specified (null), 13 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 1 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is 2.0 meters in front of the intersection center and 37.0 meters to the left of it.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the 1 lane from the left.

**Q5:** What direction is the ego agent facing?

**A5:** The ego agent is heading towards the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2447 |
| `ego.speed_mps` | 1 |
| `ego.motion` | decelerating |
| `ego.lane.description` | 1 lane from the left |
| `ego.lane.index_from_left` | 1 |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 2.0 |
| `ego.position_relative_to_intersection.left_m` | 37.0 |
| `ego.heading.relative_to_intersection` | towards the intersection |

**Not specified (null), 13 fields:** `ego.maneuver`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 12 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 40 meters in front of the ego agent and 14 meters to the left.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is on the right of the intersection and 45 meters away from the intersection center.

**Q6:** What direction is surrounding agent #0 facing in relation to the intersection?

**A6:** Surrounding agent #0 is heading towards the intersection.

**Q7:** What direction is surrounding agent #0 facing in relation to the ego agent?

**A7:** Surrounding agent #0 is heading the opposite direction as the ego agent.

**Q8:** What type of agent is surrounding agent #2?

**A8:** Surrounding agent #2 is a vehicle.

**Q9:** How fast is surrounding agent #2 currently moving?

**A9:** Surrounding agent #2's current speed is 1 m/s.

**Q10:** What is the motion status of surrounding agent #2?

**A10:** Surrounding agent #2 is accelerating.

**Q11:** Where is surrounding agent #2 in relation to the ego agent?

**A11:** Surrounding agent #2 is 31 meters in front of the ego agent and on the same lane.

**Q12:** What is the position of surrounding agent #2 in relation to the intersection?

**A12:** Surrounding agent #2 is on the same side of the intersection as the ego agent and 47 meters away from the intersection center.

**Q13:** What direction is surrounding agent #2 facing in relation to the intersection?

**A13:** Surrounding agent #2 is departing from the intersection.

**Q14:** What direction is surrounding agent #2 facing in relation to the ego agent?

**A14:** Surrounding agent #2 is heading in the same direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1229 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 12 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 40 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 14 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 45 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 1210 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 1 |
| `surrounding_agents[1].motion` | accelerating |
| `surrounding_agents[1].lane.description` | same lane as ego |
| `surrounding_agents[1].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 31 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 47 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | away |
| `surrounding_agents[1].heading.relative_to_ego` | same_direction |

**Not specified (null), 40 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will pass the ego agent as they are heading in opposite directions and there is no indication of a conflict in their paths.

**Q2:** What interactions will occur between the ego agent and surrounding agent #2?

**A2:** Surrounding agent #2 will lead the ego agent as they are both on the same lane and heading in the same direction, with surrounding agent #2 in front of the ego agent.

**Q3:** What is the ego agent's plan in the immediate future?

**A3:** The ego agent intends to continue through the intersection. It will follow surrounding agent #2, which is leading on the same lane. There are no traffic controls affecting the ego agent's movement, so it will proceed without needing to yield.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1229 |
| `interactions[0].type` | passing |
| `interactions[0].ego_action` | continue through the intersection |
| `interactions[0].surrounding_action` | pass the ego vehicle in the opposite direction |
| `interactions[0].collision_risk` | no conflict in their paths is indicated |
| `interactions[1].surrounding_agent_id` | 1210 |
| `interactions[1].type` | following |
| `interactions[1].leader_agent` | 1210 |
| `interactions[1].follower_agent` | 2447 |
| `interactions[1].ego_action` | follow surrounding agent |
| `interactions[1].surrounding_action` | lead the ego vehicle |
| `behaviors.ego.name` | continue through the intersection |
| `behaviors.ego.parameters.following_agent_id` | 1210 |
| `behaviors.ego.parameters.yield` | false |
| `behaviors.surrounding_agents[0].agent_id` | 1229 |
| `behaviors.surrounding_agents[0].name` | pass the ego vehicle |
| `behaviors.surrounding_agents[0].parameters.direction` | opposite |
| `behaviors.surrounding_agents[1].agent_id` | 1210 |
| `behaviors.surrounding_agents[1].name` | lead the ego vehicle |
| `behaviors.surrounding_agents[1].parameters.lane_relationship` | same lane |
| `behaviors.surrounding_agents[1].parameters.direction` | same direction |

**Not specified (null), 7 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].collision_risk`
