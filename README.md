# WOMD-to-Scenic Agent Pipeline

## Overview

This project develops a deterministic multi-agent pipeline for converting driving scenarios from the Waymo Open Motion Dataset (WOMD) Reasoning dataset into structured YAML representations and executable Scenic scenarios for simulation in CARLA.

The pipeline is designed to progressively extract information from WOMD reasoning JSON files. Each agent is responsible for a specific part of the scenario and updates both the YAML representation and the Scenic representation.

The current development and validation set consists of **50 selected four-way intersection scenarios** containing between **1 and 3 surrounding agents**.

The overall pipeline is:

```text
WOMD JSON
    ↓
Initialize YAML + Scenic
    ↓
Agent 1 — Direct Extraction
    ↓
Update YAML + Scenic
    ↓
Agent 2 — Environment
    ↓
Update YAML + Scenic
    ↓
Agent 3 — Ego
    ↓
Update YAML + Scenic
    ↓
Agent 4 — Surrounding Agents
    ↓
Update YAML + Scenic
    ↓
Agent 5 — Interactions
    ↓
Update YAML + Scenic
    ↓
Agent 6 — Behaviors
    ↓
Update YAML + Scenic
    ↓
Final YAML + Executable Scenic
    ↓
CARLA
```

---

## Research Objective

The objective of this project is to create a reproducible pipeline that can convert WOMD Reasoning scenarios into Scenic scenarios that can be executed in CARLA.

The current work focuses specifically on **four-way intersection scenarios**.

Rather than immediately attempting to support the complete WOMD training dataset, the pipeline is first being developed and validated on a representative set of 50 scenarios.

The main goals are:

1. Extract structured scenario information from WOMD Reasoning JSON files.
2. Represent the extracted information using a consistent YAML schema.
3. Progressively construct a Scenic scenario as information is extracted.
4. Map scenario interactions to appropriate Scenic behaviors.
5. Generate executable Scenic programs.
6. Run and validate the generated scenarios in CARLA.
7. Evaluate the pipeline across all 50 selected scenarios.
8. Later extend the pipeline to additional WOMD scenarios.

---

# Dataset

## WOMD Reasoning JSON Files

The source data consists of WOMD Reasoning JSON files.

Each JSON contains scenario metadata along with question-answer information describing the environment, ego vehicle, surrounding vehicles, and interactions.

Important fields include:

```text
sid
ego
cur_time
future_time
rel_id
rel_qa_id
env_q
env_a
ego_q
ego_a
sur_q
sur_a
int_q
int_a
```

### Field Roles

| Field | Purpose |
|---|---|
| `sid` | Scenario identifier |
| `ego` | Ego vehicle ID |
| `cur_time` | Current/reference time |
| `future_time` | Future reasoning time |
| `rel_id` | IDs of relevant agents in the scenario |
| `rel_qa_id` | IDs associated with relevant reasoning/question-answer information |
| `env_q` | Environment questions |
| `env_a` | Environment answers |
| `ego_q` | Ego-related questions |
| `ego_a` | Ego-related answers |
| `sur_q` | Surrounding-agent questions |
| `sur_a` | Surrounding-agent answers |
| `int_q` | Interaction questions |
| `int_a` | Interaction answers |

---

# Training Dataset

The local WOMD training directory contains:

```text
51,854 JSON files
```

The complete dataset is stored locally in:

```text
training/
```

The `training/` directory is intentionally excluded from Git because of its size.

Only the 50 scenarios currently being used to develop and validate the pipeline are stored in the repository.

---

# Scenario Selection

The initial analysis of the training data identified scenarios according to the number of relevant surrounding agents.

The complete training data contained:

| Surrounding Agents | Number of Scenarios |
|---:|---:|
| 0 | 1,398 |
| 1 | 6,184 |
| 2 | 6,507 |
| 3 | 5,940 |
| 4+ | 31,825 |

Because the initial pipeline is intended to support scenarios with a manageable number of interacting vehicles, the development set was restricted to scenarios containing **1–3 surrounding agents**.

The analysis then identified **5,246 four-way intersection candidates** with 1–3 surrounding agents.

### Four-Way Candidate Distribution

| Surrounding Agents | Candidate Scenarios |
|---:|---:|
| 1 | 1,666 |
| 2 | 1,852 |
| 3 | 1,728 |
| **Total** | **5,246** |

---

# Selected 50 Scenarios

From the four-way intersection candidates, 50 scenarios were selected as the initial development and validation set.

They are stored in:

```text
selected_50/
```

The selection intentionally contains variation in:

- number of surrounding agents
- ego maneuver
- ego motion
- interaction types
- road features

---

## Surrounding-Agent Distribution

The 50 scenarios contain:

| Surrounding Agents | Scenarios |
|---:|---:|
| 1 | 30 |
| 2 | 15 |
| 3 | 5 |
| **Total** | **50** |

This keeps most initial scenarios relatively simple while still providing multi-agent scenarios for testing.

---

## Ego Maneuver Distribution

| Maneuver | Scenarios |
|---|---:|
| Straight | 30 |
| Left turn | 10 |
| Right turn | 10 |
| **Total** | **50** |

This provides coverage of all three major intersection maneuvers.

---

## Ego Motion Distribution

| Motion | Scenarios |
|---|---:|
| Accelerating | 25 |
| Decelerating | 15 |
| Constant speed | 10 |
| **Total** | **50** |

---

## Interaction Distribution

The selected scenarios contain the following interaction labels:

| Interaction | Occurrences |
|---|---:|
| Surrounding yields | 29 |
| Stop | 27 |
| No interaction | 22 |
| Pass | 20 |
| Follow | 13 |
| Ego yields | 11 |
| Collision risk | 10 |

The interaction counts do **not** sum to 50 because a single scenario can contain multiple interaction types.

For example, one scenario may contain both:

```text
stop
surrounding_yields
```

or:

```text
ego_yields
collision_risk
```

---

## Road Feature Distribution

| Road Feature | Occurrences |
|---|---:|
| Stop sign | 24 |
| Speed bump | 23 |
| Crosswalk | 19 |
| Traffic light | 16 |
| None | 10 |

These counts also do not sum to 50 because a single scenario can contain multiple road features.

For example, one scenario may contain:

```text
traffic_light
crosswalk
speed_bump
```

---

# Pipeline Architecture

The pipeline uses **six deterministic processing agents**.

In this project, the term **agent** refers to a specialized processing module with a defined responsibility.

The current pipeline does **not require an LLM or generative AI** for scenario extraction.

Each agent has:

```text
SKILL.md
agent.py
```

`SKILL.md` documents the agent's responsibility, expected inputs, expected outputs, and rules.

`agent.py` contains the deterministic Python implementation.

Each agent updates a specific portion of the YAML and contributes the corresponding information to Scenic.

---

# Agent 1 — Direct Extraction

## Purpose

Agent 1 extracts values that can be directly copied from the JSON without interpreting the natural-language reasoning fields.

### Input

Agent 1 reads:

```text
sid
ego
cur_time
future_time
rel_id
rel_qa_id
```

### YAML Output

Agent 1 fills:

```yaml
scenario:
  sid: null
  ego_id: null
  current_time: null
  future_time: null
  related_agent_ids: []
  related_qa_ids: []
```

### Scenic Contribution

Agent 1 adds scenario metadata such as:

```scenic
param scenarioID = "..."
param currentTime = ...
param futureTime = ...
```

---

# Agent 2 — Environment

## Purpose

Agent 2 extracts information describing the road and intersection environment.

### Input

Agent 2 primarily processes:

```text
env_q
env_a
```

### Extracted Information

Examples include:

- intersection type
- lane information
- road/lane descriptions
- traffic lights
- traffic-light state
- stop signs
- crosswalks
- speed bumps
- distances to road features
- intersection geometry

### YAML Output

Agent 2 fills:

```yaml
environment:
```

### Scenic Contribution

Agent 2 contributes the road/intersection setup needed for the Scenic scenario.

The current development set focuses on:

```text
four-way intersections
```

---

# Agent 3 — Ego Vehicle

## Purpose

Agent 3 extracts information describing the ego vehicle.

### Input

Agent 3 primarily processes:

```text
ego_q
ego_a
```

### Extracted Information

Examples include:

- ego ID
- speed
- motion state
- maneuver
- lane
- intersection state
- position relative to the intersection
- heading
- relevant traffic controls
- future action

### YAML Output

Agent 3 fills:

```yaml
ego:
```

### Scenic Contribution

Agent 3 contributes ego-related simulation values such as:

```text
target speed
maneuver
distance from intersection
lane information
```

The final executable ego trajectory and behavior can be completed once the later interaction and behavior information is available.

---

# Agent 4 — Surrounding Agents

## Purpose

Agent 4 extracts information about the relevant surrounding vehicles.

### Input

Agent 4 primarily processes:

```text
sur_q
sur_a
```

### Current Supported Range

The selected development scenarios contain:

```text
1–3 surrounding agents
```

### Extracted Information

For each surrounding agent, the pipeline can represent:

- agent ID
- agent number
- type
- speed
- motion
- maneuver
- lane
- relationship to ego lane
- intersection state
- position relative to ego
- position relative to intersection
- heading
- traffic controls
- road features

### YAML Output

Agent 4 fills:

```yaml
surrounding_agents:
```

This is a list because a scenario may contain multiple surrounding agents.

### Scenic Contribution

Agent 4 contributes the numerical and geometric information needed to create the surrounding vehicles.

---

# Agent 5 — Interactions

## Purpose

Agent 5 extracts relationships between the ego vehicle and each relevant surrounding agent.

### Input

Agent 5 primarily processes:

```text
int_q
int_a
```

### Supported Interaction Information

The selected scenarios include:

```text
ego_yields
surrounding_yields
stop
follow
pass
no_interaction
collision_risk
```

### YAML Output

Agent 5 fills:

```yaml
interactions:
```

An interaction can contain:

```yaml
- surrounding_agent_id: null
  type: null

  yielding_agent: null
  priority_agent: null

  leader_agent: null
  follower_agent: null

  ego_action: null
  surrounding_action: null

  collision_risk: null
```

### Scenic Contribution

Agent 5 records the interaction relationships needed for behavior selection.

---

# Agent 6 — Behaviors

## Purpose

Agent 6 uses the structured scenario information produced by Agents 1–5 to determine the appropriate simulation behavior for the ego and surrounding vehicles.

### Input

Agent 6 uses the completed YAML representation, especially:

```text
ego
surrounding_agents
interactions
```

### YAML Output

Agent 6 fills:

```yaml
behaviors:
```

For example:

```yaml
behaviors:
  ego:
    name: null
    parameters: {}

  surrounding_agents:
    - agent_id: null
      name: null
      parameters: {}
```

### Scenic Contribution

Agent 6 completes the executable Scenic scenario.

This can include:

- lane selection
- maneuver selection
- trajectories
- spawn points
- behavior selection
- behavior parameters
- vehicle declarations
- termination conditions

After Agent 6, the Scenic file should contain the information required to execute the scenario in CARLA.

---

# YAML Representation

The YAML representation acts as the structured intermediate representation between the WOMD JSON and Scenic.

The master YAML template is stored at:

```text
templates/scenario_template.yaml
```

Each JSON scenario receives its own YAML file.

The YAML is progressively updated as the agents run.

---

## YAML Schema

The current schema is:

```yaml
scenario:
  sid: null
  ego_id: null
  current_time: null
  future_time: null
  related_agent_ids: []
  related_qa_ids: []

environment:
  intersection_type: null
  lane_count: null
  road_lane_description: null

  traffic_controls:
    traffic_light:
      present: null
      state: null

    stop_sign:
      present: null

  road_features:
    crosswalk:
      present: null
      distance_m: null

    speed_bump:
      present: null
      distance_m: null

  intersection_center:
    front_m: null
    behind_m: null
    left_m: null
    right_m: null

ego:
  id: null

  speed_mps: null
  motion: null
  maneuver: null

  lane:
    description: null
    index_from_left: null
    index_from_right: null

  intersection_state: null

  position_relative_to_intersection:
    front_m: null
    behind_m: null
    left_m: null
    right_m: null
    distance_m: null

  heading:
    relative_to_intersection: null

  traffic_controls:
    traffic_light:
      present: null
      state: null

    stop_sign:
      present: null

    crosswalk:
      present: null
      distance_m: null

    speed_bump:
      present: null
      distance_m: null

  future_action: null

surrounding_agents: []

interactions: []

behaviors:
  ego:
    name: null
    parameters: {}

  surrounding_agents: []

source:
  env_q: []
  env_a: []

  ego_q: []
  ego_a: []

  sur_q: []
  sur_a: []

  int_q: []
  int_a: []
```

---

# Agent-to-YAML Mapping

| Agent | YAML Section |
|---|---|
| Agent 1 | `scenario` |
| Agent 2 | `environment` |
| Agent 3 | `ego` |
| Agent 4 | `surrounding_agents` |
| Agent 5 | `interactions` |
| Agent 6 | `behaviors` |

The `source` section preserves the original reasoning question-answer information from the JSON for traceability.

---

# Incremental YAML Construction

The YAML is not generated all at once.

It begins as a copy of:

```text
templates/scenario_template.yaml
```

Then:

```text
Blank YAML
   ↓
Agent 1 → scenario filled
   ↓
Agent 2 → environment filled
   ↓
Agent 3 → ego filled
   ↓
Agent 4 → surrounding_agents filled
   ↓
Agent 5 → interactions filled
   ↓
Agent 6 → behaviors filled
   ↓
Complete YAML
```

Generated YAML files are stored in:

```text
output/yaml/
```

---

# Scenic Representation

The Scenic representation is also constructed progressively.

The base template is stored at:

```text
templates/scenic_template.scenic
```

Generated Scenic files are stored in:

```text
output/scenic/
```

The Scenic file is updated after each corresponding YAML update.

---

# Incremental Scenic Construction

The intended flow is:

```text
Agent 1
  ↓
Update YAML scenario
  ↓
Update Scenic metadata

Agent 2
  ↓
Update YAML environment
  ↓
Update Scenic environment

Agent 3
  ↓
Update YAML ego
  ↓
Update Scenic ego information

Agent 4
  ↓
Update YAML surrounding_agents
  ↓
Update Scenic surrounding-agent information

Agent 5
  ↓
Update YAML interactions
  ↓
Update Scenic interaction information

Agent 6
  ↓
Update YAML behaviors
  ↓
Complete executable Scenic
```

The earlier Scenic stages can contain partial scenario information.

Agent 6 is responsible for using the complete structured representation to finish the components required for execution.

---

# Scenic / CARLA Structure

The generated Scenic scenarios are intended to use the Scenic CARLA simulator model.

The project currently targets:

```text
CARLA Town05
```

A completed Scenic scenario follows the general organization:

```scenic
param map = localPath(".../Town05.xodr")
param carla_map = 'Town05'

model scenic.simulators.carla.model

from scenic_lib.behaviors import *

# Scenario metadata

# Four-way intersection selection

# Ego and surrounding-agent target speeds

# Approach lane selection

# Maneuver selection

# Trajectory construction

# Spawn point construction

# Surrounding vehicle declarations

# Ego vehicle declaration

# Interaction-specific behaviors

# Termination conditions
```

The exact lane, maneuver, trajectory, spawn point, and behavior must be derived from the structured scenario information rather than being hard-coded identically for every scenario.

---

# Four-Way Intersection Representation

The current development set consists of four-way intersection scenarios.

Scenic can identify four-way intersections from the road network using the intersection representation provided by the Scenic road network.

The pipeline will eventually determine the appropriate incoming lane for the ego and each surrounding agent based on the extracted scenario geometry.

---

# Vehicle Trajectories

A vehicle trajectory through an intersection can be represented using:

```text
incoming lane
      ↓
connecting lane
      ↓
end lane
```

The desired maneuver determines which connecting maneuver is selected.

Current ego maneuvers include:

```text
STRAIGHT
LEFT TURN
RIGHT TURN
```

---

# Vehicle Placement

Distances extracted from the WOMD reasoning data are stored in YAML using meters.

For example:

```yaml
position_relative_to_intersection:
  distance_m: 13
```

The Scenic conversion stage uses these distances to determine vehicle spawn locations relative to the appropriate lane/intersection geometry.

---

# Traffic Controls and Road Features

The YAML representation distinguishes between whether a feature exists and any associated numerical information.

For example:

```yaml
crosswalk:
  present: true
  distance_m: 3
```

means that a crosswalk is present and is described as being 3 meters away.

```yaml
crosswalk:
  present: false
  distance_m: null
```

means that the scenario indicates that no crosswalk is present.

```yaml
crosswalk:
  present: null
  distance_m: null
```

means that the source information does not establish whether a crosswalk is present.

This distinction helps avoid treating missing information as a negative observation.

---

# Source Traceability

The YAML preserves the original question-answer fields:

```yaml
source:
  env_q: []
  env_a: []

  ego_q: []
  ego_a: []

  sur_q: []
  sur_a: []

  int_q: []
  int_a: []
```

This makes it possible to compare:

```text
Original WOMD reasoning
        ↓
Extracted YAML value
        ↓
Generated Scenic representation
```

This is useful for debugging and validating the conversion process.

---

# Project Structure

```text
womd-scenic-agent-pipeline/
│
├── agents/
│   │
│   ├── agent_1_direct_extraction/
│   │   ├── SKILL.md
│   │   └── agent.py
│   │
│   ├── agent_2_environment/
│   │   ├── SKILL.md
│   │   └── agent.py
│   │
│   ├── agent_3_ego/
│   │   ├── SKILL.md
│   │   └── agent.py
│   │
│   ├── agent_4_surrounding/
│   │   ├── SKILL.md
│   │   └── agent.py
│   │
│   ├── agent_5_interactions/
│   │   ├── SKILL.md
│   │   └── agent.py
│   │
│   └── agent_6_behaviors/
│       ├── SKILL.md
│       └── agent.py
│
├── pipeline/
│   ├── __init__.py
│   ├── initialize_yaml.py
│   ├── initialize_scenic.py
│   ├── yaml_updater.py
│   ├── scenic_updater.py
│   └── validators.py
│
├── templates/
│   ├── scenario_template.yaml
│   └── scenic_template.scenic
│
├── selected_50/
│   └── 50 selected WOMD JSON scenarios
│
├── output/
│   ├── yaml/
│   └── scenic/
│
├── training/
│   └── Full WOMD JSON training dataset (local only / ignored by Git)
│
├── main.py
├── requirements.txt
├── .gitignore
└── README.md
```

---

# Folder Responsibilities

## `agents/`

Contains the six specialized scenario-processing modules.

Each agent directory contains:

```text
SKILL.md
agent.py
```

### `SKILL.md`

Documents:

- agent purpose
- expected input
- expected output
- extraction rules
- allowed YAML section
- Scenic responsibilities

### `agent.py`

Contains the deterministic implementation of the agent.

---

## `pipeline/`

Contains the infrastructure connecting the agents.

### `initialize_yaml.py`

Creates a new YAML file for a scenario using:

```text
templates/scenario_template.yaml
```

### `initialize_scenic.py`

Creates a new Scenic file using:

```text
templates/scenic_template.scenic
```

### `yaml_updater.py`

Updates the appropriate YAML section after each agent.

### `scenic_updater.py`

Updates the corresponding Scenic section after each agent.

### `validators.py`

Checks that generated data follows the expected schema and that each agent only modifies the sections it owns.

---

## `templates/`

Contains the common structures used for every scenario.

```text
scenario_template.yaml
scenic_template.scenic
```

---

## `selected_50/`

Contains the 50 selected four-way intersection JSON scenarios currently used for pipeline development and validation.

This directory is committed to Git.

---

## `training/`

Contains the complete local WOMD JSON training dataset.

Current size:

```text
51,854 JSON files
```

This directory is excluded from Git.

---

## `output/yaml/`

Stores generated YAML scenario representations.

Example:

```text
output/yaml/
└── scid_<scenario>__aid_<agent>__atype_1.yaml
```

---

## `output/scenic/`

Stores generated Scenic scenarios.

Example:

```text
output/scenic/
└── scid_<scenario>__aid_<agent>__atype_1.scenic
```

---

## `main.py`

Acts as the main pipeline entry point.

The intended execution sequence is:

```text
Load JSON
    ↓
Initialize YAML
    ↓
Initialize Scenic
    ↓
Run Agent 1
    ↓
Update YAML + Scenic
    ↓
Run Agent 2
    ↓
Update YAML + Scenic
    ↓
Run Agent 3
    ↓
Update YAML + Scenic
    ↓
Run Agent 4
    ↓
Update YAML + Scenic
    ↓
Run Agent 5
    ↓
Update YAML + Scenic
    ↓
Run Agent 6
    ↓
Update YAML + Scenic
    ↓
Validate outputs
    ↓
Final YAML + Scenic
```

---

# Validation Strategy

The pipeline will be validated incrementally.

Each agent should be tested independently before adding the next stage.

The planned validation process is:

```text
1 JSON
 ↓
Agent 1
 ↓
Verify YAML + Scenic
 ↓
Agent 2
 ↓
Verify YAML + Scenic
 ↓
Agent 3
 ↓
Verify YAML + Scenic
 ↓
Agent 4
 ↓
Verify YAML + Scenic
 ↓
Agent 5
 ↓
Verify YAML + Scenic
 ↓
Agent 6
 ↓
Verify final Scenic
 ↓
Run in CARLA
```

Once the complete pipeline works correctly for one scenario, testing can be expanded to all 50 selected scenarios.

---

# Current Development Status

## Completed

- [x] Obtain WOMD Reasoning training JSON files
- [x] Analyze relevant surrounding-agent counts
- [x] Identify four-way intersection candidates
- [x] Restrict initial development scope to 1–3 surrounding agents
- [x] Identify 5,246 candidate four-way scenarios
- [x] Select 50 development scenarios
- [x] Create balanced maneuver distribution
- [x] Create varied motion distribution
- [x] Include multiple interaction types
- [x] Include multiple road features
- [x] Move selected scenarios into `selected_50/`
- [x] Create six-agent architecture
- [x] Define agent responsibilities
- [x] Create agent directories
- [x] Create `SKILL.md` files
- [x] Create `agent.py` files
- [x] Define common YAML schema
- [x] Create YAML template
- [x] Define incremental Scenic architecture
- [x] Create Scenic template
- [x] Create pipeline directory structure
- [x] Configure Git to exclude the complete training dataset

## In Progress / Next Steps

- [ ] Implement `initialize_yaml.py`
- [ ] Implement `initialize_scenic.py`
- [ ] Implement `yaml_updater.py`
- [ ] Implement `scenic_updater.py`
- [ ] Implement validation rules
- [ ] Implement Agent 1
- [ ] Test Agent 1 on one JSON
- [ ] Verify Agent 1 YAML output
- [ ] Verify Agent 1 Scenic update
- [ ] Implement Agent 2
- [ ] Implement Agent 3
- [ ] Implement Agent 4
- [ ] Implement Agent 5
- [ ] Implement Agent 6
- [ ] Generate complete YAML for one scenario
- [ ] Generate executable Scenic for one scenario
- [ ] Validate generated Scenic syntax
- [ ] Run generated scenario in CARLA
- [ ] Test pipeline across all 50 scenarios
- [ ] Record success/failure results
- [ ] Extend pipeline based on validation results

---

# Current Scope

The current implementation focuses on:

```text
Four-way intersections
1–3 surrounding agents
Straight ego maneuvers
Left-turn ego maneuvers
Right-turn ego maneuvers
Accelerating ego motion
Decelerating ego motion
Constant-speed ego motion
```

The selected scenarios also provide examples of:

```text
Yielding
Stopping
Following
Passing
No interaction
Collision risk
Traffic lights
Stop signs
Crosswalks
Speed bumps
```

---

# Current Limitations

The pipeline is currently under development.

At the current stage:

- The six-agent architecture has been defined but the full extraction logic is not yet implemented.
- The YAML schema is designed around the selected 50 scenarios and may require extensions when additional WOMD scenarios are introduced.
- Scenic generation must correctly map WOMD-described geometry to CARLA Town05 road geometry.
- Relative positions from the reasoning dataset must be translated into valid Scenic spawn locations.
- Behavior mappings must be validated against the available Scenic behavior library.
- Generated Scenic programs must be tested in CARLA before they can be considered valid scenario conversions.
- The current development scope is limited to scenarios with 1–3 surrounding agents.

---

# Future Work

After validating the pipeline on the selected 50 scenarios, future work can include:

1. Expand beyond the initial 50 scenarios.
2. Support more surrounding agents.
3. Support additional intersection configurations.
4. Improve lane and geometry mapping.
5. Expand the behavior library.
6. Add automatic Scenic validation.
7. Add automatic CARLA execution.
8. Record simulation success and failure metrics.
9. Compare WOMD-described behavior with CARLA simulation behavior.
10. Evaluate conversion accuracy across a larger portion of the dataset.

---

# End Goal

The final goal is a pipeline capable of performing:

```text
WOMD Reasoning JSON
        ↓
Structured scenario extraction
        ↓
YAML intermediate representation
        ↓
Scenic scenario representation
        ↓
Executable CARLA simulation
```

for a broad range of WOMD driving scenarios while preserving the important environment, vehicle, and interaction information contained in the original reasoning data.
