# Verification report: scid_47a1bf3500d6cd1a__aid_1083__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 47a1bf3500d6cd1a |
| `ego_id` | 1083 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 217 |
| `related_agent_ids[1]` | 1083 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the stop sign in relation to the intersection?

**A2:** The stop sign is at the intersection.

**Q3:** How many stop signs are there at the intersection?

**A3:** There is 1 stop sign at the intersection.

**Q4:** Is there a speed bump in the vicinity of the ego agent, and if so, where is it located?

**A4:** There is a speed bump 2 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 2 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 10 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent currently facing?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is at a stop sign and is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1083 |
| `ego.speed_mps` | 10 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | turning right |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 13 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** Surrounding agent #0 is 19 meters on the right and 16 meters in front of the ego agent.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** Surrounding agent #0 is on the right of the intersection and 22 meters away from the intersection center.

**Q6:** In which direction is surrounding agent #0 heading relative to the ego agent?

**A6:** Surrounding agent #0 is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 217 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 13 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 16 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 19 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 22 |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 23 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because the ego agent is at a stop sign and must give way to traffic not facing a stop sign.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its right turn and exit the intersection. It will yield to surrounding agent #0 due to the stop sign and then proceed after it is safe to do so. The ego agent will also slow down for the speed bump ahead.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 217 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | ego |
| `interactions[0].priority_agent` | 217 |
| `interactions[0].ego_action` | Yield to surrounding agent #0, then proceed when safe while completing the right turn. |
| `behaviors.ego.name` | Complete right turn, yield, proceed when safe, and slow down for the speed bump |
| `behaviors.ego.parameters.maneuver` | right turn |
| `behaviors.ego.parameters.yield_to_agent_id` | 217 |
| `behaviors.ego.parameters.proceed_condition` | when safe |
| `behaviors.ego.parameters.slow_down_for` | speed bump |
| `behaviors.surrounding_agents[0].agent_id` | 217 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 5 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].surrounding_action`, `interactions[0].collision_risk`, `behaviors.surrounding_agents[0].name`
