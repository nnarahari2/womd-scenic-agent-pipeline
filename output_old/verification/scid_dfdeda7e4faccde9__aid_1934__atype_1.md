# Verification report: scid_dfdeda7e4faccde9__aid_1934__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | dfdeda7e4faccde9 |
| `ego_id` | 1934 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1934 |
| `related_agent_ids[1]` | 1465 |
| `related_agent_ids[2]` | 1482 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 4 lanes on the side of the road the ego agent is on.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way intersection |
| `environment.lane_count` | 4 |

**Not specified (null), 13 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 19 m/s.

**Q2:** Is the ego agent increasing its speed, maintaining it, or slowing down?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the 1 lane from the left.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1934 |
| `ego.speed_mps` | 19 |
| `ego.motion` | accelerating |
| `ego.lane.description` | 1 lane from the left |
| `ego.lane.index_from_left` | 1 |
| `ego.intersection_state` | approaching |
| `ego.heading.relative_to_intersection` | heading towards the intersection |

**Not specified (null), 15 fields:** `ego.maneuver`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #1?

**A1:** Surrounding agent #1 is a vehicle.

**Q2:** How fast is surrounding agent #1 currently moving?

**A2:** Surrounding agent #1's current speed is 19 m/s.

**Q3:** What is the motion status of surrounding agent #1?

**A3:** Surrounding agent #1 is moving at a constant speed.

**Q4:** Where is surrounding agent #1 in relation to the ego agent?

**A4:** Surrounding agent #1 is 18 meters behind and 7 meters on the right of the ego agent.

**Q5:** What is the position of surrounding agent #1 with respect to the intersection?

**A5:** Surrounding agent #1 is heading towards the intersection on the same side as the ego agent.

**Q6:** What is the type of surrounding agent #2?

**A6:** Surrounding agent #2 is a vehicle.

**Q7:** What is the current velocity of surrounding agent #2?

**A7:** Surrounding agent #2's current speed is 20 m/s.

**Q8:** Is surrounding agent #2 increasing speed, maintaining it, or reducing it?

**A8:** Surrounding agent #2 is decelerating.

**Q9:** Can you specify surrounding agent #2's position in relation to the ego agent?

**A9:** Surrounding agent #2 is 27 meters in front and 15 meters on the left of the ego agent.

**Q10:** Where is surrounding agent #2 in terms of its proximity to the intersection?

**A10:** Surrounding agent #2 is departing from the intersection on the same side as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 1465 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 19 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 18 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 7 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 1482 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 20 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 27 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 15 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | away |

**Not specified (null), 44 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #1 as they approach the intersection?

**A1:** Surrounding agent #1 will follow the ego agent as they are both heading towards the intersection in the same direction and on the same side.

**Q2:** How will the ego agent and surrounding agent #2 interact considering their current trajectories?

**A2:** Surrounding agent #2 will have no interaction with the ego agent as it is departing from the intersection and heading in the opposite direction.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to continue towards and through the intersection. It will be followed by surrounding agent #1, who is behind it and on the same trajectory towards the intersection. There is no need for the ego agent to respond to surrounding agent #2 as there is no interaction expected with it.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1465 |
| `interactions[0].type` | following |
| `interactions[0].leader_agent` | ego |
| `interactions[0].follower_agent` | 1465 |
| `interactions[0].ego_action` | continue towards and through the intersection |
| `interactions[0].surrounding_action` | follow the ego agent |
| `behaviors.ego.name` | continue |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 1465 |
| `behaviors.surrounding_agents[0].name` | follow |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 1482 |
| `behaviors.surrounding_agents[1].name` | no_interaction |
| `behaviors.surrounding_agents[1].parameters` | {} |

**Not specified (null), 3 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].collision_risk`
