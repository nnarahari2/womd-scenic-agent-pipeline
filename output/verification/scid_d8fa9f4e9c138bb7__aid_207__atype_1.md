# Verification report: scid_d8fa9f4e9c138bb7__aid_207__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | d8fa9f4e9c138bb7 |
| `ego_id` | 207 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 207 |
| `related_agent_ids[1]` | 188 |
| `related_agent_ids[2]` | 189 |
| `related_agent_ids[3]` | 107 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 200 |
| `related_qa_ids[2]` | 201 |
| `related_qa_ids[3]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is one stop sign at the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 7 meters per second.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Can you specify the ego agent's current position in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What direction is the ego agent currently facing?

**A4:** The ego agent is going straight.

**Q5:** Is there a stop sign affecting the ego agent's movement?

**A5:** No.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 207 |
| `ego.speed_mps` | 7 |
| `ego.motion` | constant speed |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.stop_sign.present` | false |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #200?

**A1:** Surrounding agent #200 is a pedestrian.

**Q2:** What is the current speed of surrounding agent #200?

**A2:** Surrounding agent #200 is not moving.

**Q3:** Where is surrounding agent #200 positioned relative to the ego agent?

**A3:** Surrounding agent #200 is 6 meters on the right and 2 meters in front of the ego agent.

**Q4:** What is the current position of surrounding agent #200 in relation to the intersection?

**A4:** Surrounding agent #200 is departing from the intersection and is on the same side as the ego agent.

**Q5:** What type of agent is surrounding agent #201?

**A5:** Surrounding agent #201 is a pedestrian.

**Q6:** What is the current speed of surrounding agent #201?

**A6:** Surrounding agent #201 is not moving.

**Q7:** Where is surrounding agent #201 positioned relative to the ego agent?

**A7:** Surrounding agent #201 is 6 meters on the right and 3 meters in front of the ego agent.

**Q8:** What is the current position of surrounding agent #201 in relation to the intersection?

**A8:** Surrounding agent #201 is departing from the intersection and is on the same side as the ego agent.

**Q9:** What type of agent is surrounding agent #1?

**A9:** Surrounding agent #1 is a vehicle.

**Q10:** What is the current speed of surrounding agent #1?

**A10:** Surrounding agent #1 is not moving.

**Q11:** Where is surrounding agent #1 positioned relative to the ego agent?

**A11:** Surrounding agent #1 is 18 meters on the right and 6 meters behind the ego agent.

**Q12:** What is the current position of surrounding agent #1 in relation to the intersection?

**A12:** Surrounding agent #1 is on the same side of the intersection as the ego agent.

**Q13:** Is there a stop sign affecting the movement of surrounding agent #1?

**A13:** Yes, surrounding agent #1 is approaching a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 1 |
| `surrounding_agents[0].id` | 188 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 6 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 18 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].agent_number` | 200 |
| `surrounding_agents[1].type` | pedestrian |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 2 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 6 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[2].agent_number` | 201 |
| `surrounding_agents[2].type` | pedestrian |
| `surrounding_agents[2].speed_mps` | 0 |
| `surrounding_agents[2].motion` | stationary |
| `surrounding_agents[2].intersection_state` | exiting |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 3 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 6 |
| `surrounding_agents[2].position_relative_to_intersection.side` | same_side_as_ego |

**Not specified (null), 71 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].id`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].id`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #200?

**A1:** Surrounding agent #200 will have no interaction with the ego agent as they are both departing from the intersection and there is no indication of a crosswalk or traffic control that would cause them to interact.

**Q2:** What interactions are anticipated between the ego agent and surrounding agent #201?

**A2:** Surrounding agent #201 will have no interaction with the ego agent as they are both departing from the intersection and there is no indication of a crosswalk or traffic control that would cause them to interact.

**Q3:** How will the presence of the stop sign affect the interaction between the ego agent and surrounding agent #1?

**A3:** Surrounding agent #1 will yield to the ego agent because it is at a stop sign and not moving, while the ego agent is already in the intersection and exiting it.

**Q4:** What will the ego agent aim to do in the upcoming moments?

**A4:** The ego agent intends to continue exiting the intersection. There is a stop sign in the intersection, but it does not affect the ego agent's side. Therefore, the ego agent will proceed without the need to stop, and there are no interactions with surrounding agents #200 and #201 that would alter its course. Surrounding agent #1 will yield to the ego agent due to the stop sign, so the ego agent does not need to respond to it and will continue its path.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 188 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 188 |
| `interactions[0].priority_agent` | 207 |
| `interactions[0].ego_action` | continue exiting the intersection without stopping |
| `interactions[0].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.action` | proceed without stopping |
| `behaviors.ego.parameters.maneuver` | going straight |
| `behaviors.surrounding_agents[0].agent_id` | 188 |
| `behaviors.surrounding_agents[0].name` | yield to the ego |
| `behaviors.surrounding_agents[0].parameters.reason` | stop sign |
| `behaviors.surrounding_agents[1].name` | no interaction |
| `behaviors.surrounding_agents[1].parameters` | {} |
| `behaviors.surrounding_agents[2].name` | no interaction |
| `behaviors.surrounding_agents[2].parameters` | {} |

**Not specified (null), 5 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `behaviors.surrounding_agents[1].agent_id`, `behaviors.surrounding_agents[2].agent_id`
