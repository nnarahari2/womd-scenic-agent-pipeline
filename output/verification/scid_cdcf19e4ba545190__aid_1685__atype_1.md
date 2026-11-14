# Verification report: scid_cdcf19e4ba545190__aid_1685__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | cdcf19e4ba545190 |
| `ego_id` | 1685 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 300 |
| `related_agent_ids[1]` | 308 |
| `related_agent_ids[2]` | 332 |
| `related_agent_ids[3]` | 1685 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is 1 stop sign at the intersection.

**Q3:** Where is the stop sign located in relation to the ego agent?

**A3:** The stop sign is 4 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 3 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is accelerating.

**Q3:** What is the ego agent's current position in relation to the intersection center?

**A3:** The intersection center is 22.0 meters on the left and 7.0 meters in front of the ego agent.

**Q4:** Which direction is the ego agent turning?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent entering or exiting the intersection?

**A5:** The ego agent is entering the intersection.

**Q6:** Is there a stop sign affecting the ego agent's movement?

**A6:** Yes, the ego agent is approaching a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1685 |
| `ego.speed_mps` | 3 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | entering |
| `ego.position_relative_to_intersection.behind_m` | 7 |
| `ego.position_relative_to_intersection.right_m` | 22 |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** Its current speed is 9 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 23 meters on the left and 12 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** It is in the intersection.

**Q6:** What direction is surrounding agent #0 facing in relation to the ego agent?

**A6:** It is heading left of the ego agent.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the speed of surrounding agent #1?

**A8:** Its current speed is 1 m/s.

**Q9:** What is the motion status of surrounding agent #1?

**A9:** It is decelerating.

**Q10:** Where is surrounding agent #1 in relation to the ego agent?

**A10:** It is 10 meters behind the ego agent.

**Q11:** What is the position of surrounding agent #1 in relation to the intersection?

**A11:** It is heading towards the intersection on the same side as the ego agent.

**Q12:** What direction is surrounding agent #1 facing in relation to the ego agent?

**A12:** It is heading in the same direction as the ego agent.

**Q13:** Is there a stop sign affecting the movement of surrounding agent #1?

**A13:** Yes, it is approaching a stop sign 15 meters ahead.

**Q14:** What type of agent is surrounding agent #2?

**A14:** Surrounding agent #2 is a vehicle.

**Q15:** What is the speed of surrounding agent #2?

**A15:** Its current speed is 12 m/s.

**Q16:** What is the motion status of surrounding agent #2?

**A16:** It is decelerating.

**Q17:** Where is surrounding agent #2 in relation to the ego agent?

**A17:** It is 24 meters on the right and 18 meters in front of the ego agent.

**Q18:** What is the position of surrounding agent #2 in relation to the intersection?

**A18:** It is heading towards the intersection on the same side as the ego agent.

**Q19:** What direction is surrounding agent #2 facing in relation to the ego agent?

**A19:** It is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 300 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 9 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 23 |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 308 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 1 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.behind_m` | 10 |
| `surrounding_agents[1].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].heading.relative_to_ego` | same_direction |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[2].agent_number` | 2 |
| `surrounding_agents[2].id` | 332 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].speed_mps` | 12 |
| `surrounding_agents[2].motion` | decelerating |
| `surrounding_agents[2].intersection_state` | approaching |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 18 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 24 |
| `surrounding_agents[2].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[2].heading.relative_to_intersection` | toward |
| `surrounding_agents[2].heading.relative_to_ego` | left |

**Not specified (null), 65 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.distance_m`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are expected between the ego agent and surrounding agent #0 as they are both in the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is on the left of the ego agent and they are both in the intersection, with the ego agent having the right of way due to the stop sign.

**Q2:** How will the ego agent and surrounding agent #1 interact considering their positions and directions?

**A2:** Surrounding agent #1 will yield to the ego agent as it is behind the ego agent and approaching a stop sign, indicating that it must stop.

**Q3:** What kind of interaction will take place between the ego agent and surrounding agent #2?

**A3:** Surrounding agent #2 will yield to the ego agent because it is on the right of the ego agent and they are both heading towards the intersection, with the ego agent having the right of way due to the stop sign.

**Q4:** What is the anticipated intention of the ego agent in the near future?

**A4:** The ego agent intends to complete its right turn at the intersection. It will yield to surrounding agent #0 who is on its left and has the right of way. It will not need to yield to surrounding agent #1 who is behind it and will stop at the stop sign. Surrounding agent #2, being on the right, will yield to the ego agent. Therefore, the ego agent will proceed with its right turn after yielding to surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 300 |
| `interactions[0].type` | yielding (conflicting directions stated) |
| `interactions[0].ego_action` | yield to agent 300, then proceed with the right turn |
| `interactions[0].surrounding_action` | yield to the ego |
| `interactions[1].surrounding_agent_id` | 308 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 308 |
| `interactions[1].priority_agent` | 1685 |
| `interactions[1].ego_action` | does not need to yield |
| `interactions[1].surrounding_action` | yield to the ego and stop at the stop sign |
| `interactions[2].surrounding_agent_id` | 332 |
| `interactions[2].type` | yielding |
| `interactions[2].yielding_agent` | 332 |
| `interactions[2].priority_agent` | 1685 |
| `interactions[2].ego_action` | proceed with the right turn after yielding to agent 300 |
| `interactions[2].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | complete right turn |
| `behaviors.ego.parameters.yield_to_agent_id` | 300 |
| `behaviors.ego.parameters.then_proceed` | true |
| `behaviors.surrounding_agents[0].agent_id` | 300 |
| `behaviors.surrounding_agents[0].name` | yield (conflicting statements) |
| `behaviors.surrounding_agents[0].parameters.stated_to_yield_to_ego` | true |
| `behaviors.surrounding_agents[0].parameters.ego_also_stated_to_yield_to_agent` | true |
| `behaviors.surrounding_agents[1].agent_id` | 308 |
| `behaviors.surrounding_agents[1].name` | yield and stop |
| `behaviors.surrounding_agents[1].parameters.yield_to_ego` | true |
| `behaviors.surrounding_agents[1].parameters.stop_at_stop_sign` | true |
| `behaviors.surrounding_agents[2].agent_id` | 332 |
| `behaviors.surrounding_agents[2].name` | yield |
| `behaviors.surrounding_agents[2].parameters.yield_to_ego` | true |

**Not specified (null), 11 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
