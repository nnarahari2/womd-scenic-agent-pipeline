
# Agent 1 — Environment Extraction

## Environment Identification

1. What environmental information is described across the `env_q` and `env_a` question-answer pairs?
2. Which answers describe the road environment rather than the ego vehicle's actions or surrounding agents' behaviors?
3. Which environmental details are explicitly supported by the answers?
4. Which environmental details are missing or ambiguous?
5. Does each extracted value belong in an existing field of the `environment` YAML section?

## Intersection Type

1. What type of intersection is described?
2. Does the answer explicitly identify a four-way intersection?
3. Does the answer explicitly identify a three-way intersection?
4. Does the answer describe a T-junction?
5. Does the answer describe a roundabout?
6. Can the intersection type be represented as `4-way`, `3-way`, `T-junction`, or `roundabout`?
7. Is the intersection type explicitly supported, or would determining it require assumptions?
8. Should `environment.intersection_type` remain `null`?

## Lane Count

1. How many lanes are described on the ego vehicle's side of the road?
2. How many lanes are available in the ego vehicle's direction of travel?
3. Does the answer explicitly provide a numerical lane count?
4. Does the lane count describe the ego vehicle's side or another agent's side?
5. Does the answer describe lanes in both directions without distinguishing the ego vehicle's side?
6. Can the number of lanes available to the ego vehicle be determined reliably?
7. Can the lane count be represented as an integer?
8. Would determining the lane count require assuming an unmentioned road layout?
9. Should `environment.lane_count` remain `null`?

## Road Lane Description

1. Does the answer describe the road's lane arrangement?
2. Does the answer provide information about the road structure beyond the number of lanes?
3. Are lane directions or lane configurations explicitly described?
4. Does the description refer to the overall road layout rather than a particular vehicle's lane position?
5. Would the proposed road description merely repeat the information already represented by `lane_count`?
6. Can the road layout be summarized accurately without adding unsupported details?
7. Is there meaningful information to populate `environment.road_lane_description`?
8. Should `road_lane_description` remain `null`?

## Traffic Light Presence

1. Is a traffic light explicitly mentioned in any environment question-answer pair?
2. Does the answer confirm that a traffic light is present?
3. Does the answer explicitly confirm that no traffic light is present?
4. Does the answer only omit information about traffic lights?
5. Is the traffic light relevant to the described intersection?
6. Is there enough evidence to set `environment.traffic_controls.traffic_light.present` to `true` or `false`?
7. Should the presence field remain `null` because the information is unavailable?

## Traffic Light State

1. Does the answer describe the current state of a traffic light?
2. Is the traffic light red?
3. Is the traffic light yellow?
4. Is the traffic light green?
5. Does the described light state apply to the ego vehicle or another agent?
6. Is the state explicitly provided rather than inferred from vehicle movement?
7. Can the state be represented using the lowercase value `red`, `yellow`, or `green`?
8. Should `environment.traffic_controls.traffic_light.state` remain `null`?

## Traffic Light Distance

1. Does the answer provide a distance to a traffic light?
2. Is the distance measured from the ego vehicle?
3. Is the distance measured from a surrounding agent?
4. Is the traffic light described as being ahead of the ego vehicle?
5. Is an exact numerical distance provided?
6. Is the distance expressed in meters or another unit that can be converted reliably?
7. Would populating the distance require estimating how far away the traffic light is?
8. Can the distance be represented as a numerical value in `environment.traffic_controls.traffic_light.distance_m`?
9. Should the distance remain `null`?

## Stop Sign Presence

1. Does the answer mention any stop signs at the intersection?
2. Does the answer explicitly confirm that at least one stop sign exists anywhere in the intersection?
3. Does the answer explicitly confirm that no stop signs exist anywhere in the intersection?
4. Is a stop sign described on the ego vehicle's side?
5. Is a stop sign described on another agent's side?
6. If a stop sign exists only on another agent's side, does that still establish intersection-wide stop-sign presence?
7. If the answer says there is no stop sign on the ego vehicle's side, does it establish that no stop signs exist anywhere in the intersection?
8. Does the answer describe an absence of stop signs or merely a lack of information?
9. Is there sufficient evidence to assign `true`, `false`, or `null` to `environment.traffic_controls.stop_sign.present`?
10. Would interpreting the answer as intersection-wide absence incorrectly ignore stop signs on other approaches?

## Crosswalk Presence

1. Is a crosswalk explicitly mentioned?
2. Does the answer confirm that a crosswalk exists?
3. Does the answer explicitly confirm that no crosswalk exists?
4. Does the answer only state that no crosswalk information is provided?
5. Is the crosswalk part of the described intersection environment?
6. Is the crosswalk described relative to the ego vehicle or another agent?
7. Is there enough evidence to populate `environment.road_features.crosswalk.present`?
8. Should crosswalk presence remain `null`?

## Crosswalk Distance

1. Does the answer provide a numerical distance to a crosswalk?
2. Is the crosswalk ahead of the ego vehicle?
3. Is the distance measured from the ego vehicle?
4. Does the distance instead describe a surrounding agent's position relative to the crosswalk?
5. Can the distance be represented numerically in meters?
6. Would determining the distance require estimating or transferring a measurement from another reference point?
7. Should `environment.road_features.crosswalk.distance_m` remain `null`?

## Speed Bump Presence

1. Is a speed bump explicitly mentioned?
2. Does the answer confirm that a speed bump is present?
3. Does the answer explicitly confirm that no speed bump is present?
4. Does the answer merely state that no speed bump was mentioned?
5. Is the speed bump part of the described road environment?
6. Is the speed bump relevant to the ego vehicle's route?
7. Is there enough evidence to populate `environment.road_features.speed_bump.present`?
8. Should speed bump presence remain `null`?

## Speed Bump Distance

1. Does the answer provide a numerical distance to a speed bump?
2. Is the speed bump ahead of the ego vehicle?
3. Is the distance measured from the ego vehicle?
4. Does the answer instead describe the speed bump relative to another agent?
5. Can the distance be represented numerically in meters?
6. Would assigning a distance require an unsupported estimate?
7. Should `environment.road_features.speed_bump.distance_m` remain `null`?

## Intersection Center Position

1. Does the answer describe the location of the intersection center?
2. Is the intersection center ahead of the ego vehicle?
3. Is the intersection center behind the ego vehicle?
4. Is the intersection center to the left of the ego vehicle?
5. Is the intersection center to the right of the ego vehicle?
6. Does the answer provide a numerical distance in any of these directions?
7. Is each distance explicitly measured relative to the ego vehicle?
8. Does the answer instead describe the intersection center relative to a surrounding agent?
9. Can the forward distance be placed in `environment.intersection_center.front_m`?
10. Can the backward distance be placed in `environment.intersection_center.behind_m`?
11. Can the leftward distance be placed in `environment.intersection_center.left_m`?
12. Can the rightward distance be placed in `environment.intersection_center.right_m`?
13. Would populating any of these fields require estimating or calculating missing coordinates?
14. Which intersection-center fields should remain `null`?

## Distinguishing Environmental Information

1. Does the answer describe an environmental object, an ego vehicle state, a surrounding-agent state, or an interaction?
2. Is the extracted information appropriate for the `environment` section?
3. Does the answer provide an environmental fact while describing a surrounding agent?
4. Can the environmental fact be extracted without incorrectly transferring an agent-relative distance to the ego vehicle?
5. Is a stop sign being described anywhere in the intersection or specifically as controlling the ego vehicle?
6. Is the information describing the road layout or the ego vehicle's current lane?
7. Does the extracted value depend on information outside the provided environment Q&A?

## Missing and Ambiguous Information

1. Does the answer explicitly confirm the presence of an environmental feature?
2. Does the answer explicitly confirm its absence within the scope of the YAML field?
3. Does the answer merely omit the information?
4. Does the answer state that the information is unavailable?
5. Would assigning `false` incorrectly treat missing information as confirmed absence?
6. Would assigning a numerical value require estimating an unknown distance?
7. Would assigning an intersection type require assuming a typical road layout?
8. Is the information sufficiently clear to populate the field?
9. Should the field remain `null`?

## Value Consistency

1. Is the intersection type represented consistently as `4-way`, `3-way`, `T-junction`, or `roundabout` when supported?
2. Is the lane count an integer rather than a text description?
3. Is the traffic light state represented as lowercase `red`, `yellow`, or `green`?
4. Are presence and absence represented using YAML `true`, `false`, or `null`?
5. Are all distances represented as numerical values in meters?
6. Are unknown values represented as YAML `null` rather than strings such as `"unknown"` or `"N/A"`?
7. Are road descriptions concise and free of unnecessary repetition?
8. Are equivalent facts represented consistently across scenarios?

## YAML Preservation

1. Does the existing YAML contain an `environment` section?
2. Have all existing environment fields been preserved?
3. Have any new fields been introduced unnecessarily?
4. Have any existing fields been renamed or removed?
5. Have the `scenario`, `ego`, `surrounding_agents`, `interactions`, `behaviors`, and `source` sections remained unchanged?
6. Does the completed document preserve the existing YAML hierarchy?
7. Is the output a complete YAML document rather than only the environment section?
8. Can the completed YAML be parsed without errors?

## Final Evidence Check

1. Have all environment question-answer pairs been examined?
2. Is every non-null extracted value supported by the provided environment Q&A?
3. Have intersection-wide stop signs been distinguished from ego-specific stop signs?
4. Have distances from surrounding agents been distinguished from distances from the ego vehicle?
5. Have missing details been distinguished from explicitly absent features?
6. Have numerical values been extracted without unsupported estimates?
7. Have intersection types, lane counts, traffic light states, and booleans been standardized consistently?
8. Have all unrelated YAML sections been preserved?
9. Are any values based on assumptions rather than evidence?
10. Should any uncertain values be changed to `null`?
11. Is the final YAML structurally consistent with the provided template?
