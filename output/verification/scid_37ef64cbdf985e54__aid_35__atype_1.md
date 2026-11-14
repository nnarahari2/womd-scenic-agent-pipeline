# Verification report: scid_37ef64cbdf985e54__aid_35__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 37ef64cbdf985e54 |
| `ego_id` | 35 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 10 |
| `related_agent_ids[1]` | 35 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many speed bumps are there in the vicinity of the ego agent, and where are they located?

**A2:** There are two speed bumps ahead of the ego agent, one is 3 meters ahead and the other is 4 meters ahead.

**Q3:** Are there any stop signs affecting the ego agent's movement at this intersection?

**A3:** No, there are no stop signs on the ego agent's side.

**Q4:** Is there a stop sign present for any of the surrounding agents?

**A4:** Yes, there is a stop sign for surrounding agent #0, 8 meters ahead of it.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 3 |

**Not specified (null), 11 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 8 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** The ego agent is going straight.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is approaching two speed bumps.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 35 |
| `ego.speed_mps` | 8 |
| `ego.motion` | accelerating |
| `ego.maneuver` | going straight |
| `ego.intersection_state` | inside |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 5 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 located in relation to the ego agent?

**A4:** Surrounding agent #0 is 23 meters on the left and 12 meters in front of the ego agent.

**Q5:** How is surrounding agent #0 positioned with respect to the intersection?

**A5:** Surrounding agent #0 is on the left of the intersection and 22 meters away from the intersection center.

**Q6:** What is the direction of travel for surrounding agent #0 in relation to the ego agent?

**A6:** Surrounding agent #0 is heading right of the ego agent.

**Q7:** Is surrounding agent #0 approaching any traffic control devices?

**A7:** Surrounding agent #0 is approaching a stop sign and a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 10 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 5 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 12 |
| `surrounding_agents[0].position_relative_to_ego.left_m` | 23 |
| `surrounding_agents[0].position_relative_to_intersection.left_m` | 22 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 22 |
| `surrounding_agents[0].heading.relative_to_ego` | right |
| `surrounding_agents[0].traffic_controls.stop_sign.present` | true |
| `surrounding_agents[0].road_features.speed_bump.present` | true |

**Not specified (null), 20 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].intersection_state`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What will be the nature of the interaction between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because it is approaching a stop sign and the ego agent is already in the intersection without a stop sign on its side.

**Q2:** What is the anticipated course of action for the ego agent in the immediate future?

**A2:** The ego agent intends to continue exiting the intersection and will pass over the speed bumps. Surrounding agent #0 will yield to the ego agent due to the stop sign it is approaching. Therefore, the ego agent will proceed without the need to yield to surrounding agent #0.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 10 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 10 |
| `interactions[0].priority_agent` | 35 |
| `interactions[0].ego_action` | continue exiting the intersection and proceed without yielding |
| `interactions[0].surrounding_action` | yield to the ego agent |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.pass_over_speed_bumps` | true |
| `behaviors.surrounding_agents[0].agent_id` | 10 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.reason` | approaching a stop sign |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
