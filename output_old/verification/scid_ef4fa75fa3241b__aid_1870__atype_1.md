# Verification report: scid_ef4fa75fa3241b__aid_1870__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | ef4fa75fa3241b |
| `ego_id` | 1870 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 457 |
| `related_agent_ids[1]` | 1870 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are available for the ego agent's direction of travel?

**A2:** There is only one lane in the ego agent's direction.

**Q3:** Is there a speed bump on the ego agent's path, and if so, how far ahead is it?

**A3:** The ego agent is approaching a speed bump 2 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4-way |
| `environment.lane_count` | 1 |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 2 |

**Not specified (null), 11 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current velocity?

**A1:** The ego agent's current speed is 11 m/s.

**Q2:** What can be said about the ego agent's motion at the moment?

**A2:** It is moving at a constant speed.

**Q3:** Where is the ego agent in relation to the intersection?

**A3:** The ego agent is heading towards the intersection.

**Q4:** How far is the ego agent from the center of the intersection?

**A4:** The intersection center is 11.0 meters in front of the ego agent.

**Q5:** What is the ego agent's position relative to the lanes?

**A5:** The ego agent is on the only lane in this direction.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1870 |
| `ego.speed_mps` | 11 |
| `ego.motion` | constant speed |
| `ego.lane.description` | only lane in this direction |
| `ego.intersection_state` | approaching |
| `ego.position_relative_to_intersection.front_m` | 11.0 |
| `ego.position_relative_to_intersection.distance_m` | 11.0 |
| `ego.heading.relative_to_intersection` | towards the intersection |

**Not specified (null), 14 fields:** `ego.maneuver`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Its current speed is 1 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** It is 41 meters in front of the ego agent and 10 meters on the left.

**Q5:** How is surrounding agent #0 oriented with respect to the intersection?

**A5:** It is heading towards the intersection and is at the opposite side of the intersection.

**Q6:** How far is surrounding agent #0 from the intersection center?

**A6:** It is 30 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 457 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 1 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 41 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 10 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 30 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |

**Not specified (null), 21 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].heading.relative_to_ego`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** The ego agent and surrounding agent #0 will have no interaction as they are heading in opposite directions and will pass by each other without conflict.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to continue at a constant speed and pass over the speed bump. It will then proceed through the intersection without needing to yield to surrounding agent #0, as they are not on a collision course.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 457 |
| `interactions[0].type` | no interaction; opposing-direction pass-by |
| `interactions[0].ego_action` | continue at constant speed, pass over the speed bump, then proceed through the intersection without yielding |
| `interactions[0].surrounding_action` | pass by the ego vehicle while heading in the opposite direction |
| `interactions[0].collision_risk` | no; they are not on a collision course |
| `behaviors.ego.name` | continue at constant speed, pass over the speed bump, then proceed through the intersection |
| `behaviors.ego.parameters` | {} |
| `behaviors.surrounding_agents[0].agent_id` | 457 |
| `behaviors.surrounding_agents[0].name` | pass by the ego vehicle without conflict |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 4 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`
