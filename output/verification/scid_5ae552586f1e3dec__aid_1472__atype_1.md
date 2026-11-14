# Verification report: scid_5ae552586f1e3dec__aid_1472__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 5ae552586f1e3dec |
| `ego_id` | 1472 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 677 |
| `related_agent_ids[1]` | 683 |
| `related_agent_ids[2]` | 1472 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the position of the intersection center relative to the ego agent?

**A2:** The intersection center is 6.0 meters in front of the ego agent and is 0.0 meters on the right of the ego agent.

**Q3:** Is there a traffic light present at the intersection for the ego agent?

**A3:** Yes, there is a traffic light for the ego agent.

**Q4:** What is the current status of the traffic light for the ego agent?

**A4:** The traffic light for the ego agent is showing a green arrow.

**Q5:** Is there a crosswalk in the vicinity of surrounding agent #0?

**A5:** Yes, there is a crosswalk 2 meters ahead of surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way intersection |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | green arrow |
| `environment.road_features.crosswalk.present` | true |
| `environment.intersection_center.front_m` | 6.0 |
| `environment.intersection_center.right_m` | 0.0 |

**Not specified (null), 9 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What maneuver is the ego agent currently executing?

**A1:** The ego agent is making a U-turn.

**Q2:** What is the ego agent's current speed?

**A2:** The ego agent's current speed is 8 m/s.

**Q3:** Can you describe the motion status of the ego agent?

**A3:** The ego agent is accelerating.

**Q4:** What is the ego agent's current activity in relation to the intersection?

**A4:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1472 |
| `ego.speed_mps` | 8 |
| `ego.motion` | accelerating |
| `ego.maneuver` | U-turn |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 6 m/s.

**Q3:** How is surrounding agent #0 moving?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the intersection?

**A4:** Surrounding agent #0 is departing from the intersection and is on the left of the intersection.

**Q5:** What is the distance of surrounding agent #0 from the intersection center?

**A5:** Surrounding agent #0 is 15 meters away from the intersection center.

**Q6:** What is the traffic light status for surrounding agent #0?

**A6:** The traffic light for surrounding agent #0 is showing a green arrow.

**Q7:** What type of agent is surrounding agent #1?

**A7:** Surrounding agent #1 is a vehicle.

**Q8:** What is the current speed of surrounding agent #1?

**A8:** The current speed of surrounding agent #1 is 7 m/s.

**Q9:** Can you describe the motion status of surrounding agent #1?

**A9:** Surrounding agent #1 is decelerating.

**Q10:** Where is surrounding agent #1 in relation to the intersection?

**A10:** Surrounding agent #1 is heading towards the intersection and is at the opposite side of the intersection.

**Q11:** What is the distance of surrounding agent #1 from the intersection center?

**A11:** Surrounding agent #1 is 29 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 677 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 6 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 15 |
| `surrounding_agents[0].heading.relative_to_intersection` | away |
| `surrounding_agents[0].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[0].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 683 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 7 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 29 |
| `surrounding_agents[1].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |

**Not specified (null), 43 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.front_m`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are expected between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are both departing from the intersection and the traffic light is green for both, indicating they can proceed without conflict.

**Q2:** How will the ego agent and surrounding agent #1 interact as they are in the intersection?

**A2:** The ego agent will yield to surrounding agent #1 because the ego agent is making a U-turn and surrounding agent #1 is heading towards the intersection from the opposite side, which means the ego agent should give way to oncoming traffic.

**Q3:** What is the anticipated intention of the ego agent in the near future?

**A3:** The ego agent intends to complete its U-turn and exit the intersection, following the green arrow traffic light which allows it to proceed with the maneuver. It will yield to surrounding agent #1 who is approaching the intersection from the opposite side.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 683 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1472 |
| `interactions[0].priority_agent` | 683 |
| `interactions[0].ego_action` | yield while completing the U-turn |
| `interactions[0].surrounding_action` | approach the intersection from the opposite side |
| `behaviors.ego.name` | complete U-turn and exit the intersection while yielding |
| `behaviors.ego.parameters.maneuver` | U-turn |
| `behaviors.ego.parameters.intersection_state` | exiting |
| `behaviors.ego.parameters.yields_to` | 683 |
| `behaviors.surrounding_agents[0].agent_id` | 677 |
| `behaviors.surrounding_agents[0].name` | proceed while departing the intersection |
| `behaviors.surrounding_agents[0].parameters.interaction_with_ego` | none |
| `behaviors.surrounding_agents[0].parameters.motion` | constant_speed |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | exiting |
| `behaviors.surrounding_agents[1].agent_id` | 683 |
| `behaviors.surrounding_agents[1].name` | approach the intersection |
| `behaviors.surrounding_agents[1].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[1].parameters.intersection_state` | approaching |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
