# Verification report: scid_51ecf4dc5c48fb5b__aid_1627__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 51ecf4dc5c48fb5b |
| `ego_id` | 1627 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 40 |
| `related_agent_ids[1]` | 1627 |
| `related_agent_ids[2]` | 37 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There are 3 stop signs in the intersection.

**Q3:** Where is the ego agent in relation to the stop sign?

**A3:** The ego agent is approaching a stop sign 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 5 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** What is the ego agent's current position in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent currently turning?

**A4:** The ego agent is turning left.

**Q5:** Is the ego agent exiting or entering the intersection?

**A5:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1627 |
| `ego.speed_mps` | 5 |
| `ego.motion` | constant speed |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 18 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 24 meters behind and 8 meters on the left of the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** Surrounding agent #0 is 29 meters away from the intersection center.

**Q7:** What direction is surrounding agent #0 heading relative to the ego agent?

**A7:** Surrounding agent #0 is heading right of the ego agent.

**Q8:** What type of agent is surrounding agent #2?

**A8:** Surrounding agent #2 is a vehicle.

**Q9:** What is the current speed of surrounding agent #2?

**A9:** The current speed of surrounding agent #2 is 17 m/s.

**Q10:** What is the motion status of surrounding agent #2?

**A10:** Surrounding agent #2 is moving at a constant speed.

**Q11:** Where is surrounding agent #2 in relation to the ego agent?

**A11:** Surrounding agent #2 is 6 meters on the right and 2 meters in front of the ego agent.

**Q12:** What is the position of surrounding agent #2 in relation to the intersection?

**A12:** Surrounding agent #2 is in the intersection.

**Q13:** How far is surrounding agent #2 from the ego agent?

**A13:** Surrounding agent #2 is 7 meters away from the ego agent.

**Q14:** What direction is surrounding agent #2 heading relative to the ego agent?

**A14:** Surrounding agent #2 is heading in the same direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 40 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 18 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 24 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 8 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 29 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 37 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 17 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | inside |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 2 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 6 |
| `surrounding_agents[1].position_relative_to_ego.distance_m` | 7 |
| `surrounding_agents[1].heading.relative_to_ego` | same_direction |

**Not specified (null), 42 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are on different paths with no conflict.

**Q2:** How will the ego agent and surrounding agent #2 interact within the intersection?

**A2:** Surrounding agent #2 will yield to the ego agent because they are both in the intersection, but the ego agent is already in the process of exiting the intersection.

**Q3:** What is the ego agent planning to do shortly?

**A3:** The ego agent intends to complete its left turn and exit the intersection. It will continue to move at a constant speed or possibly accelerate as indicated by the future moment description. The ego agent will not need to yield to surrounding agent #0 as there is no interaction, and surrounding agent #2 will yield to the ego agent since the ego agent is already exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 37 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 37 |
| `interactions[0].ego_action` | complete left turn and exit the intersection |
| `interactions[0].surrounding_action` | yield to the ego vehicle |
| `behaviors.ego.name` | complete left turn and exit the intersection |
| `behaviors.ego.parameters.motion` | constant speed or possibly accelerate |
| `behaviors.surrounding_agents[0].agent_id` | 40 |
| `behaviors.surrounding_agents[0].name` | no interaction with the ego vehicle |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 37 |
| `behaviors.surrounding_agents[1].name` | yield to the ego vehicle |
| `behaviors.surrounding_agents[1].parameters` | {} |

**Not specified (null), 4 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
