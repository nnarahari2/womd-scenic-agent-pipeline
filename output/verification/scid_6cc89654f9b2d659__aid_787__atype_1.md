# Verification report: scid_6cc89654f9b2d659__aid_787__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 6cc89654f9b2d659 |
| `ego_id` | 787 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 739 |
| `related_agent_ids[1]` | 787 |
| `related_agent_ids[2]` | 738 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What traffic control devices are installed at the intersection?

**A2:** There is a stop sign at the intersection.

**Q3:** Where is the stop sign located in relation to the ego agent?

**A3:** The ego agent is at the stop sign.

**Q4:** Is there any other traffic calming feature approaching for the ego agent?

**A4:** The ego agent is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.traffic_controls.stop_sign.present` | true |
| `environment.road_features.speed_bump.present` | true |

**Not specified (null), 12 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.road_features.crosswalk.present`, `environment.road_features.crosswalk.distance_m`, `environment.road_features.speed_bump.distance_m`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What maneuver is the ego agent currently executing?

**A1:** It is turning right.

**Q2:** What is the ego agent's current speed?

**A2:** Its current speed is 11 m/s.

**Q3:** What is the ego agent's acceleration status?

**A3:** It is accelerating.

**Q4:** Where is the ego agent in relation to the intersection?

**A4:** The ego agent is in the intersection.

**Q5:** Is the ego agent approaching any traffic control devices?

**A5:** The ego agent is at a stop sign and is approaching a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 787 |
| `ego.speed_mps` | 11 |
| `ego.motion` | accelerating |
| `ego.maneuver` | turning right |
| `ego.intersection_state` | inside |
| `ego.traffic_controls.stop_sign.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 15 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.front_m`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.position_relative_to_intersection.distance_m`, `ego.heading.relative_to_intersection`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.crosswalk.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 5 m/s.

**Q3:** Is surrounding agent #0 accelerating or decelerating?

**A3:** It is decelerating.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 22 meters in front of the ego agent and 8 meters on the right.

**Q5:** What is the position of surrounding agent #0 with respect to the intersection?

**A5:** It is on the right of the intersection and 19 meters away from the intersection center.

**Q6:** What direction is surrounding agent #0 heading in relation to the ego agent?

**A6:** It is heading left of the ego agent.

**Q7:** What type of agent is surrounding agent #2?

**A7:** Surrounding agent #2 is a vehicle.

**Q8:** What is the current speed of surrounding agent #2?

**A8:** Its current speed is 18 m/s.

**Q9:** Is surrounding agent #2 accelerating or decelerating?

**A9:** It is moving at a constant speed.

**Q10:** Where is surrounding agent #2 in relation to the ego agent?

**A10:** It is 21 meters on the right and 20 meters in front of the ego agent.

**Q11:** What is the position of surrounding agent #2 with respect to the intersection?

**A11:** It is on the right of the intersection and 31 meters away from the intersection center.

**Q12:** What direction is surrounding agent #2 heading in relation to the ego agent?

**A12:** It is heading right of the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 739 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 5 |
| `surrounding_agents[0].motion` | decelerating |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.front_m` | 22 |
| `surrounding_agents[0].position_relative_to_ego.right_m` | 8 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 19 |
| `surrounding_agents[0].heading.relative_to_ego` | left |
| `surrounding_agents[1].agent_number` | 2 |
| `surrounding_agents[1].id` | 738 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 18 |
| `surrounding_agents[1].motion` | constant_speed |
| `surrounding_agents[1].intersection_state` | exiting |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 20 |
| `surrounding_agents[1].position_relative_to_ego.right_m` | 21 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 31 |
| `surrounding_agents[1].heading.relative_to_ego` | right |

**Not specified (null), 44 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.description`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].lane.relationship_to_ego_lane`, `surrounding_agents[0].position_relative_to_ego.behind_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].position_relative_to_intersection.side`, `surrounding_agents[0].heading.relative_to_intersection`, `surrounding_agents[0].traffic_controls.traffic_light.present`, `surrounding_agents[0].traffic_controls.traffic_light.state`, `surrounding_agents[0].traffic_controls.traffic_light.distance_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.crosswalk.present`, `surrounding_agents[0].road_features.crosswalk.distance_m`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.left_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].position_relative_to_intersection.side`, `surrounding_agents[1].heading.relative_to_intersection`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`, `surrounding_agents[1].road_features.crosswalk.present`, `surrounding_agents[1].road_features.crosswalk.distance_m`, `surrounding_agents[1].road_features.speed_bump.present`, `surrounding_agents[1].road_features.speed_bump.distance_m`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are likely to occur between the ego agent and surrounding agent #0?

**A1:** Surrounding agent #0 will yield to the ego agent because they are both at the intersection and the ego agent is already in the process of exiting the intersection while surrounding agent #0 is still approaching.

**Q2:** How will the ego agent and surrounding agent #2 interact as they both depart from the intersection?

**A2:** Surrounding agent #2 will not have any interaction with the ego agent as they are departing from the intersection in different directions and there is a significant distance between them.

**Q3:** What is the anticipated intention of the ego agent in the near future?

**A3:** The ego agent intends to complete its right turn and exit the intersection. It is currently accelerating and has already navigated the stop sign, so it will continue its maneuver without the need to yield to surrounding agent #0 or #2.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 739 |
| `interactions[0].type` | yielding |
| `interactions[0].yielding_agent` | 739 |
| `interactions[0].priority_agent` | 787 |
| `interactions[0].ego_action` | continue right turn and exit the intersection |
| `interactions[0].surrounding_action` | yield to the ego vehicle while approaching the intersection |
| `interactions[1].surrounding_agent_id` | 738 |
| `interactions[1].type` | no_interaction |
| `interactions[1].ego_action` | depart the intersection in a different direction |
| `interactions[1].surrounding_action` | depart the intersection in a different direction |
| `behaviors.ego.name` | complete_right_turn |
| `behaviors.ego.parameters.intended_action` | exit the intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.maneuver` | turning right |
| `behaviors.ego.parameters.intersection_state` | inside |
| `behaviors.ego.parameters.stop_sign` | already navigated |
| `behaviors.surrounding_agents[0].agent_id` | 739 |
| `behaviors.surrounding_agents[0].name` | yield |
| `behaviors.surrounding_agents[0].parameters.yielding_to` | 787 |
| `behaviors.surrounding_agents[0].parameters.intersection_state` | approaching |
| `behaviors.surrounding_agents[0].parameters.motion` | decelerating |
| `behaviors.surrounding_agents[1].agent_id` | 738 |
| `behaviors.surrounding_agents[1].name` | no_interaction |
| `behaviors.surrounding_agents[1].parameters.reason` | departing in a different direction from the ego vehicle |
| `behaviors.surrounding_agents[1].parameters.intersection_state` | exiting |
| `behaviors.surrounding_agents[1].parameters.distance` | significant |

**Not specified (null), 8 fields:** `interactions[0].leader_agent`, `interactions[0].follower_agent`, `interactions[0].collision_risk`, `interactions[1].yielding_agent`, `interactions[1].priority_agent`, `interactions[1].leader_agent`, `interactions[1].follower_agent`, `interactions[1].collision_risk`
