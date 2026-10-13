
# Agent 2 — Ego Vehicle Extraction

## Ego Vehicle Identification

1. What information about the ego vehicle is described across the `ego_q` and `ego_a` question-answer pairs?
2. Which answers specifically describe the ego vehicle rather than surrounding agents?
3. What is the ego vehicle's identifier?
4. Is the ego vehicle's identifier explicitly provided in the Q&A or existing scenario metadata?
5. Does `scenario.ego_id` identify the same vehicle?
6. Is there sufficient evidence to populate `ego.id`?
7. Should `ego.id` remain `null` because the identifier is unavailable?

## Current Speed

1. What is the ego vehicle's current speed?
2. Does the answer explicitly provide a numerical speed?
3. Is the speed measured in meters per second?
4. If another unit is provided, can it be converted reliably to meters per second?
5. Does the numerical speed describe the ego vehicle or a surrounding agent?
6. Is the value describing current speed, a speed limit, or a future target speed?
7. Does the answer describe the vehicle as moving quickly or slowly without providing a numerical value?
8. Can the current speed be represented numerically in `ego.speed_mps`?
9. Would assigning a numerical speed require an unsupported estimate?
10. Should `ego.speed_mps` remain `null`?

## Current Motion

1. What is the ego vehicle's current motion status?
2. Is the ego vehicle stationary?
3. Is the ego vehicle accelerating?
4. Is the ego vehicle decelerating?
5. Is the ego vehicle maintaining a constant speed?
6. Does the answer explicitly describe a change in the vehicle's speed?
7. Does the answer describe the ego vehicle as stopped or moving?
8. Is the motion status describing the current moment or a future action?
9. Would determining acceleration or deceleration require inferring it from speed alone?
10. Can the motion be represented as `stationary`, `accelerating`, `decelerating`, or `constant_speed`?
11. Should `ego.motion` remain `null`?

## Maneuver

1. What maneuver is the ego vehicle currently performing?
2. Is the ego vehicle traveling straight?
3. Is the ego vehicle turning left?
4. Is the ego vehicle turning right?
5. Is the ego vehicle making a U-turn?
6. Is the ego vehicle changing lanes?
7. Does the answer explicitly describe the maneuver?
8. Is the maneuver occurring now or planned for the future?
9. Does the answer only state that the ego vehicle is approaching an intersection?
10. Would identifying a straight maneuver require assuming that the vehicle will continue through the intersection?
11. Can the maneuver be represented using an existing YAML field without inventing additional details?
12. Should `ego.maneuver` remain `null`?

## Lane Description

1. Which lane is the ego vehicle currently occupying?
2. How is the ego vehicle's lane described?
3. Is the lane described relative to the left side of the road?
4. Is the lane described relative to the right side of the road?
5. Does the answer explicitly identify the lane using an ordinal position?
6. Is the lane description referring to the ego vehicle or another agent?
7. Does the answer describe the ego vehicle's actual lane or a lane it may enter in the future?
8. Can the lane description be preserved accurately in `ego.lane.description`?
9. Would the proposed description include details not supported by the Q&A?
10. Should `ego.lane.description` remain `null`?

## Lane Index From the Left

1. Does the answer identify the ego vehicle's lane position from the left?
2. Is the vehicle described as being in the first, second, third, or another lane from the left?
3. Can the ordinal position be converted into an integer?
4. Does the lane position describe the ego vehicle's direction of travel?
5. Is the total lane count explicitly available if conversion from a right-side index is necessary?
6. Would calculating the left-side index require assuming an unknown number of lanes?
7. Can `ego.lane.index_from_left` be populated reliably?
8. Should the index remain `null`?

## Lane Index From the Right

1. Does the answer identify the ego vehicle's lane position from the right?
2. Is the vehicle described as being in the first, second, third, or another lane from the right?
3. Can the ordinal position be converted into an integer?
4. Does the lane position describe the ego vehicle's actual lane?
5. Is the total lane count explicitly available if conversion from a left-side index is necessary?
6. Would calculating the right-side index require assuming an unknown number of lanes?
7. Can `ego.lane.index_from_right` be populated reliably?
8. Should the index remain `null`?

## Intersection State

1. Where is the ego vehicle relative to the intersection?
2. Is the ego vehicle approaching the intersection?
3. Is the ego vehicle entering the intersection?
4. Is the ego vehicle currently inside the intersection?
5. Is the ego vehicle exiting the intersection?
6. Has the ego vehicle already passed the intersection?
7. Does the answer explicitly establish the ego vehicle's current intersection state?
8. Does the answer describe the vehicle's heading without establishing its actual intersection state?
9. Would selecting an intersection state require assuming the vehicle's position?
10. Can `ego.intersection_state` be populated using the available evidence?
11. Should `ego.intersection_state` remain `null`?

## Position Relative to the Intersection

1. Does the Q&A describe the ego vehicle's position relative to the intersection?
2. Is the ego vehicle in front of the intersection reference point?
3. Is the ego vehicle behind the intersection reference point?
4. Is the ego vehicle to the left of the intersection reference point?
5. Is the ego vehicle to the right of the intersection reference point?
6. Does the answer provide an exact distance in any of these directions?
7. Is the distance measured relative to the intersection center or another reference point?
8. Does the distance describe the ego vehicle's position or another agent's position?
9. Can the distance be represented numerically in meters?
10. Can a supported forward distance populate `ego.position_relative_to_intersection.front_m`?
11. Can a supported backward distance populate `ego.position_relative_to_intersection.behind_m`?
12. Can a supported leftward distance populate `ego.position_relative_to_intersection.left_m`?
13. Can a supported rightward distance populate `ego.position_relative_to_intersection.right_m`?
14. Does the answer provide a general distance to the intersection without specifying a direction?
15. Can that distance populate `ego.position_relative_to_intersection.distance_m`?
16. Would any of these values require estimating a missing position or distance?
17. Which position fields should remain `null`?

## Heading Relative to the Intersection

1. What is the ego vehicle's current direction of travel?
2. Is the ego vehicle heading toward the intersection?
3. Is the ego vehicle heading away from the intersection?
4. Is the ego vehicle traveling parallel to the intersection?
5. Does the answer explicitly describe the ego vehicle's heading?
6. Does the answer describe heading relative to the intersection or another vehicle?
7. Is the heading describing current orientation rather than a future maneuver?
8. Would assigning a heading require inventing a compass direction or numerical angle?
9. Can the description be represented accurately in `ego.heading.relative_to_intersection`?
10. Should the heading remain `null`?

## Traffic Light Presence

1. Is a traffic light explicitly described as affecting the ego vehicle?
2. Is the traffic light controlling the ego vehicle's direction of travel?
3. Does the answer confirm that a relevant traffic light exists?
4. Does the answer explicitly confirm that no traffic light controls the ego vehicle?
5. Does the answer describe a traffic light that affects only a surrounding agent?
6. Does the answer merely omit information about traffic lights?
7. Is there sufficient evidence to assign `true`, `false`, or `null` to `ego.traffic_controls.traffic_light.present`?

## Traffic Light State

1. What is the state of the traffic light affecting the ego vehicle?
2. Is the light red?
3. Is the light yellow?
4. Is the light green?
5. Does the answer explicitly identify the traffic light's current state?
6. Does the light state apply to the ego vehicle or another agent?
7. Is the state being inferred from the ego vehicle's movement?
8. Does the answer describe what the traffic light permits without describing what the vehicle actually does?
9. Can the state be represented as lowercase `red`, `yellow`, or `green`?
10. Should `ego.traffic_controls.traffic_light.state` remain `null`?

## Stop Sign Presence

1. Is a stop sign explicitly described as controlling the ego vehicle?
2. Is there a stop sign on the ego vehicle's approach to the intersection?
3. Does the answer confirm that a stop sign affects the ego vehicle?
4. Does the answer explicitly confirm that no stop sign affects the ego vehicle?
5. Does the answer describe stop signs elsewhere in the intersection?
6. Could a stop sign be present in the environment without applying to the ego vehicle?
7. Does the answer merely omit information about ego-specific stop signs?
8. Is there sufficient evidence to populate `ego.traffic_controls.stop_sign.present`?
9. Should the value be `true`, `false`, or `null`?

## Crosswalk Presence

1. Is a crosswalk explicitly described in the ego vehicle's path?
2. Is the ego vehicle approaching a crosswalk?
3. Is the ego vehicle currently at a crosswalk?
4. Does the answer confirm that a relevant crosswalk exists?
5. Does the answer explicitly confirm that no relevant crosswalk exists?
6. Does the answer describe a crosswalk associated with another agent's approach?
7. Is there sufficient evidence to populate `ego.traffic_controls.crosswalk.present`?
8. Should the value be `true`, `false`, or `null`?

## Crosswalk Distance

1. Does the answer provide a numerical distance from the ego vehicle to a crosswalk?
2. Is the crosswalk described as being ahead of the ego vehicle?
3. Is the distance measured from the ego vehicle rather than a surrounding agent?
4. Does the answer provide the distance in meters?
5. Can another explicitly provided unit be converted reliably into meters?
6. Does the answer merely state that the ego vehicle is approaching the crosswalk?
7. Would assigning a numerical distance require an unsupported estimate?
8. Can `ego.traffic_controls.crosswalk.distance_m` be populated?
9. Should the distance remain `null`?

## Speed Bump Presence

1. Is a speed bump explicitly described in the ego vehicle's path?
2. Is the ego vehicle approaching a speed bump?
3. Does the answer confirm that a relevant speed bump exists?
4. Does the answer explicitly confirm that no relevant speed bump exists?
5. Does the answer describe a speed bump affecting another agent?
6. Is the presence of a speed bump being inferred from changes in vehicle speed?
7. Is there sufficient evidence to populate `ego.traffic_controls.speed_bump.present`?
8. Should the value be `true`, `false`, or `null`?

## Speed Bump Distance

1. Does the answer provide a numerical distance from the ego vehicle to a speed bump?
2. Is the speed bump ahead of the ego vehicle?
3. Is the distance explicitly measured relative to the ego vehicle?
4. Is the distance measured in meters?
5. Can another explicitly provided unit be converted reliably into meters?
6. Does the answer describe a nearby speed bump without providing an exact distance?
7. Would assigning a numerical distance require estimating missing information?
8. Can `ego.traffic_controls.speed_bump.distance_m` be populated?
9. Should the distance remain `null`?

## Future Action

1. Does any ego question-answer pair explicitly describe what the ego vehicle will do next?
2. What future action is specifically described?
3. Is the ego vehicle expected to stop?
4. Is the ego vehicle expected to accelerate or decelerate?
5. Is the ego vehicle expected to turn left or right?
6. Is the ego vehicle expected to proceed through the intersection?
7. Does the answer describe an actual predicted or stated future action?
8. Does the answer instead describe what the ego vehicle is allowed to do?
9. Does the answer describe what the ego vehicle is required to do by a traffic rule?
10. Does the answer merely recommend an action?
11. Does a green traffic light allowing the ego vehicle to proceed actually establish that it will proceed?
12. Does a red traffic light requiring the ego vehicle to stop actually establish that it will stop?
13. Does the answer describe the ego vehicle's current motion rather than its future action?
14. Does the answer describe heading toward an intersection without identifying the vehicle's next action?
15. Would populating `ego.future_action` require predicting behavior from traffic controls, road layout, or current motion?
16. Is there sufficient explicit evidence to populate `ego.future_action`?
17. Should `ego.future_action` remain `null`?

## Distinguishing Current and Future Information

1. Does the answer describe the ego vehicle's current state?
2. Does the answer describe an action already occurring?
3. Does the answer describe a future action that is expected to occur?
4. Does the answer describe an action that is merely possible?
5. Does the answer describe an action permitted by a traffic control?
6. Does the answer describe an action required by a traffic rule?
7. Would assigning the information to `future_action` confuse permission with prediction?
8. Would assigning the information to `maneuver` confuse a planned action with a current maneuver?
9. Can each fact be assigned to the correct YAML field based on its temporal meaning?

## Missing and Ambiguous Information

1. Is each extracted value explicitly supported by an ego question-answer pair or the relevant scenario metadata?
2. Does the answer confirm the presence of a traffic control or road feature?
3. Does the answer explicitly confirm its absence?
4. Does the answer merely omit information about the feature?
5. Would assigning `false` incorrectly treat missing information as confirmed absence?
6. Would assigning a numerical speed or distance require an unsupported estimate?
7. Would identifying a maneuver require predicting the ego vehicle's future path?
8. Would identifying a future action require interpreting permission or obligation as an actual action?
9. Is the answer ambiguous about which vehicle is being described?
10. Should any uncertain field remain `null`?

## Value Consistency

1. Is `ego.speed_mps` represented as a numerical value in meters per second?
2. Is `ego.motion` represented consistently with the described motion?
3. Is `ego.maneuver` consistent with the explicitly described maneuver?
4. Are lane indices represented as integers?
5. Are lane descriptions consistent with their numerical indices?
6. Are intersection positions represented as numerical distances in meters?
7. Are heading descriptions consistent with the Q&A?
8. Are traffic light states represented consistently in lowercase?
9. Are presence fields represented using YAML `true`, `false`, or `null`?
10. Are unknown values represented as YAML `null` rather than text such as `"unknown"` or `"N/A"`?
11. Are equivalent facts represented consistently across scenarios?

## YAML Preservation

1. Does the existing YAML contain the complete `ego` section?
2. Have all existing ego fields been preserved?
3. Have any unnecessary fields been introduced?
4. Have any existing fields been renamed or removed?
5. Have the `scenario`, `environment`, `surrounding_agents`, `interactions`, `behaviors`, and `source` sections remained unchanged?
6. Does the completed document preserve the existing YAML hierarchy?
7. Is the output a complete YAML document rather than only the ego section?
8. Can the completed YAML be parsed without errors?

## Final Evidence Check

1. Have all ego question-answer pairs been examined?
2. Is the ego vehicle correctly identified?
3. Is the current speed supported by an explicit numerical value?
4. Is the current motion supported by the Q&A?
5. Is the maneuver explicitly described rather than inferred?
6. Are lane descriptions and lane indices consistent?
7. Is the intersection state supported by the evidence?
8. Are all distances associated with the correct reference points?
9. Is the heading distinguished from the future maneuver?
10. Are ego-specific traffic controls distinguished from general environmental features?
11. Have missing values been distinguished from explicit absence?
12. Have current actions been distinguished from future actions?
13. Have permitted or required actions been distinguished from actual future actions?
14. Is every non-null value supported by the available information?
15. Should any uncertain values be changed to `null`?
16. Have all unrelated YAML sections been preserved?
17. Is the completed YAML structurally consistent with the existing template?
