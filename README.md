# WOMD-to-Scenic Agent Pipeline

This project develops a deterministic multi-agent pipeline for converting driving scenarios from the Waymo Open Motion Dataset (WOMD) reasoning dataset into structured YAML and executable Scenic scenarios for simulation in CARLA.

## Project Goal

The goal is to create a pipeline that can take WOMD reasoning JSON scenarios, extract the information needed to represent each driving scenario, progressively convert that information into YAML and Scenic, and ultimately run the generated Scenic scenarios in CARLA.

The current development set contains 50 selected four-way intersection scenarios.

## Selected Scenarios

50 JSON scenarios were selected from the WOMD training dataset.

The selected scenarios contain:

- 1–3 surrounding agents
- Straight, left-turn, and right-turn ego maneuvers
- Accelerating, decelerating, and constant-speed motion
- Interactions including:
  - ego yields
  - surrounding agent yields
  - stop
  - follow
  - pass
  - no interaction
  - collision risk
- Road features including:
  - traffic lights
  - stop signs
  - crosswalks
  - speed bumps

The selected scenarios are stored in:

```text
selected_50/
