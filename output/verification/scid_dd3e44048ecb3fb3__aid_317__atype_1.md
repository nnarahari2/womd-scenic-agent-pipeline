# Verification report: scid_dd3e44048ecb3fb3__aid_317__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | dd3e44048ecb3fb3 |
| `ego_id` | 317 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 54 |
| `related_agent_ids[1]` | 64 |
| `related_agent_ids[2]` | 317 |
| `related_agent_ids[3]` | 33 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |
| `related_qa_ids[3]` | 3 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the speed bump in relation to the ego agent?

**A2:** The ego agent is approaching a speed bump 4 meters ahead.

**Q3:** How many stop signs are there in the intersection?

**A3:** There are 1 stop signs in the intersection.

**Q4:** Is there a stop sign on the ego agent's side?

**A4:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 9 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is decelerating.

**Q3:** Where is the ego agent currently positioned in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent performing?

**A4:** The ego agent is turning right.

**Q5:** Which direction is the ego agent facing?

**A5:** The ego agent is exiting the intersection.

**Q6:** Is the ego agent approaching any traffic control devices?

**A6:** The ego agent is approaching a speed bump 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 317 |
| `ego.speed_mps` | 9 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | in the intersection |
| `ego.heading.relative_to_intersection` | exiting the intersection |
| `ego.traffic_controls.speed_bump.present` | true |
| `ego.traffic_controls.speed_bump.distance_m` | 4 |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** Its current speed is 3 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 20 meters in front of the ego agent and 6 meters on the left.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** It is on the left of the intersection and 7 meters away from the intersection center.

**Q6:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A6:** It is heading right of the ego agent.

**Q7:** Is surrounding agent #0 at a stop sign?

**A7:** Yes, it is at a stop sign.

**Q8:** What type of agent is surrounding agent #1?

**A8:** Surrounding agent #1 is a vehicle.

**Q9:** What is the speed of surrounding agent #1?

**A9:** Its current speed is 4 m/s.

**Q10:** What is the motion status of surrounding agent #1?

**A10:** It is decelerating.

**Q11:** Where is surrounding agent #1 in relation to the ego agent?

**A11:** It is 25 meters in front of the ego agent and 15 meters on the left.

**Q12:** What is the position of surrounding agent #1 in relation to the intersection?

**A12:** It is on the left of the intersection and 16 meters away from the intersection center.

**Q13:** What is the facing direction of surrounding agent #1 in relation to the ego agent?

**A13:** It is heading right of the ego agent.

**Q14:** Is surrounding agent #1 approaching a stop sign?

**A14:** Yes, it is approaching a stop sign 3 meters ahead.

**Q15:** What type of agent is surrounding agent #3?

**A15:** Surrounding agent #3 is a vehicle.

**Q16:** What is the speed of surrounding agent #3?

**A16:** It is not moving.

**Q17:** Where is surrounding agent #3 in relation to the ego agent?

**A17:** It is 19 meters on the right of the ego agent and 12 meters behind.

**Q18:** What is the position of surrounding agent #3 in relation to the intersection?

**A18:** It is on the same side of the intersection as the ego agent and 39 meters away from the intersection center.

**Q19:** What is the facing direction of surrounding agent #3 in relation to the ego agent?

**A19:** It is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 54 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 3 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 20 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 6 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 7 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 64 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 4 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 25 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 15 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 16 |
| `surrounding_agents[1].heading.relative_to_ego` | right |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[2].agent_number` | 3 |
| `surrounding_agents[2].id` | 33 |
| `surrounding_agents[2].type` | vehicle |
| `surrounding_agents[2].motion` | stationary |
| `surrounding_agents[2].position_relative_to_ego.behind_m` | 12 |
| `surrounding_agents[2].position_relative_to_ego.right_m` | 19 |
| `surrounding_agents[2].position_relative_to_intersection.distance_m` | 39 |
| `surrounding_agents[2].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[2].heading.relative_to_ego` | left |

**Not specified (null), 67 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].intersection_state`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].speed_mps`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].intersection_state`, `surrounding_agents[2].position_relative_to_ego.front_m`, `surrounding_agents[2].position_relative_to_ego.left_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.crosswalk.present`, `surrounding_agents[2].road_features.crosswalk.distance_m`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because it is at a stop sign and the ego agent is already in the intersection.

**Q2:** How will the ego agent and surrounding agent #1 interact as they approach the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent as it is approaching a stop sign and the ego agent is already in the intersection.

**Q3:** What is the nature of the interaction between the ego agent and surrounding agent #3?

**A3:** There will be no interaction between the ego agent and surrounding agent #3 as surrounding agent #3 is not moving and is on the same side of the intersection as the ego agent.

**Q4:** What is the ego agent's plan in the immediate future?

**A4:** The ego agent intends to continue exiting the intersection while decelerating for the speed bump ahead. It will not need to yield to surrounding agent #0 or #1 as they are at stop signs. Since surrounding agent #3 is not moving and on the same side of the intersection, the ego agent does not need to interact with it.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 54 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 54 |
| `interactions[0].priority_agent` | 317 |
| `interactions[0].ego_action` | continue exiting the intersection; does not need to yield |
| `interactions[0].surrounding_action` | yield to the ego at the stop sign |
| `interactions[1].surrounding_agent_id` | 64 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 64 |
| `interactions[1].priority_agent` | 317 |
| `interactions[1].ego_action` | continue exiting the intersection; does not need to yield |
| `interactions[1].surrounding_action` | yield to the ego while approaching the stop sign |
| `interactions[2].surrounding_agent_id` | 33 |
| `interactions[2].type` | no interaction |
| `interactions[2].ego_action` | continue exiting the intersection without interacting with the agent |
| `interactions[2].surrounding_action` | no interaction; the agent is stationary on the same side of the intersection as the ego |
| `behaviors.ego.name` | continue exiting the intersection while decelerating |
| `behaviors.ego.parameters.reason` | speed bump ahead |
| `behaviors.ego.parameters.speed_bump_distance_m` | 4 |
| `behaviors.surrounding_agents[0].agent_id` | 54 |
| `behaviors.surrounding_agents[0].name` | yield to the ego |
| `behaviors.surrounding_agents[0].parameters.reason` | at a stop sign while the ego is already in the intersection |
| `behaviors.surrounding_agents[1].agent_id` | 64 |
| `behaviors.surrounding_agents[1].name` | yield to the ego |
| `behaviors.surrounding_agents[1].parameters.reason` | approaching a stop sign while the ego is already in the intersection |
| `behaviors.surrounding_agents[2].agent_id` | 33 |
| `behaviors.surrounding_agents[2].name` | no interaction |
| `behaviors.surrounding_agents[2].parameters.motion` | stationary |
| `behaviors.surrounding_agents[2].parameters.position_relative_to_intersection` | same side as the ego |

**Not specified (null), 11 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].yielding_agent`, `interactions[2].priority_agent`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`
