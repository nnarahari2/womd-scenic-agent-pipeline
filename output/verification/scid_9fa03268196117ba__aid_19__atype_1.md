# Verification report: scid_9fa03268196117ba__aid_19__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 9fa03268196117ba |
| `ego_id` | 19 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 1 |
| `related_agent_ids[1]` | 19 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** How many stop signs are there at the intersection?

**A2:** There is 1 stop sign at the intersection.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |

**Not specified (null), 13 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.present`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** The ego agent's current speed is 10 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** The ego agent is accelerating.

**Q3:** Where is the ego agent currently positioned in relation to the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** What maneuver is the ego agent currently performing?

**A4:** The ego agent is turning left.

**Q5:** Is the ego agent at a stop sign?

**A5:** Yes, the ego agent is at a stop sign.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 19 |
| `ego.speed_mps` | 10 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning left |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |

**Not specified (null), 16 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.present`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** The current speed of surrounding agent #0 is 5 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** Surrounding agent #0 is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** Surrounding agent #0 is 31 meters in front of the ego agent.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** Surrounding agent #0 is heading towards the intersection and is at the opposite side of the intersection.

**Q6:** Which lane is surrounding agent #0 on?

**A6:** Surrounding agent #0 is on the same lane as the ego agent.

**Q7:** What is the facing direction of surrounding agent #0 in relation to the ego agent?

**A7:** Surrounding agent #0 is heading the opposite direction as the ego agent.

**Q8:** How far is surrounding agent #0 from the intersection center?

**A8:** Surrounding agent #0 is 22 meters away from the intersection center.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 1 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 5 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].lane.description` | same lane as the ego agent |
| `surrounding_agents[0].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 31 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 22 |
| `surrounding_agents[0].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | opposite_direction |

**Not specified (null), 19 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they approach the intersection?

**A1:** Surrounding agent #0 will yield to the ego agent because the ego agent is already in the intersection and turning left, while surrounding agent #0 is decelerating and still approaching the intersection.

**Q2:** What is the ego agent planning to do shortly?

**A2:** The ego agent intends to complete its left turn within the intersection. It is currently accelerating and has the right of way as it is already in the intersection, so it will continue its maneuver without needing to yield to surrounding agent #0, who is on approach and decelerating.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 1 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 1 |
| `interactions[0].priority_agent` | 19 |
| `interactions[0].ego_action` | complete its left turn and continue without yielding |
| `interactions[0].surrounding_action` | yield to the ego agent while decelerating on approach |
| `behaviors.ego.name` | complete left turn |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.maneuver` | turning left |
| `behaviors.ego.parameters.intersection_state` | inside |
| `behaviors.ego.parameters.priority` | has the right of way |
| `behaviors.surrounding_agents[0].agent_id` | 1 |
| `behaviors.surrounding_agents[0].name` | yield to the ego agent |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[0].parameters.yields_to` | 19 |

**Not specified (null), 3 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`
