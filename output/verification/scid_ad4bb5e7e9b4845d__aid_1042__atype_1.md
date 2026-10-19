# Verification report: scid_ad4bb5e7e9b4845d__aid_1042__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | ad4bb5e7e9b4845d |
| `ego_id` | 1042 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 633 |
| `related_agent_ids[1]` | 1042 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 5 lanes on the side of the road the ego agent is on.

**Q3:** Is there a stop sign present at the intersection for the ego agent?

**A3:** There is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4_way |
| `environment.lane_count` | 5 |
| `environment.traffic_controls.stop_sign.present` | false |

**Not specified (null), 12 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 6 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** Which lane is the ego agent currently in?

**A4:** The ego agent is in the 1 lane from the right.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1042 |
| `ego.speed_mps` | 6 |
| `ego.motion` | decelerating |
| `ego.lane.description` | 1 lane from the right |
| `ego.lane.index_from_left` | 5 |
| `ego.lane.index_from_right` | 1 |
| `ego.intersection_state` | approaching |
| `ego.heading.relative_to_intersection` | towards |

**Not specified (null), 14 fields:** `ego.maneuver`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 2 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Can you specify the position of surrounding agent #0 relative to the ego agent?

**A4:** Surrounding agent #0 is 43 meters in front of the ego agent and 14 meters on the left.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** Surrounding agent #0 is in the intersection.

**Q6:** What is the facing direction of surrounding agent #0 relative to the ego agent?

**A6:** Surrounding agent #0 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 633 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 2 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 43 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 14 |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 23 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because they are both in the intersection, and surrounding agent #0 is on the left of the ego agent, indicating that the ego agent should give way.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue through the intersection. It will yield to surrounding agent #0, who is already in the intersection and on the left, which is the general rule of yielding at intersections without traffic controls. After yielding, the ego agent will proceed to depart from the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 633 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | ego |
| `interactions[0].ego_action` | Yield to surrounding agent #0, then continue through and depart the intersection |
| `behaviors.ego.name` | yield_then_continue_through_intersection |
| `behaviors.ego.parameters.yield_to_agent_id` | 633 |
| `behaviors.ego.parameters.subsequent_action` | proceed to depart from the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 633 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 6 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].surrounding_action`, `interactions[0].collision_risk`, `behaviors.surrounding_agents[0].name`
