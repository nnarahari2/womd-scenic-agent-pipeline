# Agent 4 — Interactions and Behaviors

## Interaction Identification

- Which interactions between the ego vehicle and surrounding agents are explicitly described in the interaction Q&A?
- Which surrounding-agent numbers are referenced?
- Which actual vehicle IDs correspond to those agent numbers?
- Does each referenced vehicle exist in the previously extracted surrounding-agent information?
- Does the interaction Q&A explicitly indicate that no interaction will occur for any agent?

## Interaction Type

- Is the interaction described as yielding, following, crossing, merging, or another relationship?
- Which vehicle is yielding, if any?
- Which vehicle has priority? If one vehicle yields to another, the vehicle it yields to has priority.
- Which actual vehicle IDs fill yielding_agent and priority_agent? Both must be filled for a yield (the ego's ID is scenario.ego_id), with IDs and never text such as "surrounding_agent_0".
- Is a leader-follower relationship described?
- Which agent is the leader and which is the follower?
- Is collision risk explicitly described?
- Does the interaction type agree with the described movements of the vehicles?

## Ego and Surrounding Actions

- What action is the ego vehicle expected to take?
- What action is each surrounding agent expected to take?
- Are the actions explicitly described in the interaction Q&A?
- Are the actions consistent with the ego vehicle's current motion and maneuver?
- Are the actions consistent with the surrounding agents' positions and motion?
- How do the intersection layout and road features relate to the anticipated actions?

## Ego Behavior

- What future behavior is explicitly described for the ego vehicle?
- Does the interaction Q&A indicate that the ego will continue, slow down, stop, yield, turn, or follow another vehicle?
- Which previously extracted environmental and ego attributes support that behavior?
- Which behavior parameters are explicitly supported by the available information?

## Surrounding-Agent Behaviors

- What future behavior is described for each surrounding agent?
- Is a surrounding agent expected to yield, proceed, stop, follow, or avoid interaction?
- Does the interaction Q&A provide enough information to identify a behavior?
- Which behavior parameters are explicitly supported?
- Is a behavior actually described, or is only the absence of interaction stated?

## Cross-Agent Consistency

- How do the environment, ego, and surrounding-agent information explain each interaction?
- Are the anticipated interactions consistent with the relative positions of the vehicles?
- Are the anticipated interactions consistent with their speeds, motions, and maneuvers?
- Does any predicted behavior contradict previously extracted information?
- Does a stationary vehicle necessarily imply yielding, or is yielding explicitly described?
- Are any interactions or behaviors being inferred without sufficient evidence?

## Evidence and Missing Information

- Which interaction details are directly supported by the interaction Q&A?
- Which details are supported by previously extracted YAML sections?
- Which details are not specified?
- Are any behavior names or parameters unsupported by the available evidence?
- Are all referenced vehicle IDs consistent with the scenario metadata?