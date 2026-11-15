# Verification report: scid_d649fd16c85398eb__aid_2186__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | d649fd16c85398eb |
| `ego_id` | 2186 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 2026 |
| `related_agent_ids[1]` | 2186 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There is only one lane in the ego agent's direction.

**Q3:** Is there a speed bump present on the road for the ego agent?

**A3:** Yes, there is a speed bump.

**Q4:** Where is the speed bump located relative to the ego agent?

**A4:** The speed bump is 3 meters ahead of the ego agent.

**Q5:** Does the intersection have any stop signs?

**A5:** Yes, there is one stop sign in the intersection.

**Q6:** Is the stop sign applicable to the ego agent's side of the intersection?

**A6:** No, the stop sign is not on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.lane_count` | 1 |
| `environment.road_lane_description` | one lane in the ego agent's direction |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 3 |

**Not specified (null), 9 fields:** `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 5 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is decelerating.

**Q3:** Can you specify the ego agent's position in relation to the intersection?

**A3:** The ego agent is heading towards the intersection, 17.0 meters in front and 5.0 meters to the left of the intersection center.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the only lane in its direction.

**Q5:** What direction is the ego agent facing?

**A5:** The ego agent is heading towards the intersection.

**Q6:** Is there a stop sign that the ego agent needs to be aware of?

**A6:** No, there is no stop sign on the ego agent's side.

**Q7:** Is the ego agent approaching any speed bumps?

**A7:** Yes, the ego agent is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2186 |
| `ego.speed_mps` | 5 |
| `ego.motion` | decelerating |
| `ego.lane.description` | one lane in its direction |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 17.0 |
| `ego.position_relative_to_intersection.left_m` | 5.0 |
| `ego.heading.relative_to_intersection` | towards the intersection |
| `ego.traffic_controls.stop_sign.present` | false |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 12 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0's current speed is 0 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** Surrounding agent #0 is 22 meters in front of the ego agent and 8 meters to the left.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** Surrounding agent #0 is heading towards the intersection and is at the opposite side of the intersection, 6 meters away from the intersection center.

**Q6:** What direction is surrounding agent #0 facing in relation to the intersection?

**A6:** Surrounding agent #0 is heading towards the intersection.

**Q7:** What direction is surrounding agent #0 facing in relation to the ego agent?

**A7:** Surrounding agent #0 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 2026 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 22 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 8 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent, as they are both in a narrow intersection and the ego agent enters before it.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to turn right. It will yield to the ego agent as it enters the intersection first. Then, it will continue its right turn.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 2026 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 2026 |
| `interactions[0].priority_agent` | 2186 |
| `interactions[0].ego_action` | turn right |
| `interactions[0].surrounding_action` | yield |
| `behaviors.ego.name` | turn right |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 2026 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
