
# Agent 4 — Interactions and Behaviors

## Identifying Interacting Agents

1. Which surrounding agent is being discussed in each interaction question-and-answer pair?
2. Does the question identify a surrounding agent by its agent number?
3. Which actual agent ID corresponds to that agent number in the existing YAML?
4. Is the interaction specifically between the ego vehicle and that surrounding agent?
5. Are multiple surrounding agents involved in the described interaction?
6. Does the answer provide enough information to identify the interacting agent?
7. Are different questions describing the same interaction or separate interactions?

## Interaction Type

1. What type of interaction is occurring between the ego vehicle and the surrounding agent?
2. Are the agents approaching the same intersection?
3. Are their paths crossing or intersecting?
4. Are the agents traveling in the same direction or opposite directions?
5. Is one agent following another?
6. Is one agent merging into another agent's lane?
7. Is one agent overtaking another?
8. Is one agent yielding to another?
9. Does the interaction involve conflicting vehicle movements?
10. Does the answer explicitly establish an interaction type, or would identifying one require an unsupported assumption?

## Yielding and Right-of-Way

1. Does the interaction describe one agent yielding to another?
2. Which agent is yielding?
3. Which agent has priority?
4. Is the ego vehicle yielding to a surrounding agent?
5. Is a surrounding agent yielding to the ego vehicle?
6. Does the interaction describe an actual yielding action or only a requirement to yield?
7. Does the answer explicitly identify which vehicle has the right-of-way?
8. Are traffic lights, stop signs, or intersection rules relevant to the described interaction?
9. Does the evidence establish which agent yielded, or is the relationship unknown?
10. Can the yielding and priority agents be matched to their actual IDs?

## Leader and Follower Relationships

1. Does the interaction describe one vehicle following another?
2. Which vehicle is leading?
3. Which vehicle is following?
4. Are the vehicles traveling in the same lane or along the same path?
5. Does the answer explicitly establish a leader-follower relationship?
6. Is one vehicle merely positioned ahead of another without evidence of following?
7. Can the leader and follower be identified using their actual agent IDs?

## Ego Vehicle Actions

1. What action is the ego vehicle performing during the interaction?
2. Is the ego vehicle accelerating?
3. Is the ego vehicle decelerating or braking?
4. Is the ego vehicle stopping?
5. Is the ego vehicle maintaining its current speed?
6. Is the ego vehicle turning left or right?
7. Is the ego vehicle proceeding through the intersection?
8. Is the ego vehicle yielding to another agent?
9. Does the answer describe the ego vehicle's current action or a future action?
10. Is the action explicitly described, or is it merely permitted, required, or recommended?
11. Is there sufficient evidence to populate `ego_action`?

## Surrounding-Agent Actions

1. What action is the surrounding agent performing during the interaction?
2. Is the surrounding agent accelerating or decelerating?
3. Is the surrounding agent braking or stopping?
4. Is the surrounding agent maintaining its speed?
5. Is the surrounding agent turning left or right?
6. Is the surrounding agent crossing the ego vehicle's path?
7. Is the surrounding agent yielding to the ego vehicle?
8. Is the surrounding agent following or overtaking another vehicle?
9. Does the answer describe an actual action or only a possible future action?
10. Can the described action be attributed to the correct surrounding agent?
11. Is there sufficient evidence to populate `surrounding_action`?

## Collision Risk

1. Does the interaction Q&A explicitly describe a collision risk?
2. Are the vehicles described as traveling along conflicting paths?
3. Does the answer mention an imminent collision?
4. Does the answer describe a near-collision?
5. Is either agent performing an evasive maneuver?
6. Is either agent braking to avoid another vehicle?
7. Does the answer explicitly describe the interaction as safe or dangerous?
8. Does the available evidence support a low, medium, or high collision-risk classification?
9. Would assigning a collision-risk level require assumptions about missing distances, trajectories, or timing?
10. Is the collision risk unknown based on the available information?

## Ego Behavior Selection

1. Does the interaction Q&A explicitly describe a behavior performed or planned by the ego vehicle?
2. Does the described behavior correspond to `FollowTrajectory`?
3. Does the described behavior correspond to `YieldTo`?
4. Does the described behavior correspond to `BrakeWhenClose`?
5. Does the described behavior correspond to `StopAtLocation`?
6. Does the described behavior correspond to `AccelerateWhenCloseToAgent`?
7. Does the described behavior correspond to `AccelerateWhenFarFromAgent`?
8. Does the described behavior correspond to `DriveThenBrake`?
9. Which behavior most accurately represents the action supported by the Q&A?
10. Does selecting that behavior require assuming an action that was not described?
11. Are the target agent and required behavior parameters explicitly available?
12. Is the information sufficient to select a behavior, or should `behaviors.ego.name` remain unknown?

## Surrounding-Agent Behavior Selection

1. Does the interaction Q&A describe a behavior performed or planned by a surrounding agent?
2. Which surrounding agent is performing that behavior?
3. Does the behavior correspond to `FollowTrajectory`?
4. Does the behavior correspond to `YieldToEgo`?
5. Does the behavior correspond to `YieldTo`?
6. Does the behavior correspond to `BrakeWhenClose`?
7. Does the behavior correspond to `StopAtLocation`?
8. Does the behavior correspond to `AccelerateWhenCloseToAgent`?
9. Does the behavior correspond to `AccelerateWhenFarFromAgent`?
10. Does the behavior correspond to `DriveThenBrake`?
11. Which behavior is supported by the interaction description?
12. Does the answer provide the target agent or other necessary parameters?
13. Would selecting the behavior require inventing a trajectory, distance, speed, or timing?
14. Is there enough information to assign a behavior to this surrounding agent?

## Behavior Parameters

1. Does the Q&A specify a target agent for the behavior?
2. Does it provide a numerical distance relevant to the behavior?
3. Does it specify a speed or acceleration?
4. Does it specify when the behavior begins?
5. Does it describe a stopping location?
6. Does it describe a braking threshold?
7. Does it provide a trajectory or path?
8. Can each available parameter be associated with the correct behavior?
9. Are any required parameters missing?
10. Would populating any parameter require an unsupported numerical estimate?

## Consistency and Final Decisions

1. Does each extracted interaction refer to the correct surrounding agent?
2. Are the agent IDs consistent with the existing YAML?
3. Are the yielding and priority relationships consistent with the interaction Q&A?
4. Are the leader and follower relationships supported by the evidence?
5. Are the ego and surrounding-agent actions correctly distinguished?
6. Have traffic rules or permissions been mistaken for actions that actually occurred?
7. Have current actions been confused with future actions?
8. Are any interactions duplicated across multiple Q&A pairs?
9. Are the selected behaviors supported by the described interactions?
10. Are any behavior parameters based on assumptions rather than provided information?
11. Are any extracted values inconsistent with the existing environment, ego, or surrounding-agent information?
12. Which interaction fields have sufficient evidence to be populated?
13. Which interaction fields should remain null because the information is unavailable?
14. Which behavior names can be reliably selected?
15. Which behavior parameters can be reliably populated?
16. Are there any unsupported values that should be removed before finalizing the extraction?
