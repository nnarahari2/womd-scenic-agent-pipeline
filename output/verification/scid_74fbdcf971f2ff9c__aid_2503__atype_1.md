# Verification report: scid_74fbdcf971f2ff9c__aid_2503__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 74fbdcf971f2ff9c |
| `ego_id` | 2503 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1516 |
| `related_agent_ids[1]` | 2503 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is 1 stop sign at the intersection.

**Q3:** Is there a speed bump in the vicinity of the ego agent?

**A3:** Yes, the ego agent is approaching a speed bump 2 meters ahead.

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

**A1:** The ego agent's current speed is 8 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent currently performing?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is at a stop sign and is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2503 |
| `ego.speed_mps` | 8 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 17 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 56 meters on the right and 18 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is on the right of the intersection and 59 meters away from the intersection center.

**Q6:** In which direction is surrounding agent #0 heading?

**A6:** Surrounding agent #0 is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1516 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 17 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 18 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 56 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 59 |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 22 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because the ego agent is already in the intersection and has the right of way, while surrounding agent #0 is approaching the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its right turn and exit the intersection. It will slow down for the speed bump ahead. Since surrounding agent #0 is approaching the intersection and the ego agent is already within it, the ego agent has the right of way and expects surrounding agent #0 to yield.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1516 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1516 |
| `interactions[0].priority_agent` | 2503 |
| `interactions[0].ego_action` | complete right turn and exit the intersection; slow down for the speed bump |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | complete right turn and exit the intersection |
| `behaviors.ego.parameters.speed_adjustment` | slow down for the speed bump |
| `behaviors.surrounding_agents[0].agent_id` | 1516 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.yields_to` | 2503 |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
