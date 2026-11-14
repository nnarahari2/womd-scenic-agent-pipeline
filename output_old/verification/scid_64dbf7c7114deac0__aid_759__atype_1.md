# Verification report: scid_64dbf7c7114deac0__aid_759__atype_1

## Scenario (copied directly from the JSON)

| Field | Value |
|---|---|
| `sid` | 64dbf7c7114deac0 |
| `ego_id` | 759 |
| `current_time` | 1.0 |
| `future_time` | 3.0 |
| `related_agent_ids[0]` | 212 |
| `related_agent_ids[1]` | 215 |
| `related_agent_ids[2]` | 759 |
| `related_qa_ids[0]` | 0 |
| `related_qa_ids[1]` | 1 |
| `related_qa_ids[2]` | 2 |

## Agent 1 - Environment

### Source Q&A

**Q1:** Can you describe the type of intersection present in the current driving scenario?

**A1:** The intersection is a 4 way intersection.

**Q2:** What is the location of the crosswalk in relation to the ego agent?

**A2:** The ego agent is approaching a crosswalk 4 meters ahead.

**Q3:** Is there a speed bump in the vicinity of the ego agent?

**A3:** The ego agent is approaching a speed bump 4 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `environment.intersection_type` | 4 way intersection |
| `environment.road_features.crosswalk.present` | true |
| `environment.road_features.crosswalk.distance_m` | 4 |
| `environment.road_features.speed_bump.present` | true |
| `environment.road_features.speed_bump.distance_m` | 4 |

**Not specified (null), 10 fields:** `environment.lane_count`, `environment.road_lane_description`, `environment.traffic_controls.traffic_light.present`, `environment.traffic_controls.traffic_light.state`, `environment.traffic_controls.traffic_light.distance_m`, `environment.traffic_controls.stop_sign.present`, `environment.intersection_center.front_m`, `environment.intersection_center.behind_m`, `environment.intersection_center.left_m`, `environment.intersection_center.right_m`

## Agent 2 - Ego

### Source Q&A

**Q1:** What is the ego agent's current speed?

**A1:** Its current speed is 8 m/s.

**Q2:** What is the ego agent's current motion status?

**A2:** It is accelerating.

**Q3:** Where is the ego agent currently positioned in the intersection?

**A3:** The ego agent is in the intersection.

**Q4:** Which direction is the ego agent facing and what is its intended path?

**A4:** It is going straight and is exiting the intersection.

**Q5:** How far is the ego agent from the center of the intersection?

**A5:** The intersection center is 3.0 meters in front of the ego agent.

**Q6:** Is the ego agent approaching any traffic control devices?

**A6:** The ego agent is approaching a crosswalk and a speed bump.

### Extracted values

| Field | Value |
|---|---|
| `ego.id` | 759 |
| `ego.speed_mps` | 8 |
| `ego.motion` | accelerating |
| `ego.maneuver` | going straight and exiting the intersection |
| `ego.intersection_state` | inside |
| `ego.position_relative_to_intersection.front_m` | 3.0 |
| `ego.position_relative_to_intersection.distance_m` | 3.0 |
| `ego.heading.relative_to_intersection` | straight |
| `ego.traffic_controls.crosswalk.present` | true |
| `ego.traffic_controls.speed_bump.present` | true |

**Not specified (null), 12 fields:** `ego.lane.description`, `ego.lane.index_from_left`, `ego.lane.index_from_right`, `ego.position_relative_to_intersection.behind_m`, `ego.position_relative_to_intersection.left_m`, `ego.position_relative_to_intersection.right_m`, `ego.traffic_controls.traffic_light.present`, `ego.traffic_controls.traffic_light.state`, `ego.traffic_controls.stop_sign.present`, `ego.traffic_controls.crosswalk.distance_m`, `ego.traffic_controls.speed_bump.distance_m`, `ego.future_action`

## Agent 3 - Surrounding agents

### Source Q&A

**Q1:** What type of agent is surrounding agent #0?

**A1:** Surrounding agent #0 is a vehicle.

**Q2:** What is the current speed of surrounding agent #0?

**A2:** Its current speed is 1 m/s.

**Q3:** What is the motion status of surrounding agent #0?

**A3:** It is moving at a constant speed.

**Q4:** Where is surrounding agent #0 in relation to the ego agent?

**A4:** It is 13 meters behind the ego agent and on the same lane.

**Q5:** What is the position of surrounding agent #0 in relation to the intersection?

**A5:** It is heading towards the intersection and is on the same side as the ego agent.

**Q6:** What is the distance of surrounding agent #0 from the intersection center?

**A6:** It is 16 meters away from the intersection center.

**Q7:** What traffic control devices is surrounding agent #0 approaching?

**A7:** Traffic Light for it is green 1.3 meters ahead and it is approaching a crosswalk 2 meters ahead.

**Q8:** What type of agent is surrounding agent #1?

**A8:** Surrounding agent #1 is a vehicle.

**Q9:** What is the current speed of surrounding agent #1?

**A9:** Its current speed is 10 m/s.

**Q10:** What is the motion status of surrounding agent #1?

**A10:** It is decelerating.

**Q11:** Where is surrounding agent #1 in relation to the ego agent?

**A11:** It is 24 meters in front of the ego agent and 5 meters on the left.

**Q12:** What is the position of surrounding agent #1 in relation to the intersection?

**A12:** It is heading towards the intersection and is at the opposite side of the intersection.

**Q13:** What is the distance of surrounding agent #1 from the intersection center?

**A13:** It is 22 meters away from the intersection center.

**Q14:** What traffic control devices is surrounding agent #1 approaching?

**A14:** It is approaching a speed bump 4 meters ahead and a crosswalk 3 meters ahead.

### Extracted values

| Field | Value |
|---|---|
| `surrounding_agents[0].agent_number` | 0 |
| `surrounding_agents[0].id` | 212 |
| `surrounding_agents[0].type` | vehicle |
| `surrounding_agents[0].speed_mps` | 1 |
| `surrounding_agents[0].motion` | constant_speed |
| `surrounding_agents[0].lane.description` | same lane as ego |
| `surrounding_agents[0].lane.relationship_to_ego_lane` | same |
| `surrounding_agents[0].intersection_state` | approaching |
| `surrounding_agents[0].position_relative_to_ego.behind_m` | 13 |
| `surrounding_agents[0].position_relative_to_intersection.distance_m` | 16 |
| `surrounding_agents[0].position_relative_to_intersection.side` | same_side_as_ego |
| `surrounding_agents[0].heading.relative_to_intersection` | toward |
| `surrounding_agents[0].heading.relative_to_ego` | same_direction |
| `surrounding_agents[0].traffic_controls.traffic_light.present` | true |
| `surrounding_agents[0].traffic_controls.traffic_light.state` | green |
| `surrounding_agents[0].traffic_controls.traffic_light.distance_m` | 1.3 |
| `surrounding_agents[0].road_features.crosswalk.present` | true |
| `surrounding_agents[0].road_features.crosswalk.distance_m` | 2 |
| `surrounding_agents[1].agent_number` | 1 |
| `surrounding_agents[1].id` | 215 |
| `surrounding_agents[1].type` | vehicle |
| `surrounding_agents[1].speed_mps` | 10 |
| `surrounding_agents[1].motion` | decelerating |
| `surrounding_agents[1].intersection_state` | approaching |
| `surrounding_agents[1].position_relative_to_ego.front_m` | 24 |
| `surrounding_agents[1].position_relative_to_ego.left_m` | 5 |
| `surrounding_agents[1].position_relative_to_intersection.distance_m` | 22 |
| `surrounding_agents[1].position_relative_to_intersection.side` | opposite_side |
| `surrounding_agents[1].heading.relative_to_intersection` | toward |
| `surrounding_agents[1].heading.relative_to_ego` | opposite_direction |
| `surrounding_agents[1].road_features.crosswalk.present` | true |
| `surrounding_agents[1].road_features.crosswalk.distance_m` | 3 |
| `surrounding_agents[1].road_features.speed_bump.present` | true |
| `surrounding_agents[1].road_features.speed_bump.distance_m` | 4 |

**Not specified (null), 30 fields:** `surrounding_agents[0].maneuver`, `surrounding_agents[0].lane.index_from_left`, `surrounding_agents[0].lane.index_from_right`, `surrounding_agents[0].position_relative_to_ego.front_m`, `surrounding_agents[0].position_relative_to_ego.left_m`, `surrounding_agents[0].position_relative_to_ego.right_m`, `surrounding_agents[0].position_relative_to_ego.distance_m`, `surrounding_agents[0].position_relative_to_intersection.front_m`, `surrounding_agents[0].position_relative_to_intersection.behind_m`, `surrounding_agents[0].position_relative_to_intersection.left_m`, `surrounding_agents[0].position_relative_to_intersection.right_m`, `surrounding_agents[0].traffic_controls.stop_sign.present`, `surrounding_agents[0].road_features.speed_bump.present`, `surrounding_agents[0].road_features.speed_bump.distance_m`, `surrounding_agents[1].maneuver`, `surrounding_agents[1].lane.description`, `surrounding_agents[1].lane.index_from_left`, `surrounding_agents[1].lane.index_from_right`, `surrounding_agents[1].lane.relationship_to_ego_lane`, `surrounding_agents[1].position_relative_to_ego.behind_m`, `surrounding_agents[1].position_relative_to_ego.right_m`, `surrounding_agents[1].position_relative_to_ego.distance_m`, `surrounding_agents[1].position_relative_to_intersection.front_m`, `surrounding_agents[1].position_relative_to_intersection.behind_m`, `surrounding_agents[1].position_relative_to_intersection.left_m`, `surrounding_agents[1].position_relative_to_intersection.right_m`, `surrounding_agents[1].traffic_controls.traffic_light.present`, `surrounding_agents[1].traffic_controls.traffic_light.state`, `surrounding_agents[1].traffic_controls.traffic_light.distance_m`, `surrounding_agents[1].traffic_controls.stop_sign.present`

## Agent 4 - Interactions and behaviors

### Source Q&A

**Q1:** What interactions are anticipated between the ego agent and surrounding agent #0 as they navigate the intersection?

**A1:** Surrounding agent #0 will follow the ego agent as they are both heading towards the intersection in the same lane and direction, with the ego agent in front.

**Q2:** Considering their respective positions and directions, what interaction will occur between the ego agent and surrounding agent #1?

**A2:** Surrounding agent #1 will have no interaction with the ego agent as it is heading in the opposite direction and is departing from the intersection while the ego agent is also exiting the intersection.

**Q3:** What is the ego agent's intended action in the near future within this traffic scenario?

**A3:** The ego agent intends to continue exiting the intersection while accelerating. It will soon pass a crosswalk and a speed bump, but these do not require any yielding or stopping, so the ego agent will proceed without interaction regarding these traffic controls. The ego agent will maintain its path and speed as surrounding agent #0 is following behind without any conflict, and surrounding agent #1 is not on a collision course and thus requires no response from the ego agent.

### Extracted values

| Field | Value |
|---|---|
| `interactions[0].surrounding_agent_id` | 212 |
| `interactions[0].type` | following |
| `interactions[0].leader_agent` | ego |
| `interactions[0].follower_agent` | 212 |
| `interactions[0].ego_action` | continue exiting the intersection while accelerating |
| `interactions[0].surrounding_action` | follow the ego vehicle |
| `interactions[0].collision_risk` | false |
| `behaviors.ego.name` | continue exiting the intersection |
| `behaviors.ego.parameters.motion` | accelerating |
| `behaviors.ego.parameters.maneuver` | going straight |
| `behaviors.ego.parameters.interaction_with_agent_212` | maintain path; agent 212 follows behind without conflict |
| `behaviors.ego.parameters.interaction_with_agent_215` | no response; no interaction anticipated |
| `behaviors.surrounding_agents[0].agent_id` | 212 |
| `behaviors.surrounding_agents[0].name` | follow the ego vehicle |
| `behaviors.surrounding_agents[0].parameters.relative_position` | behind ego |
| `behaviors.surrounding_agents[0].parameters.lane_relationship` | same lane |
| `behaviors.surrounding_agents[0].parameters.heading` | same direction as ego |
| `behaviors.surrounding_agents[1].agent_id` | 215 |
| `behaviors.surrounding_agents[1].name` | no interaction with ego |
| `behaviors.surrounding_agents[1].parameters.qa_description` | opposite direction and departing from the intersection |
| `behaviors.surrounding_agents[1].parameters.metadata_conflict` | surrounding-agent information instead describes this vehicle as approaching the intersection |

**Not specified (null), 2 fields:** `interactions[0].yielding_agent`, `interactions[0].priority_agent`
