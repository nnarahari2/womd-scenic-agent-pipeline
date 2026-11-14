# Verification report: scid_4d25197ac7f908d8__aid_1357__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 4d25197ac7f908d8 |
| `ego_id` | 1357 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1087 |
| `related_agent_ids[1]` | 1090 |
| `related_agent_ids[2]` | 1357 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** Is there a crosswalk in the vicinity of the ego agent?

**A2:** Yes, the ego agent is approaching a crosswalk 4 meters ahead.

**Q3:** What is the status of the traffic light for the ego agent at this moment?

**A3:** The traffic light for the ego agent is a red arrow.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.traffic_light.present` | true |
| `environment.traffic_controls.traffic_light.state` | red arrow |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 4 |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 10 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What is the ego agent's current direction of travel?

**A4:** The ego agent is turning left.

**Q5:** How does the traffic light currently affect the ego agent?

**A5:** The traffic light is a red arrow, which means the ego agent should not proceed with the left turn.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 1357 |
| `ego.speed_mps` | 10 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.traffic_light.present` | true |
| `ego.traffic_controls.traffic_light.state` | red arrow |
| `ego.future_action` | should not proceed with the left turn |

**Not specified (null), 14 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** How fast is surrounding agent #0 currently moving?

**A2:** Surrounding agent #0's current speed is 9 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is accelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 8 meters in front of the ego agent and 7 meters on the right.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** Surrounding agent #0 is in the intersection.

**Q6:** What is the direction of travel for surrounding agent #0 relative to the ego agent?

**A6:** Surrounding agent #0 is heading in the same direction as the ego agent.

**Q7:** Is surrounding agent #0 approaching any traffic control devices or road features?

**A7:** Surrounding agent #0 is approaching a crosswalk 3 meters ahead.

**Q8:** What type of agent is surrounding agent #1?

**A8:** Surrounding agent #1 is a vehicle.

**Q9:** What is the current speed of surrounding agent #1?

**A9:** Surrounding agent #1 is not moving.

**Q10:** What is the motion status of surrounding agent #1?

**A10:** Surrounding agent #1 is stationary.

**Q11:** Can you describe the position of surrounding agent #1 in relation to the ego agent?

**A11:** Surrounding agent #1 is 22 meters in front of the ego agent and on the same lane.

**Q12:** Where is surrounding agent #1 with respect to the intersection?

**A12:** Surrounding agent #1 is departing from the intersection and is at the opposite side of the intersection.

**Q13:** What is the facing direction of surrounding agent #1 with respect to the ego agent?

**A13:** Surrounding agent #1 is heading the opposite direction as the ego agent.

**Q14:** Is surrounding agent #1 near any traffic control devices or road features?

**A14:** Surrounding agent #1 is approaching a crosswalk 0 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1087 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 9 |
| `surrounding_agents[0].motion` | accelerating |
| `surrounding_agents[0].intersection_state` | inside |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 8 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 7 |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 3 |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 1090 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 0 |
| `surrounding_agents[1].motion` | stationary |
| `surrounding_agents[1].lane.description` | same lane as the ego |
| `surrounding_agents[1].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 22 |
| `surrounding_agents[1].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[1].heading.relative_to_ego` | opposite_direction |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 0 |

**Not specified (null), 40 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.distance_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.distance_m`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions will occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will have no interaction with the ego agent as they are both in the intersection but will be departing from it without any conflict.

**Q2:** How will the ego agent and surrounding agent #1 interact in the current traffic situation?

**A2:** Surrounding agent #1 will yield to the ego agent because the ego agent is already in the intersection and has the right of way while surrounding agent #1 is not moving and is at the opposite side of the intersection.

**Q3:** What is the anticipated course of action for the ego agent in the near future?

**A3:** The ego agent intends to complete its left turn and exit the intersection. It will do so after the red arrow traffic light turns green, allowing it to proceed. Surrounding agent #0 will not interact with the ego agent, and surrounding agent #1 will yield as it is stationary and the ego agent has the right of way.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1087 |
| `interactions[0].type` | no interaction |
| `interactions[0].ego_action` | depart the intersection |
| `interactions[0].surrounding_action` | depart the intersection without conflict |
| `interactions[1].surrounding_agent_id` | 1090 |
| `interactions[1].type` | yielding |
| `interactions[1].yielding_agent` | 1090 |
| `interactions[1].priority_agent` | 1357 |
| `interactions[1].ego_action` | complete the left turn and exit the intersection after the red arrow turns green |
| `interactions[1].surrounding_action` | yield to the ego while stationary |
| `behaviors.ego.name` | wait for the red arrow to turn green, then complete the left turn and exit the intersection |
| `behaviors.ego.parameters.condition` | red arrow turns green |
| `behaviors.surrounding_agents[0].agent_id` | 1087 |
| `behaviors.surrounding_agents[0].name` | depart the intersection without interacting with the ego |
| `behaviors.surrounding_agents[0].parameters` | {} |
| `behaviors.surrounding_agents[1].agent_id` | 1090 |
| `behaviors.surrounding_agents[1].name` | yield to the ego |
| `behaviors.surrounding_agents[1].parameters.motion` | stationary |

**Not specified (null), 8 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`, `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
