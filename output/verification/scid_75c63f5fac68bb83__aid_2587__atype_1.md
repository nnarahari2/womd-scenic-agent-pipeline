# Verification report: scid_75c63f5fac68bb83__aid_2587__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 75c63f5fac68bb83 |
| `ego_id` | 2587 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 779 |
| `related_agent_ids[1]` | 2587 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What traffic control devices are located at the intersection?

**A2:** There is a stop sign at the intersection.

**Q3:** Where is the ego agent in relation to the speed bump?

**A3:** The ego agent is approaching a speed bump 1 meter ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 1 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 14 m/s.

**Q2:** What is the ego agent currently doing in terms of movement?

**A2:** The ego agent is accelerating.

**Q3:** Could you specify the ego agent's current position within the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** In which direction is the ego agent currently maneuvering?

**A4:** The ego agent is turning right.

**Q5:** Is there a stop sign affecting the ego agent's movement?

**A5:** The ego agent is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2587 |
| `ego.speed_mps` | 14 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | in the intersection |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 moving at the moment?

**A2:** Surrounding agent #0's current speed is 2 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 positioned relative to the ego agent?

**A4:** Surrounding agent #0 is 13 meters in front of the ego agent and 12 meters on the left.

**Q5:** How is surrounding agent #0 oriented with respect to the intersection?

**A5:** Surrounding agent #0 is in the intersection and 17 meters away from the ego agent.

**Q6:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A6:** Surrounding agent #0 is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 779 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 2 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 13 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.distance_m` | 17 |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 22 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because they are both in the intersection and the ego agent is at a stop sign.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue exiting the intersection after encountering the stop sign and speed bump. It will yield to surrounding agent #0 due to the stop sign and then proceed to exit the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 779 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 2587 |
| `interactions[0].priority_agent` | 779 |
| `interactions[0].ego_action` | yield to agent 779, then proceed to exit the intersection |
| `behaviors.ego.name` | yield_then_proceed |
| `behaviors.ego.parameters.stop_sign` | true |
| `behaviors.ego.parameters.speed_bump` | mentioned |
| `behaviors.ego.parameters.subsequent_action` | continue exiting the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 779 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 5 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].surrounding_action`, `interactions[0].collision_risk`, `behaviors.surrounding_agents[0].name`
