# Agent 1 — Direct Extraction

## Purpose

Agent 1 is responsible for directly extracting scenario-level information
from a WOMD Reasoning JSON file.

Agent 1 must search through the JSON file for the following six keys:

- `sid`
- `ego`
- `cur_time`
- `future_time`
- `rel_id`
- `rel_qa_id`

When a key is found, Agent 1 must retrieve the value stored in that field
and place it into the corresponding field in the YAML scenario structure.

Agent 1 performs direct extraction only.

It must not calculate, interpret, infer, or modify the values found in the
JSON file.


## Input

The input is one WOMD Reasoning JSON scenario.

Agent 1 searches the JSON for these exact keys:

```text
sid
ego
cur_time
future_time
rel_id
rel_qa_id