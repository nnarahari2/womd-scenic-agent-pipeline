# Verification report: scid_86a7a6d0de40fc78__aid_1185__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 86a7a6d0de40fc78 |
| `ego_id` | 1185 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 272 |
| `related_agent_ids[1]` | 1185 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many lanes are there on the side of the road the ego agent is currently on?

**A2:** There are 2 lanes on the ego agent's side.

**Q3:** Is there a traffic control device present at the intersection for the ego agent?

**A3:** Yes, there is a traffic light.

**Q4:** Where is the traffic light located in relation to the ego agent?

**A4:** The traffic light is 3.7 meters ahead of the ego agent.

**Q5:** Does the current scene include any pedestrian crosswalks?

**A5:** Yes, there is a crosswalk.

**Q6:** Where is the crosswalk situated in relation to the ego agent?

**A6:** The crosswalk is 2 meters ahead of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.lane_count` | 2 |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.distance_m` | 3.7 |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 2 |

**Not specified (null), 9 fields:** `environment.road_lane_description`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 6 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Can you specify the ego agent's current position in terms of lanes?

**A3:** The ego agent is on the 1 lane from the left.

**Q4:** What is the status of the traffic light affecting the ego agent?

**A4:** The traffic light for the ego agent is red.

**Q5:** How does the traffic light influence the ego agent's behavior at this moment?

**A5:** The red traffic light requires the ego agent to stop.

**Q6:** Is there a stop sign that the ego agent needs to be aware of?

**A6:** No.

**Q7:** Is the ego agent approaching any speed bumps?

**A7:** No.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1185 |
| `ego.speed_mps` | 6 |
| `ego.motion` | accelerating |
| `ego.lane.description` | 1 lane from the left |
| `ego.lane.index_from_left` | 1 |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | red |
| `ego.traffic_controls.stop_sign.present` | false |
| `ego.traffic_controls.speed_bump.present` | false |

**Not specified (null), 13 fields:** `ego.maneuver`, `ego.lane.index_from_right`, `ego.intersection_state`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 9 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is moving at a constant speed.

**Q4:** Where is surrounding agent #0 positioned in relation to the ego agent?

**A4:** Surrounding agent #0 is 29 meters on the left and 16 meters in front of the ego agent.

**Q5:** How far is surrounding agent #0 from the intersection center?

**A5:** Surrounding agent #0 is 31 meters away from the intersection center.

**Q6:** What is the direction of surrounding agent #0 in relation to the ego agent?

**A6:** Surrounding agent #0 is heading right of the ego agent.

**Q7:** Is surrounding agent #0 approaching any traffic control devices?

**A7:** Yes, surrounding agent #0 is approaching a crosswalk.

**Q8:** Where is the crosswalk in relation to surrounding agent #0?

**A8:** The crosswalk is 4 meters ahead of surrounding agent #0.

**Q9:** Is surrounding agent #0 approaching any stop signs?

**A9:** No.

**Q10:** Is surrounding agent #0 approaching any speed bumps?

**A10:** No.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 272 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 9 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 16 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 29 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 31 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | false |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 4 |
| `surrounding_agents[0].road_features.speed_bump.present` | false |

**Not specified (null), 19 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** The ego agent will yield to surrounding agent #0 because they are both approaching the intersection and the traffic light is red for the ego agent, indicating that the ego agent must stop.

**Q2:** What is the ego agent's plan in the immediate future?

**A2:** The ego agent intends to stop at the red traffic light and wait for it to change to green before proceeding through the intersection. It will also yield to surrounding agent #0 who is already in the intersection. Therefore, the ego agent will wait until the lights turn green and the surrounding agent #0 passes before entering the intersection.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 272 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | ego |
| `interactions[0].priority_agent` | 272 |
| `interactions[0].ego_action` | stop at the red light and wait until it turns green and agent 272 passes before entering the intersection |
| `interactions[0].surrounding_action` | pass before the ego enters the intersection |
| `behaviors.ego.name` | stop and yield |
| `behaviors.ego.parameters.traffic_light` | red |
| `behaviors.ego.parameters.wait_for` | green light and agent 272 to pass |
| `behaviors.ego.parameters.then` | enter the intersection |
| `behaviors.surrounding_agents[0].agent_id` | 272 |
| `behaviors.surrounding_agents[0].name` | pass through the intersection |
| `behaviors.surrounding_agents[0].parameters` | {} |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
