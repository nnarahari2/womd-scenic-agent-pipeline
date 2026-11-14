# Verification report: scid_fa4c2fb094b573ab__aid_982__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | fa4c2fb094b573ab |
| `ego_id` | 982 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 691 |
| `related_agent_ids[1]` | 982 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There is only one lane in the ego agent's direction.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.lane_count` | 1 |

**Not specified (null), 13 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the current speed of the ego agent?

**A1:** The ego agent's current speed is 16 m/s.

**Q2:** Is the ego agent increasing or decreasing its speed at the moment?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** How far is the ego agent from the center of the intersection?

**A4:** The intersection center is 12.0 meters in front of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 982 |
| `ego.speed_mps` | 16 |
| `ego.motion` | accelerating |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 12.0 |
| `ego.position_relative_to_intersection.distance_m` | 12.0 |
| `ego.heading.relative_to_intersection` | towards_intersection |

**Not specified (null), 15 fields:** `ego.maneuver`, `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 5 m/s.

**Q3:** Is surrounding agent #0 increasing or decreasing its speed?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 21 meters in front of the ego agent and 9 meters on the right.

**Q5:** In which direction is surrounding agent #0 heading relative to the ego agent?

**A5:** It is heading left of the ego agent.

**Q6:** Where is surrounding agent #0 in relation to the intersection?

**A6:** It is heading towards the intersection and is on the right of the intersection.

**Q7:** How far is surrounding agent #0 from the center of the intersection?

**A7:** It is 22 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 691 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 5 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 21 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 9 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 22 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 21 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** The ego agent will yield to surrounding agent #0 because they are both approaching the intersection, and the ego agent is accelerating while surrounding agent #0 is decelerating, indicating that the ego agent will likely reach the intersection after surrounding agent #0.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue through the intersection. It will yield to surrounding agent #0 who is already closer to the intersection and decelerating, suggesting that surrounding agent #0 will enter the intersection first. Therefore, the ego agent will adjust its speed accordingly to allow surrounding agent #0 to pass.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 691 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | ego |
| `interactions[0].ego_action` | continue through the intersection while adjusting speed to let surrounding agent |
| `interactions[0].surrounding_action` | enter the intersection before the ego and pass |
| `behaviors.ego.name` | yield while continuing through the intersection |
| `behaviors.ego.parameters.yielding_to_agent_id` | 691 |
| `behaviors.ego.parameters.speed_adjustment` | allow surrounding agent |
| `behaviors.ego.parameters.intended_maneuver` | continue through the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 691 |
| `behaviors.surrounding_agents[0].name` | enter the intersection before the ego and pass |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |

**Not specified (null), 4 fields:** `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
