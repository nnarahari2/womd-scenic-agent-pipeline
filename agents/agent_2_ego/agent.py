import json
from pathlib import Path

import yaml
from dotenv import load_dotenv
from openai import OpenAI

load_dotenv()
client = OpenAI()


def validate_ego(template_ego, generated_ego, path="ego"):
    """Validate YAML structure without hardcoding extraction rules."""

    if not isinstance(generated_ego, dict):
        raise ValueError(f"{path} must be a dictionary")

    expected_keys = set(template_ego.keys())
    generated_keys = set(generated_ego.keys())

    extra_keys = generated_keys - expected_keys
    missing_keys = expected_keys - generated_keys

    if extra_keys:
        raise ValueError(
            f"Unexpected fields in {path}: {sorted(extra_keys)}"
        )

    if missing_keys:
        raise ValueError(
            f"Missing fields in {path}: {sorted(missing_keys)}"
        )

    for key, expected_value in template_ego.items():
        value = generated_ego[key]
        field_path = f"{path}.{key}"

        if isinstance(expected_value, dict):
            validate_ego(expected_value, value, field_path)

        elif isinstance(value, (dict, list)):
            raise ValueError(
                f"{field_path} must be a single value or null"
            )


def run_agent_2(json_data, yaml_path, output_path=None):
    """Extract ego information and update only the ego YAML section."""

    skill_path = Path(__file__).with_name("SKILL.md")

    with open(skill_path, "r", encoding="utf-8") as file:
        skill = file.read()

    ego_q = json_data.get("ego_q", [])
    ego_a = json_data.get("ego_a", [])

    if not isinstance(ego_q, list) or not isinstance(ego_a, list):
        raise ValueError("ego_q and ego_a must be lists")

    if len(ego_q) != len(ego_a):
        raise ValueError(
            "ego_q and ego_a have different numbers of entries"
        )

    qa_pairs = [
        {"question": question, "answer": answer}
        for question, answer in zip(ego_q, ego_a)
    ]

    yaml_path = Path(yaml_path)

    with open(yaml_path, "r", encoding="utf-8") as file:
        current_yaml = yaml.safe_load(file)

    if not isinstance(current_yaml, dict):
        raise ValueError("The YAML must be a dictionary")

    if "ego" not in current_yaml:
        raise ValueError("YAML has no ego section")

    input_data = {
        "ego_question_answer_pairs": qa_pairs,
        "current_yaml": current_yaml
    }

    # Technical output requirements belong in Python,
    # while SKILL.md contains the guiding questions.
    output_instructions = """
Analyze the ego question-answer pairs using the
guiding questions above.

Return exactly one valid YAML document.

The document must contain only this top-level key:
ego

Requirements:
- Use exactly the same fields and nesting as the ego
  section in current_yaml.
- Do not add or remove fields.
- Use null for anything not stated in the Q&A.
- Keep numeric values numeric (no units in the value).
- Use true, false, or null for presence fields.
- Do not include Markdown formatting, code fences,
  bullet points, explanations, or any other text.
"""

    response = client.responses.create(
        model="gpt-6-luna",
        instructions=skill + "\n\n" + output_instructions,
        input=json.dumps(input_data, indent=2)
    )

    if response.status != "completed":
        raise ValueError(
            f"LLM response incomplete. Status: {response.status}. "
            f"Details: {response.incomplete_details}"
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
        generated_yaml = yaml.safe_load(result_text)
    except yaml.YAMLError as error:
        raise ValueError(
            f"LLM returned invalid YAML: {error}\n"
            f"First 300 characters of output:\n{result_text[:300]}"
        ) from error

    if not isinstance(generated_yaml, dict):
        raise ValueError("LLM did not return a YAML dictionary")

    if "ego" not in generated_yaml:
        raise ValueError("LLM output has no ego section")

    validate_ego(
        current_yaml["ego"],
        generated_yaml["ego"]
    )

    # Preserve Agent 1's environment and all other sections.
    current_yaml["ego"] = generated_yaml["ego"]

    if output_path is not None:
        output_path = Path(output_path)
        output_path.parent.mkdir(
            parents=True,
            exist_ok=True
        )

        with open(output_path, "w", encoding="utf-8") as file:
            yaml.safe_dump(
                current_yaml,
                file,
                sort_keys=False,
                allow_unicode=True
            )

    return current_yaml
