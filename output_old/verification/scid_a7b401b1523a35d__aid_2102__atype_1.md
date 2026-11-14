# Verification report: scid_a7b401b1523a35d__aid_2102__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | a7b401b1523a35d |
| `ego_id` | 2102 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1661 |
| `related_agent_ids[1]` | 1718 |
| `related_agent_ids[2]` | 2102 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the ego agent's proximity to the intersection center at this moment?

**A2:** The intersection center is 22.0 meters on the right of the ego agent, and is 9.0 meters in front of the ego agent.

**Q3:** Is there a speed bump in the vicinity of the ego agent?

**A3:** Yes, the ego agent is approaching a speed bump 1 meter ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 1 |
| `environment.intersection_center.front_m` | 9 |
| `environment.intersection_center.right_m` | 22 |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 6 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** What is the ego agent's current action within the intersection?

**A3:** The ego agent is turning left and exiting the intersection.

**Q4:** Is the ego agent approaching any traffic control devices?

**A4:** The ego agent is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2102 |
| `ego.speed_mps` | 6 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left and exiting the intersection |
| `ego.intersection_state` | exiting |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 4 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 13 meters behind and 4 meters on the left of the ego agent.

**Q5:** What is the current position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is departing from the intersection and is on the same side of the intersection as the ego agent.

**Q6:** What type of agent is surrounding agent #1?

**A6:** Surrounding agent #1 is a vehicle.

**Q7:** How fast is surrounding agent #1 currently moving?

**A7:** Surrounding agent #1's current speed is 12 m/s.

**Q8:** What is the motion status of surrounding agent #1?

**A8:** Surrounding agent #1 is moving at a constant speed.

**Q9:** Where is surrounding agent #1 in relation to the ego agent?

**A9:** Surrounding agent #1 is 32 meters on the right and 14 meters in front of the ego agent.

**Q10:** What is the current position of surrounding agent #1 with respect to the intersection?

**A10:** Surrounding agent #1 is in the intersection and is 35 meters away from the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1661 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 4 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 13 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 4 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 1718 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 12 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 14 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 32 |
| `surrounding_agents[1].position_relative_to_ego.distance_m` | 35 |

**Not specified (null), 46 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as it is departing from the intersection and they are moving in opposite directions.

**Q2:** As the ego agent completes its left turn, what interaction is expected with surrounding agent #1?

**A2:** Surrounding agent #1 will yield to the ego agent because it is in the intersection and on a collision course with the ego agent, which is also in the intersection.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to continue its left turn and exit the intersection. It will need to navigate the speed bump ahead and yield to surrounding agent #1, which is on a potential collision path in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1718 |
| `interactions[0].type` | yielding |
| `interactions[0].ego_action` | Continue left turn and exit the intersection; yield to surrounding agent #1 and navigate the speed bump. |
| `interactions[0].surrounding_action` | Yield to the ego vehicle. |
| `interactions[0].collision_risk` | true |
| `behaviors.ego.name` | continue_left_turn_and_exit_intersection |
| `behaviors.ego.parameters.yield_to_agent` | 1718 |
| `behaviors.ego.parameters.navigate_speed_bump` | true |
| `behaviors.surrounding_agents[0].agent_id` | 1661 |
| `behaviors.surrounding_agents[0].name` | no_interaction |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 1718 |
| `behaviors.surrounding_agents[1].name` | yield |
| `behaviors.surrounding_agents[1].parameters.ego_also_expected_to_yield` | true |

**Not specified (null), 4 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`
