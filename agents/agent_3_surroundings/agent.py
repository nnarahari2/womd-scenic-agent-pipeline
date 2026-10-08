import copy
import json
from pathlib import Path

import yaml
from dotenv import load_dotenv
from openai import OpenAI


load_dotenv()
client = OpenAI()


# Structure of ONE surrounding-agent entry.
# The YAML template only has `surrounding_agents: []`, so the
# per-agent structure is defined here and used for validation.
AGENT_ENTRY_TEMPLATE = {
    "agent_number": None,
    "id": None,
    "type": None,
    "speed_mps": None,
    "motion": None,
    "maneuver": None,
    "lane": {
        "description": None,
        "index_from_left": None,
        "index_from_right": None,
        "relationship_to_ego_lane": None,
    },
    "intersection_state": None,
    "position_relative_to_ego": {
        "front_m": None,
        "behind_m": None,
        "left_m": None,
        "right_m": None,
        "distance_m": None,
    },
    "position_relative_to_intersection": {
        "front_m": None,
        "behind_m": None,
        "left_m": None,
        "right_m": None,
        "distance_m": None,
        "side": None,
    },
    "heading": {
        "relative_to_intersection": None,
        "relative_to_ego": None,
    },
    "traffic_controls": {
        "traffic_light": {"present": None, "state": None, "distance_m": None},
        "stop_sign": {"present": None},
    },
    "road_features": {
        "crosswalk": {"present": None, "distance_m": None},
        "speed_bump": {"present": None, "distance_m": None},
    },
}

# Allowed categorical values (None is always allowed).
ALLOWED_VALUES = {
    "type": {"vehicle", "pedestrian", "cyclist"},
    "motion": {"stationary", "accelerating", "decelerating", "constant_speed"},
    "maneuver": {"straight", "left_turn", "right_turn", "u_turn"},
    "lane.relationship_to_ego_lane": {"same", "adjacent", "opposite", "cross"},
    "intersection_state": {"approaching", "entering", "inside", "exiting", "past"},
    "position_relative_to_intersection.side": {"same_side_as_ego", "opposite_side"},
    "heading.relative_to_intersection": {"toward", "away", "parallel"},
    "heading.relative_to_ego": {
        "same_direction",
        "opposite_direction",
        "left",
        "right",
    },
    "traffic_controls.traffic_light.state": {"red", "yellow", "green"},
}

MAX_SURROUNDING_AGENTS = 3


def validate_structure(template, generated, path):
    """
    Check that a generated dictionary has exactly the template keys.
    Does not decide what values should be extracted.
    """

    if not isinstance(generated, dict):
        raise ValueError(f"{path} must be a dictionary")

    extra_keys = set(generated) - set(template)
    missing_keys = set(template) - set(generated)

    if extra_keys:
        raise ValueError(f"Unexpected fields in {path}: {sorted(extra_keys)}")

    if missing_keys:
        raise ValueError(f"Missing fields in {path}: {sorted(missing_keys)}")

    for key, expected in template.items():
        value = generated[key]
        field_path = f"{path}.{key}"

        if isinstance(expected, dict):
            validate_structure(expected, value, field_path)
        elif isinstance(value, (dict, list)):
            raise ValueError(f"{field_path} must be a single value or null")


def get_nested(entry, dotted_key):
    value = entry
    for part in dotted_key.split("."):
        value = value[part]
    return value


def validate_values(entry, path):
    """Check categorical values, numeric types and booleans."""

    for dotted_key, allowed in ALLOWED_VALUES.items():
        value = get_nested(entry, dotted_key)
        if value is not None and value not in allowed:
            raise ValueError(
                f"{path}.{dotted_key} has invalid value {value!r}. "
                f"Allowed: {sorted(allowed)} or null"
            )

    def walk(node, node_path):
        for key, value in node.items():
            field_path = f"{node_path}.{key}"

            if isinstance(value, dict):
                walk(value, field_path)
                continue

            if value is None:
                continue

            if key.endswith("_m") or key == "speed_mps":
                if isinstance(value, bool) or not isinstance(value, (int, float)):
                    raise ValueError(f"{field_path} must be numeric or null")

            elif key in ("agent_number", "index_from_left", "index_from_right"):
                if isinstance(value, bool) or not isinstance(value, int):
                    raise ValueError(f"{field_path} must be an integer or null")

            elif key == "present":
                if not isinstance(value, bool):
                    raise ValueError(f"{field_path} must be true, false or null")

    walk(entry, path)


def validate_surrounding_agents(generated_list, current_yaml):
    """Validate the full surrounding_agents list."""

    if not isinstance(generated_list, list):
        raise ValueError("surrounding_agents must be a list")

    if len(generated_list) > MAX_SURROUNDING_AGENTS:
        raise ValueError(
            f"Found {len(generated_list)} surrounding agents; "
            f"the current scope allows at most {MAX_SURROUNDING_AGENTS}"
        )

    ego_id = current_yaml.get("scenario", {}).get("ego_id")
    seen_numbers = set()
    seen_ids = set()

    for index, entry in enumerate(generated_list):
        path = f"surrounding_agents[{index}]"

        validate_structure(AGENT_ENTRY_TEMPLATE, entry, path)
        validate_values(entry, path)

        number = entry["agent_number"]
        if number is None:
            raise ValueError(f"{path}.agent_number must not be null")
        if number in seen_numbers:
            raise ValueError(f"Duplicate agent_number {number}")
        seen_numbers.add(number)

        agent_id = entry["id"]
        if agent_id is not None:
            if agent_id == ego_id:
                raise ValueError(f"{path}.id is the ego vehicle")
            if agent_id in seen_ids:
                raise ValueError(f"Duplicate agent id {agent_id}")
            seen_ids.add(agent_id)


def fill_agent_ids(surrounding_agents, current_yaml):
    """
    Set each entry's id from scenario.related_agent_ids.

    The Q&A text refers to "surrounding agent #n" and never states the
    real ID. Agent #n corresponds to related_agent_ids[n] (the ego
    occupies its own slot in that list).
    """

    scenario = current_yaml.get("scenario", {})
    related_ids = scenario.get("related_agent_ids") or []
    ego_id = scenario.get("ego_id")

    if not related_ids:
        raise ValueError(
            "scenario.related_agent_ids is empty; run Agent 1 first"
        )

    for entry in surrounding_agents:
        number = entry["agent_number"]

        if number < 0 or number >= len(related_ids):
            raise ValueError(
                f"agent_number {number} is outside related_agent_ids "
                f"(length {len(related_ids)})"
            )

        mapped_id = related_ids[number]

        if mapped_id == ego_id:
            raise ValueError(
                f"agent_number {number} maps to the ego vehicle ({ego_id})"
            )

        entry["id"] = mapped_id


def run_agent_3(json_data, yaml_path, output_path=None):
    """
    Use the LLM and SKILL.md to extract surrounding-agent
    information and update the YAML surrounding_agents section.
    """

    # 1. Read SKILL.md
    skill_path = Path(__file__).with_name("SKILL.md")

    with open(skill_path, "r", encoding="utf-8") as file:
        skill = file.read()

    # 2. Extract surrounding-agent questions and answers
    sur_q = json_data.get("sur_q", [])
    sur_a = json_data.get("sur_a", [])

    if not isinstance(sur_q, list) or not isinstance(sur_a, list):
        raise ValueError("sur_q and sur_a must be lists")

    if len(sur_q) != len(sur_a):
        raise ValueError("sur_q and sur_a have different numbers of entries")

    qa_pairs = [
        {"question": question, "answer": answer}
        for question, answer in zip(sur_q, sur_a)
    ]

    # 3. Read current YAML (already filled in by earlier agents)
    yaml_path = Path(yaml_path)

    with open(yaml_path, "r", encoding="utf-8") as file:
        current_yaml = yaml.safe_load(file)

    if not isinstance(current_yaml, dict):
        raise ValueError("The YAML must be a dictionary")

    if "surrounding_agents" not in current_yaml:
        raise ValueError("YAML has no surrounding_agents section")

    # 4. Prepare information for the LLM
    input_data = {
        "surrounding_question_answer_pairs": qa_pairs,
        "agent_entry_template": AGENT_ENTRY_TEMPLATE,
        "current_yaml": current_yaml,
    }

    # 5. Call the LLM using SKILL.md instructions
    response = client.responses.create(
        model="gpt-6-luna",
        instructions=skill,
        input=json.dumps(input_data, indent=2),
    )

    if response.status != "completed":
        raise ValueError(
            f"LLM response incomplete. "
            f"Status: {response.status}. "
            f"Details: {response.incomplete_details}"
        )

    result_text = response.output_text.strip()

    if not result_text:
        raise ValueError("LLM returned empty output")

    # 6. Remove Markdown code fences if present
    if result_text.startswith("```"):
        lines = result_text.splitlines()

        if len(lines) < 3 or lines[-1].strip() != "```":
            raise ValueError("Incomplete YAML code block")

        result_text = "\n".join(lines[1:-1]).strip()

    # 7. Convert LLM response into YAML
    try:
        generated_yaml = yaml.safe_load(result_text)
    except yaml.YAMLError as error:
        raise ValueError(f"LLM returned invalid YAML: {error}") from error

    if not isinstance(generated_yaml, dict):
        raise ValueError("LLM did not return a YAML dictionary")

    if "surrounding_agents" not in generated_yaml:
        raise ValueError("LLM output has no surrounding_agents section")

    # 8. Validate structure and values
    validate_surrounding_agents(
        generated_yaml["surrounding_agents"], current_yaml
    )

    # 9. Fill agent IDs deterministically from scenario.related_agent_ids
    #    (surrounding agent #n corresponds to related_agent_ids[n])
    surrounding_agents = generated_yaml["surrounding_agents"]
    fill_agent_ids(surrounding_agents, current_yaml)

    # 10. Update only the surrounding_agents section
    updated_yaml = copy.deepcopy(current_yaml)
    updated_yaml["surrounding_agents"] = surrounding_agents

    # 11. Save updated YAML
    if output_path is not None:
        output_path = Path(output_path)
        output_path.parent.mkdir(parents=True, exist_ok=True)

        with open(output_path, "w", encoding="utf-8") as file:
            yaml.safe_dump(
                updated_yaml, file, sort_keys=False, allow_unicode=True
            )

    return updated_yaml