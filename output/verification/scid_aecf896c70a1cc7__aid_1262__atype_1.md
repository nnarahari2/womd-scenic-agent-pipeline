# Verification report: scid_aecf896c70a1cc7__aid_1262__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | aecf896c70a1cc7 |
| `ego_id` | 1262 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 686 |
| `related_agent_ids[1]` | 688 |
| `related_agent_ids[2]` | 802 |
| `related_agent_ids[3]` | 1262 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 200 |
| `related_qa_ids[3]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** The input does not specify the number of lanes on the side of the road the ego agent is currently on.

**Q3:** Is there a stop sign present at the intersection?

**A3:** Yes, there is one stop sign at the intersection.

**Q4:** Where is the stop sign located in relation to the surrounding agents?

**A4:** The stop sign is on the right of the intersection where surrounding agent #0 and surrounding agent #1 are located.

**Q5:** Are there any crosswalks mentioned in the current driving scenario?

**A5:** Yes, there are crosswalks mentioned.

**Q6:** Where are the crosswalks situated in relation to the surrounding agents?

**A6:** Surrounding agent #1 is approaching a crosswalk 4 meters ahead, and surrounding agent #200 is also approaching a crosswalk 4 meters ahead.

**Q7:** Are there any speed bumps indicated in the current driving scenario?

**A7:** No, there are no speed bumps indicated.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.speed_bump.present` | false |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 7 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Can you tell me the ego agent's position in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent facing?

**A4:** The ego agent is going straight.

**Q5:** Is the ego agent approaching any traffic controls?

**A5:** No, the ego agent is not approaching any traffic controls.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1262 |
| `ego.speed_mps` | 7 |
| `ego.motion` | constant speed |
| `ego.maneuver` | straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.traffic_light.present` | false |
| `ego.traffic_controls.stop_sign.present` | false |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Surrounding agent #0 is not moving.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is stationary.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** Surrounding agent #0 is 13 meters in front of the ego agent and 8 meters on the right.

**Q5:** How far is surrounding agent #0 from the intersection center?

**A5:** Surrounding agent #0 is 7 meters away from the intersection center.

**Q6:** What type of agent is surrounding agent #1?

**A6:** Surrounding agent #1 is a vehicle.

**Q7:** What is the current speed of surrounding agent #1?

**A7:** Surrounding agent #1's current speed is 2 m/s.

**Q8:** What is the motion status of surrounding agent #1?

**A8:** Surrounding agent #1 is decelerating.

**Q9:** Where is surrounding agent #1 positioned in relation to the ego agent?

**A9:** Surrounding agent #1 is 17 meters on the right and 12 meters in front of the ego agent.

**Q10:** How far is surrounding agent #1 from the intersection center?

**A10:** Surrounding agent #1 is 15 meters away from the intersection center.

**Q11:** What type of agent is surrounding agent #200?

**A11:** Surrounding agent #200 is a pedestrian.

**Q12:** What is the current speed of surrounding agent #200?

**A12:** Surrounding agent #200's current speed is 1 m/s.

**Q13:** What is the motion status of surrounding agent #200?

**A13:** Surrounding agent #200 is moving at a constant speed.

**Q14:** Where is surrounding agent #200 positioned in relation to the ego agent?

**A14:** Surrounding agent #200 is 11 meters in front of the ego agent and 9 meters on the left.

**Q15:** How far is surrounding agent #200 from the intersection center?

**A15:** Surrounding agent #200 is 11 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 686 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 0 |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 13 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 8 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 7 |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 688 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 2 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 12 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 17 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 15 |
| `surrounding_agents[1].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 4 |
| `surrounding_agents[2].agent_number` | 200 |
| `surrounding_agents[2].type` | pedestrian |
| `surrounding_agents[2].speed_mps` | 1 |
| `surrounding_agents[2].motion` | constant_speed |
| `surrounding_agents[2].position_relative_to_ego.front_m` | 11 |
| `surrounding_agents[2].position_relative_to_ego.left_m` | 9 |
| `surrounding_agents[2].position_relative_to_intersection.distance_m` | 11 |
| `surrounding_agents[2].road_features.crosswalk.present` | true |
| `surrounding_agents[2].road_features.crosswalk.distance_m` | 4 |

**Not specified (null), 66 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`, `surrounding_agents[2].id`, `surrounding_agents[2].maneuver`, `surrounding_agents[2].lane.description`, `surrounding_agents[2].lane.index_from_left`, `surrounding_agents[2].lane.index_from_right`, `surrounding_agents[2].lane.relationship_to_ego_lane`, `surrounding_agents[2].intersection_state`, `surrounding_agents[2].position_relative_to_ego.behind_m`, `surrounding_agents[2].position_relative_to_ego.right_m`, `surrounding_agents[2].position_relative_to_ego.distance_m`, `surrounding_agents[2].position_relative_to_intersection.front_m`, `surrounding_agents[2].position_relative_to_intersection.behind_m`, `surrounding_agents[2].position_relative_to_intersection.left_m`, `surrounding_agents[2].position_relative_to_intersection.right_m`, `surrounding_agents[2].position_relative_to_intersection.side`, `surrounding_agents[2].heading.relative_to_intersection`, `surrounding_agents[2].heading.relative_to_ego`, `surrounding_agents[2].traffic_controls.traffic_light.present`, `surrounding_agents[2].traffic_controls.traffic_light.state`, `surrounding_agents[2].traffic_controls.traffic_light.distance_m`, `surrounding_agents[2].traffic_controls.stop_sign.present`, `surrounding_agents[2].road_features.speed_bump.present`, `surrounding_agents[2].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is at a stop sign and not moving while the ego agent is exiting the intersection.

**Q2:** How will the ego agent and surrounding agent #1 interact as they approach the intersection?

**A2:** Surrounding agent #1 will yield to the ego agent as it is decelerating and approaching a stop sign while the ego agent is exiting the intersection.

**Q3:** What is the expected interaction between the ego agent and surrounding agent #200 in the intersection?

**A3:** Surrounding agent #200 will yield to the ego agent as the pedestrian is approaching a crosswalk and the ego agent is exiting the intersection.

**Q4:** What is the ego agent planning to do shortly?

**A4:** The ego agent intends to continue exiting the intersection. It will proceed as there are no traffic controls on its side to respond to. Surrounding agent #0 and surrounding agent #1 are both at stop signs and will yield to the ego agent, while surrounding agent #200, a pedestrian, is also likely to yield as the ego agent has the right of way while exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 686 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 686 |
| `interactions[0].priority_agent` | 1262 |
| `interactions[0].ego_action` | continue exiting the intersection |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `interactions[1].surrounding_agent_id` | 688 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 688 |
| `interactions[1].priority_agent` | 1262 |
| `interactions[1].ego_action` | continue exiting the intersection |
| `interactions[1].surrounding_action` | yield to the ego agent |
| `interactions[2].type` | yielding |
| `interactions[2].yielding_agent` | surrounding agent |
| `interactions[2].priority_agent` | 1262 |
| `interactions[2].ego_action` | continue exiting the intersection |
| `interactions[2].surrounding_action` | likely yield to the ego agent |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 686 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 688 |
| `behaviors.surrounding_agents[1].name` | yield to the ego agent |
| `behaviors.surrounding_agents[1].parameters` | {} |
| `behaviors.surrounding_agents[2].name` | likely yield to the ego agent |
| `behaviors.surrounding_agents[2].parameters` | {} |

**Not specified (null), 11 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`, `interactions[2].surrounding_agent_id`, `interactions[2].leader_agent`, `interactions[2].follower_agent`, `interactions[2].collision_risk`, `behaviors.surrounding_agents[2].agent_id`
