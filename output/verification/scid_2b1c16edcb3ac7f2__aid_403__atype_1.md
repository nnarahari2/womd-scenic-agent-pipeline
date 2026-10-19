# Verification report: scid_2b1c16edcb3ac7f2__aid_403__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 2b1c16edcb3ac7f2 |
| `ego_id` | 403 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 313 |
| `related_agent_ids[1]` | 403 |
| `related_agent_ids[2]` | 302 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent on its side of the road?

**A2:** There are 2 lanes on the ego agent's side.

**Q3:** Is there a crosswalk in the vicinity of the ego agent?

**A3:** The ego agent is approaching a crosswalk 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 2 |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 4 |

**Not specified (null), 11 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 12 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent positioned in relation to the intersection?

**A3:** The ego agent is heading towards the intersection with the intersection center 12.0 meters in front and 2.0 meters on the right.

**Q4:** Which lane is the ego agent currently occupying?

**A4:** The ego agent is on the 1 lane from the left.

**Q5:** What direction is the ego agent facing?

**A5:** The ego agent is heading towards the intersection.

**Q6:** What is the status of the traffic light affecting the ego agent?

**A6:** The traffic light for the ego agent is showing a green arrow.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 403 |
| `ego.speed_mps` | 12 |
| `ego.motion` | accelerating |
| `ego.lane.description` | 1 lane from the left |
| `ego.lane.index_from_left` | 1 |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 12 |
| `ego.position_relative_to_intersection.right_m` | 2 |
| `ego.heading.relative_to_intersection` | towards the intersection |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green arrow |

**Not specified (null), 11 fields:** `ego.maneuver`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 0 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 27 meters in front of the ego agent and 7 meters on the right.

**Q5:** How is surrounding agent #0 positioned in relation to the intersection?

**A5:** It is departing from the intersection and is at the opposite side of the intersection.

**Q6:** What lane is surrounding agent #0 on?

**A6:** This information is not provided.

**Q7:** What direction is surrounding agent #0 facing in relation to the intersection?

**A7:** It is heading left of the ego agent.

**Q8:** Is there a crosswalk in the vicinity of surrounding agent #0?

**A8:** It is approaching a crosswalk 4 meters ahead.

**Q9:** What type of agent is surrounding agent #2?

**A9:** Surrounding agent #2 is a vehicle.

**Q10:** What is the current speed of surrounding agent #2?

**A10:** Its current speed is 11 m/s.

**Q11:** What is the motion status of surrounding agent #2?

**A11:** It is decelerating.

**Q12:** Where is surrounding agent #2 in relation to the ego agent?

**A12:** It is 25 meters behind the ego agent.

**Q13:** How is surrounding agent #2 positioned in relation to the intersection?

**A13:** It is heading towards the intersection and is on the same side of the intersection as the ego agent.

**Q14:** What lane is surrounding agent #2 on?

**A14:** It is on the same lane as the ego agent.

**Q15:** What direction is surrounding agent #2 facing in relation to the intersection?

**A15:** It is heading in the same direction as the ego agent.

**Q16:** What is the status of the traffic light affecting surrounding agent #2?

**A16:** The traffic light for it is green 17.4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 313 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 27 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 7 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 4 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 302 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 11 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].lane.description` | same lane as the ego agent |
| `surrounding_agents[1].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 25 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].heading.relative_to_ego` | same_direction |
| `surrounding_agents[1].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[1].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[1].traffic_controls.traffic_light.distance_m` | 17.4 |

**Not specified (null), 37 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent as it is not moving and is at the opposite side of the intersection while the ego agent has a green arrow and is accelerating.

**Q2:** What interactions will occur between the ego agent and surrounding agent #2?

**A2:** Surrounding agent #2 will follow the ego agent as they are on the same lane and the ego agent is accelerating while surrounding agent #2 is decelerating.

**Q3:** What is the ego agent's next move in this driving scenario?

**A3:** The ego agent intends to proceed through the intersection as it has a green arrow indicating it can move without yielding. It will continue to accelerate and depart from the intersection, unaffected by surrounding agent #0 which is not moving, and followed by surrounding agent #2 which is behind it on the same lane.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 313 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 313 |
| `interactions[0].priority_agent` | 403 |
| `interactions[0].ego_action` | proceed through the intersection while accelerating |
| `interactions[0].surrounding_action` | yield to the ego agent; not moving |
| `interactions[1].surrounding_agent_id` | 302 |
| `interactions[1].type` | following |
| `interactions[1].leader_agent` | 403 |
| `interactions[1].follower_agent` | 302 |
| `interactions[1].ego_action` | continue accelerating and depart from the intersection |
| `interactions[1].surrounding_action` | follow the ego agent |
| `behaviors.ego.name` | proceed through the intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.next_action` | continue accelerating and depart from the intersection |
| `behaviors.ego.parameters.traffic_signal` | green arrow |
| `behaviors.surrounding_agents[0].agent_id` | 313 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.action` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | not moving |
| `behaviors.surrounding_agents[0].parameters.position` | opposite side of the intersection |
| `behaviors.surrounding_agents[1].agent_id` | 302 |
| `behaviors.surrounding_agents[1].name` | follow |
| `behaviors.surrounding_agents[1].parameters.action` | follow the ego agent |
| `behaviors.surrounding_agents[1].parameters.lane_relationship` | same lane as the ego agent |
| `behaviors.surrounding_agents[1].parameters.position` | behind the ego agent |

**Not specified (null), 6 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].collision_risk`
