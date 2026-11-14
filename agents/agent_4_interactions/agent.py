import copy
import json
from pathlib import Path

import yaml
from dotenv import load_dotenv
from openai import OpenAI


load_dotenv()
client = OpenAI()


INTERACTION_TEMPLATE = {
    "surrounding_agent_id": None,
    "type": None,
    "yielding_agent": None,
    "priority_agent": None,
    "leader_agent": None,
    "follower_agent": None,
    "ego_action": None,
    "surrounding_action": None,
    "collision_risk": None,
}

BEHAVIOR_TEMPLATE = {
    "name": None,
    "parameters": {},
}

SURROUNDING_BEHAVIOR_TEMPLATE = {
    "agent_id": None,
    "name": None,
    "parameters": {},
}


def validate_keys(template, generated, path):
    if not isinstance(generated, dict):
        raise ValueError(f"{path} must be a dictionary")

    if set(generated) != set(template):
        missing = set(template) - set(generated)
        extra = set(generated) - set(template)
        raise ValueError(
            f"{path}: missing keys {missing}, extra keys {extra}"
        )


def validate_output(generated, current_yaml):
    if not isinstance(generated, dict):
        raise ValueError("LLM output must be a dictionary")

    if set(generated) != {"interactions", "behaviors"}:
        raise ValueError(
            "LLM must return only interactions and behaviors"
        )

    interactions = generated["interactions"]
    behaviors = generated["behaviors"]

    if not isinstance(interactions, list):
        raise ValueError("interactions must be a list")

    known_ids = {
        str(agent["id"])
        for agent in current_yaml.get("surrounding_agents", [])
        if isinstance(agent, dict) and agent.get("id") is not None
    }

    # Agents kept with id null (e.g. a pedestrian "#200") may be referred to
    # by the dataset's own number.
    known_ids |= {
        str(agent["agent_number"])
        for agent in current_yaml.get("surrounding_agents", [])
        if isinstance(agent, dict)
        and agent.get("id") is None
        and agent.get("agent_number") is not None
    }

    for index, interaction in enumerate(interactions):
        validate_keys(
            INTERACTION_TEMPLATE,
            interaction,
            f"interactions[{index}]",
        )

        agent_id = interaction["surrounding_agent_id"]

        if agent_id is not None and str(agent_id) not in known_ids:
            raise ValueError(
                f"Unknown surrounding agent ID: {agent_id}"
            )

    if not isinstance(behaviors, dict):
        raise ValueError("behaviors must be a dictionary")

    validate_keys(
        {"ego": None, "surrounding_agents": None},
        behaviors,
        "behaviors",
    )

    validate_keys(
        BEHAVIOR_TEMPLATE,
        behaviors["ego"],
        "behaviors.ego",
    )

    if not isinstance(behaviors["ego"]["parameters"], dict):
        raise ValueError(
            "behaviors.ego.parameters must be a dictionary"
        )

    if not isinstance(behaviors["surrounding_agents"], list):
        raise ValueError(
            "behaviors.surrounding_agents must be a list"
        )

    for index, behavior in enumerate(
        behaviors["surrounding_agents"]
    ):
        validate_keys(
            SURROUNDING_BEHAVIOR_TEMPLATE,
            behavior,
            f"behaviors.surrounding_agents[{index}]",
        )

        if not isinstance(behavior["parameters"], dict):
            raise ValueError(
                "Behavior parameters must be a dictionary"
            )

        agent_id = behavior["agent_id"]

        if agent_id is not None and str(agent_id) not in known_ids:
            raise ValueError(
                f"Unknown behavior agent ID: {agent_id}"
            )


def run_agent_4(json_data, yaml_path, output_path=None):
    """
    Extract interactions and supported behaviors from int_q/int_a.
    Preserve all other sections of the existing YAML.
    """

    skill_path = Path(__file__).with_name("SKILL.md")
    skill = skill_path.read_text(encoding="utf-8")

    int_q = json_data.get("int_q", [])
    int_a = json_data.get("int_a", [])

    if not isinstance(int_q, list) or not isinstance(int_a, list):
        raise ValueError("int_q and int_a must be lists")

    if len(int_q) != len(int_a):
        raise ValueError("int_q and int_a lengths differ")

    qa_pairs = [
        {"question": q, "answer": a}
        for q, a in zip(int_q, int_a)
    ]

    yaml_path = Path(yaml_path)

    with open(yaml_path, "r", encoding="utf-8") as file:
        current_yaml = yaml.safe_load(file)

    if not isinstance(current_yaml, dict):
        raise ValueError("Existing YAML must be a dictionary")

    for section in ("interactions", "behaviors"):
        if section not in current_yaml:
            raise ValueError(f"Missing YAML section: {section}")

    input_data = {
        "interaction_question_answer_pairs": qa_pairs,
        "scenario": current_yaml.get("scenario", {}),
        "ego": current_yaml.get("ego", {}),
        "surrounding_agents": current_yaml.get(
            "surrounding_agents", []
        ),
        "environment": current_yaml.get("environment", {}),
        "required_output_structure": {
            "interactions": [INTERACTION_TEMPLATE],
            "behaviors": {
                "ego": BEHAVIOR_TEMPLATE,
                "surrounding_agents": [
                    SURROUNDING_BEHAVIOR_TEMPLATE
                ],
            },
        },
    }

    # Technical output requirements belong in Python,
    # while SKILL.md contains the guiding questions.
    output_instructions = """
Analyze the interaction question-answer pairs using the
guiding questions above.

Return exactly one valid YAML document.

The document must contain only these two top-level keys:
interactions
behaviors

Requirements:
- Use exactly the structure given in required_output_structure.
- interactions is a list with one entry per interaction.
  Return interactions: [] if no interaction is described.
- behaviors.ego has the fields name and parameters.
- behaviors.surrounding_agents is a list with one entry per
  surrounding agent, each with agent_id, name and parameters.
- Set surrounding_agent_id and agent_id only to IDs that exist
  in the surrounding_agents list of the input.
- parameters must always be a dictionary (use {} if none).
- Use null for anything not stated in the Q&A.
- Do not add or remove fields.
- Do not include Markdown formatting, code fences,
  bullet points, explanations, or any other text.
"""

    response = client.responses.create(
        model="gpt-6-luna",
        instructions=skill + "\n\n" + output_instructions,
        input=json.dumps(input_data, indent=2),
    )

    if response.status != "completed":
        raise ValueError(
            f"LLM response status: {response.status}"
        )

    result_text = response.output_text.strip()

    if not result_text:
        raise ValueError("LLM returned empty output")

    if result_text.startswith("```"):
        lines = result_text.splitlines()
        if len(lines) < 3 or lines[-1].strip() != "```":
            raise ValueError("Incomplete YAML code block")
        result_text = "\n".join(lines[1:-1]).strip()

    try:
        generated = yaml.safe_load(result_text)
    except yaml.YAMLError as error:
        raise ValueError(
            f"Invalid YAML returned by LLM: {error}\n"
            f"First 300 characters of output:\n{result_text[:300]}"
        ) from error

    validate_output(generated, current_yaml)

    updated_yaml = copy.deepcopy(current_yaml)
    updated_yaml["interactions"] = generated["interactions"]
    updated_yaml["behaviors"] = generated["behaviors"]

    if output_path is not None:
        output_path = Path(output_path)
        output_path.parent.mkdir(
            parents=True, exist_ok=True
        )

        with open(output_path, "w", encoding="utf-8") as file:
            yaml.safe_dump(
                updated_yaml,
                file,
                sort_keys=False,
                allow_unicode=True,
            )

    return updated_yaml