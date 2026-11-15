# Verification report: scid_fda57ce796a1c1e7__aid_3111__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | fda57ce796a1c1e7 |
| `ego_id` | 3111 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 3111 |
| `related_agent_ids[1]` | 895 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 3 lanes on the side of the road the ego agent is currently on.

**Q3:** Is there a speed bump in the vicinity of the ego agent?

**A3:** Yes, there is a speed bump.

**Q4:** Where is the speed bump located relative to the ego agent?

**A4:** The speed bump is 4 meters ahead of the ego agent.

**Q5:** Does a stop sign exist within the intersection?

**A5:** Yes, there is a stop sign in the intersection.

**Q6:** Is the stop sign applicable to the ego agent's direction of travel?

**A6:** No, the stop sign is not on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.lane_count` | 3 |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |

**Not specified (null), 10 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 16 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent positioned in relation to the lanes?

**A3:** The ego agent is on the 1 lane from the right.

**Q4:** What is the ego agent's current direction of travel?

**A4:** The ego agent is heading towards the intersection.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 3111 |
| `ego.speed_mps` | 16 |
| `ego.motion` | decelerating |
| `ego.lane.description` | 1 lane from the right |
| `ego.lane.index_from_right` | 1 |
| `ego.intersection_state` | approaching |
| `ego.heading.relative_to_intersection` | towards |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 14 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #1?

**A1:** Surrounding agent #1 is a vehicle.

**Q2:** How fast is surrounding agent #1 currently moving?

**A2:** Surrounding agent #1's current speed is 24 m/s.

**Q3:** What is the motion status of surrounding agent #1?

**A3:** Surrounding agent #1 is decelerating.

**Q4:** Can you specify the position of surrounding agent #1 relative to the ego agent?

**A4:** Surrounding agent #1 is 21 meters behind and 3 meters on the left of the ego agent.

**Q5:** Where is surrounding agent #1 in relation to the intersection?

**A5:** Surrounding agent #1 is heading towards the intersection on the same side as the ego agent.

**Q6:** How far is surrounding agent #1 from the center of the intersection?

**A6:** Surrounding agent #1 is 45 meters away from the intersection center.

**Q7:** What is the direction of surrounding agent #1 in relation to the intersection?

**A7:** Surrounding agent #1 is heading towards the intersection.

**Q8:** What is the direction of surrounding agent #1 in relation to the ego agent?

**A8:** Surrounding agent #1 is heading in the same direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 895 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 24 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 21 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 3 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 45 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #1 as they approach and depart from the intersection?

**A1:** Surrounding agent #1 will follow the ego agent as they are both heading in the same direction towards and then departing from the intersection, with surrounding agent #1 behind the ego agent.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue through the intersection and depart from it. It will pass over the speed bump ahead and then accelerate as it leaves the intersection, with surrounding agent #1 following behind.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 895 |
| `interactions[0].type` | following |
| `interactions[0].leader_agent` | ego |
| `interactions[0].follower_agent` | 895 |
| `interactions[0].ego_action` | continue through and depart the intersection, pass over the speed bump, then accelerate |
| `interactions[0].surrounding_action` | follow the ego from behind in the same direction |
| `behaviors.ego.name` | continue_through_intersection |
| `behaviors.ego.parameters.speed_bump` | pass_over |
| `behaviors.ego.parameters.after_intersection` | accelerate |
| `behaviors.surrounding_agents[0].agent_id` | 895 |
| `behaviors.surrounding_agents[0].name` | follow_ego |
| `behaviors.surrounding_agents[0].parameters.position` | behind_ego |
| `behaviors.surrounding_agents[0].parameters.direction` | same_as_ego |

**Not specified (null), 3 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].collision_risk`
