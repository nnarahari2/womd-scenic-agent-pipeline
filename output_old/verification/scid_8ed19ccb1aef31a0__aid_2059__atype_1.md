# Verification report: scid_8ed19ccb1aef31a0__aid_2059__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 8ed19ccb1aef31a0 |
| `ego_id` | 2059 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 2059 |
| `related_agent_ids[1]` | 1999 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There is only one lane in the ego agent's direction.

**Q3:** Where is the stop sign located in relation to the ego agent?

**A3:** The ego agent is at a stop sign.

**Q4:** How many stop signs are there at the intersection?

**A4:** There are 2 stop signs in the intersection.

**Q5:** Is there a speed bump in the vicinity of the ego agent?

**A5:** The ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 1 |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 2 |

**Not specified (null), 10 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 13 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection, 9.0 meters in front and 10.0 meters on the left.

**Q4:** Which lane is the ego agent currently on?

**A4:** The ego agent is on the only lane in this direction.

**Q5:** What is the ego agent's current direction of travel?

**A5:** The ego agent is heading towards the intersection.

**Q6:** Is the ego agent influenced by any traffic control devices?

**A6:** Yes, the ego agent is at a stop sign and is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2059 |
| `ego.speed_mps` | 13 |
| `ego.motion` | accelerating |
| `ego.lane.description` | the only lane in this direction |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 9.0 |
| `ego.position_relative_to_intersection.left_m` | 10.0 |
| `ego.heading.relative_to_intersection` | towards the intersection |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 12 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #1?

**A1:** Surrounding agent #1 is a vehicle.

**Q2:** What is the speed of surrounding agent #1?

**A2:** Surrounding agent #1's current speed is 7 m/s.

**Q3:** What is the motion status of surrounding agent #1?

**A3:** Surrounding agent #1 is accelerating.

**Q4:** Can you describe the position of surrounding agent #1 relative to the ego agent?

**A4:** Surrounding agent #1 is 12 meters behind and 6 meters on the left of the ego agent.

**Q5:** What is the position of surrounding agent #1 in relation to the intersection?

**A5:** Surrounding agent #1 is departing from the intersection and is on the same side as the ego agent, 21 meters away from the intersection center.

**Q6:** What is the facing direction of surrounding agent #1 relative to the intersection?

**A6:** Surrounding agent #1 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 1999 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 7 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 21 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | away |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #1 as they navigate the intersection?

**A1:** Surrounding agent #1 will have no interaction with the ego agent as it is departing from the intersection and they are not on a collision course.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to proceed through the intersection after stopping at the stop sign and slowing down for the speed bump. It will then continue to accelerate and depart from the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1999 |
| `interactions[0].type` | no interaction |
| `interactions[0].ego_action` | proceed through the intersection after stopping at the stop sign and slowing down for the speed bump, then accelerate and depart |
| `interactions[0].surrounding_action` | departing from the intersection |
| `interactions[0].collision_risk` | false |
| `behaviors.ego.name` | proceed through the intersection and depart |
| `behaviors.ego.parameters.stop_at_stop_sign` | true |
| `behaviors.ego.parameters.slow_down_for_speed_bump` | true |
| `behaviors.ego.parameters.accelerate_after_slowing` | true |
| `behaviors.surrounding_agents[0].agent_id` | 1999 |
| `behaviors.surrounding_agents[0].name` | depart from the intersection |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 4 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`
