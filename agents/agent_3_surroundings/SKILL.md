# Agent 3 — Surrounding Agents

## Agent Identification

- Which surrounding-agent numbers are explicitly referenced in the surrounding Q&A?
- What type of road user is each surrounding agent?
- Which surrounding-agent ID corresponds to each referenced agent number in the scenario metadata?
- Is any referenced surrounding agent actually the ego vehicle?

## Motion and Maneuver

- What speed is explicitly provided for each surrounding agent?
- Is each surrounding agent stationary, accelerating, decelerating, or moving at a constant speed?
- What maneuver is each surrounding agent performing?
- Which motion or maneuver attributes are not specified?

## Lane Information

- What lane is each surrounding agent occupying?
- Is a lane index explicitly provided?
- Is each surrounding agent in the same lane as the ego vehicle or a different lane?
- What lane relationships are directly supported by the surrounding Q&A?

## Position Relative to Ego

- Is each surrounding agent in front of, behind, left of, or right of the ego vehicle?
- What distances in meters are explicitly provided?
- Are multiple directional offsets given for the same surrounding agent?
- Are the positions consistent with the ego information already extracted?

## Position Relative to Intersection

- Where is each surrounding agent located relative to the intersection?
- Is each agent approaching, entering, inside, or exiting the intersection?
- Is a distance from the intersection center explicitly provided?
- Is each agent on the same side of the intersection as the ego vehicle or another side?
- If an agent is described as on the left or on the right of the intersection, record it as the left or right side of the intersection (left_of_intersection or right_of_intersection).
- How does each agent's position relate to the previously extracted environment?

## Heading

- What heading is described for each surrounding agent?
- Is the heading relative to the ego vehicle or the intersection?
- Which heading relationships are explicitly supported by the surrounding Q&A?

## Traffic Controls and Road Features

- Are any traffic lights, stop signs, crosswalks, or speed bumps described for each surrounding agent?
- Are their states, positions, or distances explicitly provided?
- Which details are specific to a surrounding agent rather than only to the general environment?

## Evidence and Consistency

- Which attributes are directly supported by the surrounding Q&A?
- Which attributes are not specified?
- Are any surrounding-agent descriptions inconsistent with one another?
- Are the surrounding agents' positions and movements consistent with the existing ego and environment information?
- Can each extracted fact be associated with the correct surrounding-agent number?