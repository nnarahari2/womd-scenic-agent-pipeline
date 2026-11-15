# Agent 2 — Ego

## Ego Identity and Motion

- What is the ego vehicle's ID in the existing scenario metadata?
- What speed is explicitly stated in the ego Q&A?
- Is the ego vehicle stationary, accelerating, decelerating, or moving at a constant speed?
- What maneuver is the ego vehicle performing?
- Is the ego vehicle moving straight, turning left, turning right, or performing another maneuver?

## Lane and Intersection Position

- Which lane is the ego vehicle occupying?
- Is the ego vehicle approaching, entering, inside, or exiting the intersection?
- What distances or directions relative to the intersection are explicitly provided?
- Which direction is each offset stated in? Record front, behind, left and right exactly as the answer states them. If the answer says "the intersection center is 20.0 meters in front of the ego agent and 10.0 meters on the left", then front_m is 20 and left_m is 10. Never swap front with behind or left with right.
- How does the ego vehicle's described position relate to the environment information already extracted?

## Heading and Traffic Controls

- What heading or direction is explicitly described?
- Is the ego vehicle approaching or responding to a traffic light?
- Is the ego vehicle approaching or responding to a stop sign?
- Is the ego vehicle approaching a crosswalk or speed bump?
- Which distances to traffic controls or road features are explicitly supported by the ego Q&A?

## Future Action

- Does the ego Q&A explicitly describe an intended or future action?
- What future action, if any, is directly supported by the ego Q&A?

## Evidence and Consistency

- Which ego attributes are directly supported by the ego Q&A?
- Which ego attributes are not specified?
- Does the ego vehicle's motion agree with its described maneuver?
- Are the ego vehicle's position and motion consistent with the existing environment information?
- Do any differences between the ego Q&A and environment information represent a contradiction or different descriptions of the same situation?