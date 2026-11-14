# Verification report: scid_5b9daa6febfe1d8d__aid_1689__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 5b9daa6febfe1d8d |
| `ego_id` | 1689 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 472 |
| `related_agent_ids[1]` | 1689 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What traffic control devices are installed at the intersection?

**A2:** There is a stop sign at the intersection.

**Q3:** Where is the speed bump located in relation to the ego agent?

**A3:** The speed bump is 1 meter ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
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

**Q4:** What maneuver is the ego agent performing at the moment?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is at a stop sign and is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1689 |
| `ego.speed_mps` | 14 |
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

**A2:** The current speed of surrounding agent #0 is 6 m/s.

**Q3:** What is surrounding agent #0 doing in terms of speed change?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** Surrounding agent #0 is 21 meters in front of the ego agent and 3 meters on the left.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** Surrounding agent #0 is on the right of the intersection and 17 meters away from the intersection center.

**Q6:** In which direction is surrounding agent #0 heading?

**A6:** Surrounding agent #0 is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 472 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 6 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 21 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 3 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 17 |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 22 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because the ego agent is already in the intersection and accelerating, while surrounding agent #0 is decelerating and has not yet entered the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its right turn and exit the intersection. It is currently accelerating and will soon encounter a speed bump, which may require it to adjust its speed.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 472 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 472 |
| `interactions[0].priority_agent` | 1689 |
| `interactions[0].ego_action` | complete right turn and exit the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | complete right turn and exit the intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.speed_bump_ahead` | true |
| `behaviors.ego.parameters.speed_adjustment` | may be required |
| `behaviors.surrounding_agents[0].agent_id` | 472 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[0].parameters.has_not_entered_intersection` | true |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
