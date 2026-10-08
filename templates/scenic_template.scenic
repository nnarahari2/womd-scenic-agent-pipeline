# ============================================================
# WOMD → SCENIC SCENARIO TEMPLATE
# ============================================================
#
# This file is updated incrementally by the pipeline.
#
# Direct extraction fills scenario metadata.
#
# Agent 1 fills environment information.
# Agent 2 fills ego information.
# Agent 3 fills surrounding-agent information.
# Agent 4 fills interaction information.
# Agent 5 fills executable behaviors.
#
# Each stage should modify only its assigned section.
# Information written by previous stages should be preserved.
# ============================================================


# ============================================================
# DIRECT EXTRACTION — SCENARIO METADATA
# ============================================================
#
# Filled directly from structured WOMD JSON fields.
# This section does not require LLM reasoning.
#
# Examples:
# sid
# ego_id
# current_time
# future_time
# related_agent_ids
# related_qa_ids
#
# <METADATA>
#
# </METADATA>


# ============================================================
# AGENT 1 — ENVIRONMENT
# ============================================================
#
# Agent 1 reasons over:
#
# env_q
# env_a
#
# Possible information represented here includes:
#
# - intersection type
# - road/lane structure
# - traffic lights
# - traffic-light state
# - traffic-light distance
# - stop signs
# - crosswalks
# - speed bumps
# - intersection-center information
#
# Agent 1 should only add information supported by env_q/env_a.
#
# <AGENT_1_ENVIRONMENT>
#
# </AGENT_1_ENVIRONMENT>


# ============================================================
# AGENT 2 — EGO VEHICLE
# ============================================================
#
# Agent 2 reasons over:
#
# ego_q
# ego_a
#
# Possible information represented here includes:
#
# - ego speed
# - ego motion
# - ego maneuver
# - ego lane
# - ego intersection state
# - ego position
# - ego heading
# - traffic controls affecting ego
# - ego future action
#
# <AGENT_2_EGO>
#
# </AGENT_2_EGO>


# ============================================================
# AGENT 3 — SURROUNDING AGENTS
# ============================================================
#
# Agent 3 reasons over:
#
# sur_q
# sur_a
#
# Possible information represented here includes:
#
# - surrounding-agent IDs
# - surrounding-agent types
# - speeds
# - motions
# - maneuvers
# - lanes
# - positions relative to ego
# - positions relative to the intersection
# - headings
# - traffic controls affecting surrounding agents
#
# <AGENT_3_SURROUNDING>
#
# </AGENT_3_SURROUNDING>


# ============================================================
# AGENT 4 — INTERACTIONS
# ============================================================
#
# Agent 4 reasons over:
#
# int_q
# int_a
#
# Possible information represented here includes:
#
# - ego/surrounding-agent interactions
# - yielding relationships
# - right-of-way relationships
# - leader/follower relationships
# - interaction actions
# - collision-risk information
#
# <AGENT_4_INTERACTIONS>
#
# </AGENT_4_INTERACTIONS>


# ============================================================
# AGENT 5 — EXECUTABLE BEHAVIORS
# ============================================================
#
# Agent 5 uses the information established by the previous
# pipeline stages to select or construct executable Scenic
# behaviors.
#
# It should use the completed YAML and Scenic scenario state
# rather than inventing unsupported scenario information.
#
# <AGENT_5_BEHAVIORS>
#
# </AGENT_5_BEHAVIORS>


# ============================================================
# FINAL SCENARIO
# ============================================================
#
# Final executable Scenic scenario information should be
# assembled here after the previous stages have completed.
#
# <FINAL_SCENARIO>
#
# </FINAL_SCENARIO>