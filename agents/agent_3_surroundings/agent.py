import copy
import json
from pathlib import Path

import yaml
from dotenv import load_dotenv
from openai import OpenAI


load_dotenv()
client = OpenAI()


# Structure of one surrounding-agent entry.
# The main YAML template contains surrounding_agents: [],
# so each entry's structure is defined here.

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
        "traffic_light": {
            "present": None,
            "state": None,
            "distance_m": None,
        },
        "stop_sign": {
            "present": None,
        },
    },
    "road_features": {
        "crosswalk": {
            "present": None,
            "distance_m": None,
        },
        "speed_bump": {
            "present": None,
            "distance_m": None,
        },
    },
}


# Allowed categorical values.
# None is permitted for missing information.

ALLOWED_VALUES = {
    "type": {
        "vehicle",
        "pedestrian",
        "cyclist",
    },
    "motion": {
        "stationary",
        "accelerating",
        "decelerating",
        "constant_speed",
    },
    "maneuver": {
        "straight",
        "left_turn",
        "right_turn",
        "u_turn",
    },
    "lane.relationship_to_ego_lane": {
        "same",
        "adjacent",
        "opposite",
        "cross",
    },
    "intersection_state": {
        "approaching",
        "entering",
        "inside",
        "exiting",
        "past",
    },
    "position_relative_to_intersection.side": {
        "same_side_as_ego",
        "opposite_side",
        "left_of_intersection",
        "right_of_intersection",
    },
    "heading.relative_to_intersection": {
        "toward",
        "away",
        "parallel",
    },
    "heading.relative_to_ego": {
        "same_direction",
        "opposite_direction",
        "left",
        "right",
    },
    "traffic_controls.traffic_light.state": {
        "red",
        "yellow",
        "green",
    },
}


# Current project scope: up to three surrounding agents.
# Increase only if the dataset and project scope require it.

MAX_SURROUNDING_AGENTS = 3


def validate_structure(template, generated, path):
    """
    Verify that a generated entry follows the exact
    surrounding-agent template structure.
    """

    if not isinstance(generated, dict):
        raise ValueError(f"{path} must be a dictionary")

    extra_keys = set(generated) - set(template)
    missing_keys = set(template) - set(generated)

    if extra_keys:
        raise ValueError(
            f"Unexpected fields in {path}: {sorted(extra_keys)}"
        )

    if missing_keys:
        raise ValueError(
            f"Missing fields in {path}: {sorted(missing_keys)}"
        )

    for key, expected in template.items():
        value = generated[key]
        field_path = f"{path}.{key}"

        if isinstance(expected, dict):
            validate_structure(expected, value, field_path)

        elif isinstance(value, (dict, list)):
            raise ValueError(
                f"{field_path} must be a single value or null"
            )


def get_nested(entry, dotted_key):
    """
    Retrieve a nested YAML value using a dotted field path.
    """

    value = entry

    for part in dotted_key.split("."):
        value = value[part]

    return value


def validate_values(entry, path):
    """
    Validate categorical values, numerical fields,
    integer fields, and booleans.
    """

    # Validate categorical values.
    for dotted_key, allowed in ALLOWED_VALUES.items():
        value = get_nested(entry, dotted_key)

        if value is not None and value not in allowed:
            raise ValueError(
                f"{path}.{dotted_key} has invalid value "
                f"{value!r}. Allowed: {sorted(allowed)} or null"
            )

    # Validate individual field types.
    def walk(node, node_path):
        for key, value in node.items():
            field_path = f"{node_path}.{key}"

            if isinstance(value, dict):
                walk(value, field_path)
                continue

            if value is None:
                continue

            if key.endswith("_m") or key == "speed_mps":
                if (
                    isinstance(value, bool)
                    or not isinstance(value, (int, float))
                ):
                    raise ValueError(
                        f"{field_path} must be numeric or null"
                    )

            elif key in (
                "agent_number",
                "index_from_left",
                "index_from_right",
            ):
                if (
                    isinstance(value, bool)
                    or not isinstance(value, int)
                ):
                    raise ValueError(
                        f"{field_path} must be an integer or null"
                    )

            elif key == "present":
                if not isinstance(value, bool):
                    raise ValueError(
                        f"{field_path} must be true, false or null"
                    )

    walk(entry, path)


def validate_surrounding_agents(
    generated_list,
    current_yaml,
):
    """
    Validate the surrounding_agents list before
    inserting it into the scenario YAML.
    """

    if not isinstance(generated_list, list):
        raise ValueError(
            "surrounding_agents must be a list"
        )

    if len(generated_list) > MAX_SURROUNDING_AGENTS:
        raise ValueError(
            f"Found {len(generated_list)} surrounding agents; "
            f"maximum allowed is {MAX_SURROUNDING_AGENTS}"
        )

    ego_id = current_yaml.get("scenario", {}).get("ego_id")

    seen_numbers = set()
    seen_ids = set()

    for index, entry in enumerate(generated_list):
        path = f"surrounding_agents[{index}]"

        # Check the structure.
        validate_structure(
            AGENT_ENTRY_TEMPLATE,
            entry,
            path,
        )

        # Check values and types.
        validate_values(entry, path)

        agent_number = entry["agent_number"]

        if agent_number is None:
            raise ValueError(
                f"{path}.agent_number must not be null"
            )

        if agent_number < 0:
            raise ValueError(
                f"{path}.agent_number cannot be negative"
            )

        if agent_number in seen_numbers:
            raise ValueError(
                f"Duplicate agent_number {agent_number}"
            )

        seen_numbers.add(agent_number)

        # IDs are assigned deterministically by Python.
        # The LLM must leave them null.
        agent_id = entry["id"]

        if agent_id is not None:
            raise ValueError(
                f"{path}.id must be null before ID mapping"
            )


def fill_agent_ids(
    surrounding_agents,
    current_yaml,
):
    """
    Assign actual WOMD agent IDs using
    scenario.related_agent_ids.

    Assumed mapping:
        agent #0 -> related_agent_ids[0]
        agent #1 -> related_agent_ids[1]

    This indexing convention must be verified
    against the dataset before batch processing.
    """

    scenario = current_yaml.get("scenario", {})

    related_ids = (
        scenario.get("related_agent_ids") or []
    )

    ego_id = scenario.get("ego_id")

    if not isinstance(related_ids, list):
        raise ValueError(
            "scenario.related_agent_ids must be a list"
        )

    if surrounding_agents and not related_ids:
        raise ValueError(
            "scenario.related_agent_ids is empty"
        )

    used_ids = set()

    for entry in surrounding_agents:
        number = entry["agent_number"]

        if (
            not isinstance(number, int)
            or isinstance(number, bool)
        ):
            raise ValueError(
                "agent_number must be an integer"
            )

        if number < 0 or number >= len(related_ids):
            entry["id"] = None
            print(f"  kept surrounding agent #{number} with id null: not in related_agent_ids")
            continue

        mapped_id = related_ids[number]

        if mapped_id is None:
            raise ValueError(
                f"No ID available for agent_number {number}"
            )

        if str(mapped_id) == str(ego_id):
            raise ValueError(
                f"Agent #{number} maps to the ego vehicle"
            )

        if str(mapped_id) in used_ids:
            raise ValueError(
                f"Duplicate surrounding agent ID: {mapped_id}"
            )

        used_ids.add(str(mapped_id))

        entry["id"] = mapped_id


def run_agent_3(
    json_data,
    yaml_path,
    output_path=None,
):
    """
    Extract surrounding-agent information using
    the question-based SKILL.md and the LLM.

    Update only the surrounding_agents section
    of the existing scenario YAML.
    """

    # 1. Read Agent 3's SKILL.md.
    skill_path = Path(__file__).with_name(
        "SKILL.md"
    )

    with open(
        skill_path,
        "r",
        encoding="utf-8",
    ) as file:
        skill = file.read()

    # 2. Extract surrounding-agent Q&A.
    sur_q = json_data.get("sur_q", [])
    sur_a = json_data.get("sur_a", [])

    if (
        not isinstance(sur_q, list)
        or not isinstance(sur_a, list)
    ):
        raise ValueError(
            "sur_q and sur_a must be lists"
        )

    if len(sur_q) != len(sur_a):
        raise ValueError(
            "sur_q and sur_a have different "
            "numbers of entries"
        )

    qa_pairs = [
        {
            "question": question,
            "answer": answer,
        }
        for question, answer in zip(sur_q, sur_a)
    ]

    # 3. Read the existing YAML.
    yaml_path = Path(yaml_path)

    with open(
        yaml_path,
        "r",
        encoding="utf-8",
    ) as file:
        current_yaml = yaml.safe_load(file)

    if not isinstance(current_yaml, dict):
        raise ValueError(
            "The YAML must be a dictionary"
        )

    if "surrounding_agents" not in current_yaml:
        raise ValueError(
            "YAML has no surrounding_agents section"
        )

    if "scenario" not in current_yaml:
        raise ValueError(
            "YAML has no scenario section"
        )

    # 4. Prepare the LLM input.
    input_data = {
        "surrounding_question_answer_pairs": qa_pairs,
        "agent_entry_template": AGENT_ENTRY_TEMPLATE,
        "allowed_values": {
            field: sorted(values)
            for field, values in ALLOWED_VALUES.items()
        },
        "current_yaml": current_yaml,
    }

    # Technical requirements belong in Python,
    # while SKILL.md contains guiding questions.
    output_instructions = """
Analyze the surrounding-agent question-answer pairs
using the guiding questions in SKILL.md.

Return exactly one valid YAML document.

The document must contain only this top-level key:
surrounding_agents

Requirements:
- Create one entry per distinct surrounding agent.
- Use exactly the fields in agent_entry_template.
- Include every required nested field.
- Do not introduce additional fields.
- Use null for missing or unsupported values.
- For every field listed in allowed_values, use exactly one of the
  listed strings, spelled exactly as shown (with underscores), or null.
- If the Q&A wording does not clearly match one of the listed values,
  use null. Do not invent, paraphrase or combine values.
- maneuver describes only the turn type (straight, left_turn,
  right_turn, u_turn). Whether the vehicle is leaving or entering
  the intersection belongs in intersection_state, not maneuver.
- Keep numeric values numeric.
- Use true, false, or null for presence fields.
- Set each agent's id to null.
- Use the agent_number stated in the Q&A.
- Sort entries by agent_number.
- Return surrounding_agents: [] when no agents exist.
- Do not include Markdown code fences.
- Do not include explanations or additional text.
"""

    # 5. Call the LLM.
    response = client.responses.create(
        model="gpt-6-luna",
        instructions=(
            skill + "\n\n" + output_instructions
        ),
        input=json.dumps(
            input_data,
            indent=2,
        ),
    )

    if response.status != "completed":
        raise ValueError(
            "LLM response incomplete. "
            f"Status: {response.status}. "
            f"Details: {response.incomplete_details}"
        )

    result_text = response.output_text.strip()

    if not result_text:
        raise ValueError(
            "LLM returned empty output"
        )

    # 6. Remove Markdown code fences if present.
    if result_text.startswith("```"):
        lines = result_text.splitlines()

        if (
            len(lines) < 3
            or lines[-1].strip() != "```"
        ):
            raise ValueError(
                "Incomplete YAML code block"
            )

        result_text = "\n".join(
            lines[1:-1]
        ).strip()

    # 7. Parse the generated YAML.
    try:
        generated_yaml = yaml.safe_load(
            result_text
        )

    except yaml.YAMLError as error:
        raise ValueError(
            f"LLM returned invalid YAML: {error}"
        ) from error

    if not isinstance(generated_yaml, dict):
        raise ValueError(
            "LLM did not return a YAML dictionary"
        )

    # The LLM may generate only its assigned section.
    expected_keys = {"surrounding_agents"}

    if set(generated_yaml) != expected_keys:
        raise ValueError(
            "Agent 3 must return only "
            "the surrounding_agents section. "
            f"Received keys: {list(generated_yaml)}"
        )

    # 8. Validate the generated entries.
    surrounding_agents = generated_yaml[
        "surrounding_agents"
    ]

    validate_surrounding_agents(
        surrounding_agents,
        current_yaml,
    )

    # 9. Assign actual agent IDs.
    fill_agent_ids(
        surrounding_agents,
        current_yaml,
    )

    # Sort entries by agent_number.
    surrounding_agents.sort(
        key=lambda agent: agent["agent_number"]
    )

    # 10. Preserve every other YAML section.
    updated_yaml = copy.deepcopy(
        current_yaml
    )

    updated_yaml[
        "surrounding_agents"
    ] = surrounding_agents

    # 11. Save the updated YAML.
    if output_path is not None:
        output_path = Path(output_path)

        output_path.parent.mkdir(
            parents=True,
            exist_ok=True,
        )

        with open(
            output_path,
            "w",
            encoding="utf-8",
        ) as file:
            yaml.safe_dump(
                updated_yaml,
                file,
                sort_keys=False,
                allow_unicode=True,
            )

    return updated_yaml