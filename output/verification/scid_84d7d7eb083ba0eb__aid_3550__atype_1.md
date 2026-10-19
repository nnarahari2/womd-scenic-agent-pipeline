# Verification report: scid_84d7d7eb083ba0eb__aid_3550__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 84d7d7eb083ba0eb |
| `ego_id` | 3550 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 3550 |
| `related_agent_ids[1]` | 1308 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There are 6 stop signs in the intersection.

**Q3:** Where is the crosswalk located in relation to the ego agent?

**A3:** The ego agent is approaching a crosswalk 1 meter ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 1 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent currently doing in terms of movement?

**A2:** It is accelerating.

**Q3:** Could you specify the ego agent's current position in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent performing at the moment?

**A4:** It is turning left.

**Q5:** Is the ego agent exiting or entering the intersection?

**A5:** It is exiting the intersection.

**Q6:** Is there a stop sign affecting the ego agent's movement?

**A6:** The ego agent is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 3550 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #1?

**A1:** Surrounding agent #1 is a vehicle.

**Q2:** What is the current speed of surrounding agent #1?

**A2:** Its current speed is 1 m/s.

**Q3:** How is surrounding agent #1 moving?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #1 in relation to the ego agent?

**A4:** It is 12 meters behind the ego agent.

**Q5:** What is the position of surrounding agent #1 with respect to the intersection?

**A5:** It is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q6:** How far is surrounding agent #1 from the intersection center?

**A6:** It is 24 meters away from the intersection center.

**Q7:** What is the direction of travel for surrounding agent #1 in relation to the ego agent?

**A7:** It is heading in the same direction as the ego agent.

**Q8:** Is surrounding agent #1 approaching any traffic control devices?

**A8:** It is approaching a stop sign 10 meters ahead and a crosswalk 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 1308 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 1 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 12 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 24 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 3 |

**Not specified (null), 18 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #1 as they approach and exit the intersection?

**A1:** Surrounding agent #1 will yield to the ego agent because it is behind the ego agent and approaching a stop sign, while the ego agent is already in the intersection and exiting it.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its left turn and exit the intersection. It is currently accelerating and has already passed the stop sign, indicating it has the right of way over surrounding agent #1, which is still approaching its own stop sign.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1308 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1308 |
| `interactions[0].priority_agent` | 3550 |
| `interactions[0].ego_action` | Complete the left turn and exit the intersection; the ego is accelerating. |
| `interactions[0].surrounding_action` | Yield to the ego while approaching its stop sign. |
| `behaviors.ego.name` | complete_left_turn_and_exit_intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.maneuver` | turning left |
| `behaviors.ego.parameters.intersection_state` | exiting |
| `behaviors.surrounding_agents[0].agent_id` | 1308 |
| `behaviors.surrounding_agents[0].name` | yield_to_ego |
| `behaviors.surrounding_agents[0].parameters.position_relative_to_ego` | behind |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[0].parameters.approaching_stop_sign` | true |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
