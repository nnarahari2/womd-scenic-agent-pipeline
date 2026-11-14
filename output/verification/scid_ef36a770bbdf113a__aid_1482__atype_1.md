# Verification report: scid_ef36a770bbdf113a__aid_1482__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | ef36a770bbdf113a |
| `ego_id` | 1482 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1091 |
| `related_agent_ids[1]` | 1482 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** Is there a crosswalk in the vicinity of the ego agent?

**A2:** The ego agent is approaching a crosswalk 4 meters ahead.

**Q3:** What is the status of the traffic light for the ego agent at this moment?

**A3:** Traffic Light for the ego agent is green.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | green |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 4 |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 9 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** It is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent turning?

**A4:** It is turning left.

**Q5:** How is the traffic light influencing the ego agent's behavior at this moment?

**A5:** The traffic light is green, allowing the ego agent to proceed.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1482 |
| `ego.speed_mps` | 9 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 12 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Can you describe the position of surrounding agent #0 relative to the ego agent?

**A4:** It is 42 meters in front of the ego agent and 6 meters on the left.

**Q5:** Where is surrounding agent #0 in relation to the intersection?

**A5:** It is at the opposite side of the intersection.

**Q6:** What is the distance of surrounding agent #0 from the intersection center?

**A6:** It is 37 meters away from the intersection center.

**Q7:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A7:** It is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1091 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 12 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 42 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 37 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 21 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because the ego agent has the right of way due to the green traffic light, and surrounding agent #0 is decelerating as it approaches the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its left turn while exiting the intersection, as it has the right of way with the green traffic light and there are no other agents or traffic controls affecting its path.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1091 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1091 |
| `interactions[0].priority_agent` | 1482 |
| `interactions[0].ego_action` | complete its left turn while exiting the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent while decelerating |
| `behaviors.ego.name` | complete left turn |
| `behaviors.ego.parameters.phase` | exiting the intersection |
| `behaviors.ego.parameters.traffic_light` | green |
| `behaviors.surrounding_agents[0].agent_id` | 1091 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | approaching |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
