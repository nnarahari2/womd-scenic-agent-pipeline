# Verification report: scid_152b307d6198baca__aid_1516__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 152b307d6198baca |
| `ego_id` | 1516 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1181 |
| `related_agent_ids[1]` | 1196 |
| `related_agent_ids[2]` | 1516 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There are 2 stop signs in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 0 m/s.

**Q2:** What is the ego agent currently doing in terms of movement?

**A2:** It is decelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent performing?

**A4:** It is turning left.

**Q5:** How far is the ego agent from the stop sign it is approaching?

**A5:** The ego agent is approaching a stop sign 12 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1516 |
| `ego.speed_mps` | 0 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 6 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 23 meters behind the ego agent and 6 meters on the left of the ego agent.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** It is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q6:** What type of agent is surrounding agent #1?

**A6:** Surrounding agent #1 is a vehicle.

**Q7:** What is the current speed of surrounding agent #1?

**A7:** Its current speed is 5 m/s.

**Q8:** What is the motion status of surrounding agent #1?

**A8:** It is accelerating.

**Q9:** Where is surrounding agent #1 in relation to the ego agent?

**A9:** It is 23 meters in front of the ego agent and 6 meters on the left of the ego agent.

**Q10:** What is the position of surrounding agent #1 with respect to the intersection?

**A10:** It is in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1181 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 6 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 23 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 1196 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 5 |
| `surrounding_agents[1].motion` | accelerating |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 23 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 6 |

**Not specified (null), 46 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will follow the ego agent as they are both heading towards the intersection on the same side and in the same direction.

**Q2:** How will the ego agent and surrounding agent #1 interact considering their positions and movements within the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent because it is in the intersection and the ego agent is entering the intersection, indicating that the ego agent must give way.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to complete its left turn in the intersection. It will decelerate as it approaches the stop sign and yield to surrounding agent #1 who is already in the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1181 |
| `interactions[0].type` | following |
| `interactions[0].leader_agent` | ego |
| `interactions[0].follower_agent` | 1181 |
| `interactions[0].ego_action` | heading toward the intersection |
| `interactions[0].surrounding_action` | follow the ego vehicle toward the intersection |
| `interactions[1].surrounding_agent_id` | 1196 |
| `interactions[1].type` | yielding |
| `interactions[1].ego_action` | decelerate, complete the left turn, and yield to surrounding agent 1196 |
| `interactions[1].surrounding_action` | stated to yield to the ego, but this conflicts with the stated ego action to yield to surrounding agent 1196 |
| `behaviors.ego.name` | complete left turn while decelerating and yielding |
| `behaviors.ego.parameters.maneuver` | turning left |
| `behaviors.ego.parameters.motion` | decelerating |
| `behaviors.ego.parameters.yielding_to_agent_id` | 1196 |
| `behaviors.ego.parameters.stop_sign_present` | true |
| `behaviors.surrounding_agents[0].agent_id` | 1181 |
| `behaviors.surrounding_agents[0].name` | follow the ego vehicle |
| `behaviors.surrounding_agents[0].parameters.leader_agent_id` | ego |
| `behaviors.surrounding_agents[0].parameters.direction` | same direction toward the intersection |
| `behaviors.surrounding_agents[1].agent_id` | 1196 |
| `behaviors.surrounding_agents[1].name` | yielding, with contradictory descriptions |
| `behaviors.surrounding_agents[1].parameters.stated_to_yield_to` | ego |
| `behaviors.surrounding_agents[1].parameters.ego_stated_to_yield_to` | 1196 |

**Not specified (null), 8 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
