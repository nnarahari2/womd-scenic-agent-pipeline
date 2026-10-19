# Verification report: scid_f8d5b2d42bcb5619__aid_857__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | f8d5b2d42bcb5619 |
| `ego_id` | 857 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 26 |
| `related_agent_ids[1]` | 857 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the layout of the intersection where the ego agent is currently located?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are present at the intersection?

**A2:** There is one stop sign at the intersection.

**Q3:** Is there a stop sign on the side of the ego agent within the intersection?

**A3:** No, there is no stop sign on the ego agent's side.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current activity within the intersection?

**A1:** The ego agent is turning left and exiting the intersection.

**Q2:** What is the ego agent's current speed?

**A2:** The ego agent's current speed is 3 meters per second.

**Q3:** Is the ego agent accelerating or decelerating at the moment?

**A3:** The ego agent is decelerating.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 857 |
| `ego.speed_mps` | 3 |
| `ego.motion` | decelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current position of surrounding agent #0 relative to the ego agent?

**A2:** Surrounding agent #0 is 38 meters in front of the ego agent and 11 meters to the left.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is not moving.

**Q4:** In which direction is surrounding agent #0 heading compared to the ego agent?

**A4:** Surrounding agent #0 is heading the opposite direction as the ego agent.

**Q5:** Where is surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is departing from the intersection and is on the right of the intersection.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** Surrounding agent #0 is 47 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 26 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].motion` | stationary |
| `surrounding_agents[0].intersection_state` | exiting |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 38 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 11 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 47 |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 23 fields:** `surrounding_agents[0].speed_mps`, `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What will be the nature of the interaction between the ego agent and surrounding agent #0?

**A1:** The ego agent will have no interaction with surrounding agent #0 as they are moving in opposite directions and there is a considerable distance between them.

**Q2:** What is the ego agent's plan for the immediate future?

**A2:** The ego agent intends to complete its left turn and exit the intersection. Since there is no stop sign on its side and no interaction with surrounding agent #0, it will proceed with its maneuver.

### Extracted values

| Field | Value |
|---|---|
| `interactions` | [] |
| `behaviors.ego.name` | complete_left_turn_and_exit_intersection |
| `behaviors.ego.parameters.action` | proceed |
| `behaviors.ego.parameters.maneuver` | left turn |
| `behaviors.ego.parameters.goal` | exit the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 26 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 1 field:** `behaviors.surrounding_agents[0].name`
