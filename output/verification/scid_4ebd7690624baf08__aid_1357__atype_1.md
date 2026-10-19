# Verification report: scid_4ebd7690624baf08__aid_1357__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 4ebd7690624baf08 |
| `ego_id` | 1357 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1267 |
| `related_agent_ids[1]` | 1357 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the intersection in relation to the ego agent?

**A2:** The intersection center is 14.0 meters in front of the ego agent and 2.0 meters on the left.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.intersection_center.front_m` | 14.0 |
| `environment.intersection_center.left_m` | 2.0 |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 4 m/s.

**Q2:** What is the ego agent's motion status?

**A2:** The ego agent is accelerating.

**Q3:** What is the ego agent's current position in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent turning?

**A4:** The ego agent is turning right.

**Q5:** Is the ego agent entering or exiting the intersection?

**A5:** The ego agent is exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1357 |
| `ego.speed_mps` | 4 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | exiting |

**Not specified (null), 17 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the speed of surrounding agent #0?

**A2:** The speed of surrounding agent #0 is 1 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** Surrounding agent #0 is 12 meters in front of the ego agent and 4 meters on the left.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is in the intersection.

**Q6:** How far is surrounding agent #0 from the ego agent?

**A6:** Surrounding agent #0 is 13 meters away from the ego agent.

**Q7:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A7:** Surrounding agent #0 is heading the opposite direction as the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1267 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 1 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 4 |
| `surrounding_agents[0].position_relative_to_ego.distance_m` | 13 |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 22 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they are both in the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because they are both in the intersection and surrounding agent #0 is in front of the ego agent, indicating that the ego agent must give way.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its right turn and exit the intersection. It will yield to surrounding agent #0 who is already in the intersection and in front of the ego agent. Therefore, the ego agent will continue its right turn while giving way to surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1267 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1357 |
| `interactions[0].priority_agent` | 1267 |
| `interactions[0].ego_action` | Continue its right turn while yielding to surrounding agent #0. |
| `behaviors.ego.name` | Continue right turn while yielding |
| `behaviors.ego.parameters.maneuver` | turning right |
| `behaviors.ego.parameters.action` | Complete the right turn and exit the intersection |
| `behaviors.ego.parameters.yielding_to` | 1267 |
| `behaviors.surrounding_agents[0].agent_id` | 1267 |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 5 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].surrounding_action`, `interactions[0].collision_risk`, `behaviors.surrounding_agents[0].name`
