# Verification report: scid_65d04ab636ff6356__aid_1592__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 65d04ab636ff6356 |
| `ego_id` | 1592 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1588 |
| `related_agent_ids[1]` | 1592 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the ego agent's current action within the intersection?

**A2:** It is going straight and exiting the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |

**Not specified (null), 14 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 13 m/s.

**Q2:** Is the ego agent's speed constant or changing?

**A2:** It is accelerating.

**Q3:** In which part of the intersection is the ego agent currently located?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** It is going straight.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1592 |
| `ego.speed_mps` | 13 |
| `ego.motion` | accelerating |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 7 m/s.

**Q3:** Is surrounding agent #0 maintaining its speed or is there a change?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 23 meters in front of the ego agent and 10 meters on the left.

**Q5:** What is the current position of surrounding agent #0 in relation to the intersection?

**A5:** It is heading towards the intersection and is on the left of the intersection.

**Q6:** How far is surrounding agent #0 from the center of the intersection?

**A6:** It is 20 meters away from the intersection center.

**Q7:** In which direction is surrounding agent #0 moving relative to the ego agent?

**A7:** It is heading left of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1588 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 7 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 23 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 10 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 20 |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | left |

**Not specified (null), 21 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as it is departing from the intersection and they are not on a collision course.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue accelerating while exiting the intersection. There are no other agents or traffic controls mentioned that would affect its intention, so it will proceed to exit the intersection without any required response to surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1588 |
| `interactions[0].type` | no interaction |
| `interactions[0].ego_action` | continue accelerating while exiting the intersection |
| `interactions[0].surrounding_action` | departing from the intersection |
| `interactions[0].collision_risk` | false |
| `behaviors.ego.name` | continue accelerating while exiting the intersection |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 1588 |
| `behaviors.surrounding_agents[0].name` | no interaction with the ego agent |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 4 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`
