# Verification report: scid_82d7def53a5a813e__aid_1210__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 82d7def53a5a813e |
| `ego_id` | 1210 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 717 |
| `related_agent_ids[1]` | 1210 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the intersection in relation to the ego agent?

**A2:** The intersection center is 45.0 meters in front of the ego agent and 5.0 meters on the left.

**Q3:** Is there a stop sign present at the intersection?

**A3:** Yes, there is one stop sign in the intersection.

**Q4:** Where is the stop sign located in relation to the surrounding agents?

**A4:** The stop sign is on the left of the intersection where surrounding agent #0 is located.

**Q5:** Is the ego agent approaching any traffic calming features?

**A5:** The ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 2 |
| `environment.intersection_center.front_m` | 45.0 |
| `environment.intersection_center.left_m` | 5.0 |

**Not specified (null), 9 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current activity within the intersection?

**A1:** It is turning right and exiting the intersection.

**Q2:** Could you specify the ego agent's current speed?

**A2:** Its current speed is 16 m/s.

**Q3:** What is the ego agent's motion status?

**A3:** It is moving at a constant speed.

**Q4:** Does the ego agent have a stop sign to observe?

**A4:** No, there is no stop sign on the ego agent's side.

**Q5:** Is there a speed bump in the vicinity of the ego agent?

**A5:** Yes, the ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1210 |
| `ego.speed_mps` | 16 |
| `ego.motion` | moving at a constant speed |
| `ego.maneuver` | turning right and exiting the intersection |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.stop_sign.present` | false |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 2 |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How is surrounding agent #0 positioned relative to the ego agent?

**A2:** It is 45 meters in front of the ego agent and 16 meters on the left.

**Q3:** What is the current speed of surrounding agent #0?

**A3:** Its current speed is 0 m/s.

**Q4:** What is the motion status of surrounding agent #0?

**A4:** It is moving at a constant speed.

**Q5:** In which direction is surrounding agent #0 facing in relation to the intersection?

**A5:** It is heading towards the intersection.

**Q6:** Where is surrounding agent #0 in relation to the intersection?

**A6:** It is on the left of the intersection, 11 meters away from the intersection center.

**Q7:** Is there a stop sign affecting surrounding agent #0?

**A7:** Yes, surrounding agent #0 is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 717 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 45 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 16 |
| `surrounding_agents[0].position_relative_to_intersection.left_m` | 11 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 11 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is at a stop sign and not moving, while the ego agent is exiting the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue its right turn and exit the intersection. It will pass a speed bump and does not need to yield to surrounding agent #0, which is at a stop sign and not moving.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 717 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 717 |
| `interactions[0].ego_action` | continue its right turn and exit the intersection; pass the speed bump |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | continue right turn and exit the intersection |
| `behaviors.ego.parameters.speed_bump` | pass |
| `behaviors.surrounding_agents[0].agent_id` | 717 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.stop_sign` | true |
| `behaviors.surrounding_agents[0].parameters.speed_mps` | 0 |

**Not specified (null), 4 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
