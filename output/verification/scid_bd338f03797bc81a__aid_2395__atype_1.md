# Verification report: scid_bd338f03797bc81a__aid_2395__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | bd338f03797bc81a |
| `ego_id` | 2395 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1354 |
| `related_agent_ids[1]` | 2395 |
| `related_agent_ids[2]` | 1342 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's travel direction?

**A2:** There are four lanes on the ego agent's side.

**Q3:** Is there a traffic control device present at the intersection for the ego agent?

**A3:** Yes, there is a traffic light.

**Q4:** Where is the traffic light located in relation to the ego agent?

**A4:** The traffic light is 10.7 meters ahead of the ego agent.

**Q5:** What is the status of the traffic light for the ego agent at this moment?

**A5:** The traffic light for the ego agent is green.

**Q6:** Does the current scene include any pedestrian crosswalks?

**A6:** Yes, there is a crosswalk.

**Q7:** Where is the crosswalk situated in relation to the ego agent?

**A7:** The crosswalk is 4 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 4 |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | green |
| `environment.traffic_controls.traffic_light.distance_m` | 10.7 |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 4 |

**Not specified (null), 8 fields:** `environment.road_lane_description`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is moving at a constant speed.

**Q3:** Can you specify the ego agent's position in terms of lanes?

**A3:** The ego agent is on the first lane from the right.

**Q4:** What is the ego agent's direction of travel?

**A4:** The ego agent is heading towards the intersection.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** Yes, the ego agent is approaching a traffic light and a crosswalk.

**Q6:** Where is the traffic light in relation to the ego agent?

**A6:** The traffic light is 10.7 meters ahead of the ego agent.

**Q7:** What is the status of the traffic light affecting the ego agent?

**A7:** The traffic light is green.

**Q8:** Where is the crosswalk in relation to the ego agent?

**A8:** The crosswalk is 4 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 2395 |
| `ego.speed_mps` | 11 |
| `ego.motion` | constant speed |
| `ego.lane.description` | first lane from the right |
| `ego.lane.index_from_right` | 1 |
| `ego.intersection_state` | approaching |
| `ego.heading.relative_to_intersection` | towards the intersection |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | green |
| `ego.traffic_controls.crosswalk.present` | true |
| `ego.traffic_controls.crosswalk.distance_m` | 4 |

**Not specified (null), 11 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 3 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** It is 37 meters in front of the ego agent and 9 meters to the left.

**Q5:** How is surrounding agent #0 oriented with respect to the intersection?

**A5:** It is heading towards the intersection and is at the opposite side of the intersection.

**Q6:** What is the distance of surrounding agent #0 from the intersection center?

**A6:** It is 11 meters away from the intersection center.

**Q7:** Is surrounding agent #0 approaching any traffic control devices?

**A7:** Yes, it is approaching a crosswalk.

**Q8:** Where is the crosswalk in relation to surrounding agent #0?

**A8:** The crosswalk is 1 meter ahead of surrounding agent #0.

**Q9:** What type of agent is surrounding agent #2?

**A9:** Surrounding agent #2 is a vehicle.

**Q10:** What is the current speed of surrounding agent #2?

**A10:** It is not moving.

**Q11:** Where is surrounding agent #2 positioned in relation to the ego agent?

**A11:** It is 29 meters in front of the ego agent and 10 meters to the right.

**Q12:** How is surrounding agent #2 oriented with respect to the intersection?

**A12:** It is on the right of the intersection.

**Q13:** What is the distance of surrounding agent #2 from the intersection center?

**A13:** It is 19 meters away from the intersection center.

**Q14:** Is surrounding agent #2 approaching any traffic control devices?

**A14:** Yes, it is approaching a crosswalk.

**Q15:** Where is the crosswalk in relation to surrounding agent #2?

**A15:** The crosswalk is 2 meters ahead of surrounding agent #2.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1354 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 3 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 37 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 9 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 11 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 1 |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 1342 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 29 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 10 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 19 |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 2 |

**Not specified (null), 41 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].intersection_state`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].heading.relative_to_ego`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because they are both approaching the intersection and the traffic light is green for the ego agent, indicating that the ego agent must stop.

**Q2:** How will the presence of the crosswalk affect the interaction between the ego agent and surrounding agent #2?

**A2:** Surrounding agent #2 will yield to the ego agent because they are both going into the intersection, but surrounding agent #2 is not moving while the ego agent is already inside the intersection.

**Q3:** What will the ego agent aim to do in the upcoming moments?

**A3:** The ego agent intends to enter the intersection, but it has to stop at the red traffic light and wait for it to change to green before proceeding through the intersection. It will also yield to surrounding agents #0 who is already in the intersection. Therefore, the ego agent will wait until the lights turn green and the surrounding agent #0 passes before entering the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1354 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | ego |
| `interactions[0].priority_agent` | surrounding_agent |
| `interactions[0].ego_action` | wait for agent 0 to pass before entering the intersection |
| `interactions[0].surrounding_action` | pass through the intersection |
| `interactions[1].surrounding_agent_id` | 1342 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | surrounding_agent |
| `interactions[1].priority_agent` | ego |
| `interactions[1].ego_action` | proceed into the intersection |
| `interactions[1].surrounding_action` | yield to the ego |
| `behaviors.ego.name` | stop and wait, then enter the intersection |
| `behaviors.ego.parameters.traffic_light_state_in_qa` | red |
| `behaviors.ego.parameters.traffic_light_state_in_scenario` | green |
| `behaviors.ego.parameters.wait_for_green_and_for_agent_0_to_pass` | true |
| `behaviors.surrounding_agents[0].agent_id` | 1354 |
| `behaviors.surrounding_agents[0].name` | proceed through the intersection |
| `behaviors.surrounding_agents[0].parameters.interaction_qa_says_agent_is_already_in_intersection` | true |
| `behaviors.surrounding_agents[0].parameters.extracted_intersection_state` | approaching |
| `behaviors.surrounding_agents[1].agent_id` | 1342 |
| `behaviors.surrounding_agents[1].name` | yield to the ego |
| `behaviors.surrounding_agents[1].parameters.extracted_motion` | stationary |

**Not specified (null), 6 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
