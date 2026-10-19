import json
from pathlib import Path

import yaml
from dotenv import load_dotenv
from openai import OpenAI


load_dotenv()
client = OpenAI()


def validate_environment(template_env, generated_env, path="environment"):
    """
    Check that the LLM follows the YAML template structure.
    This does not decide what values the LLM should extract.
    """

    if not isinstance(generated_env, dict):
        raise ValueError(f"{path} must be a dictionary")

    expected_keys = set(template_env.keys())
    generated_keys = set(generated_env.keys())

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

    for key, expected_value in template_env.items():
        value = generated_env[key]
        field_path = f"{path}.{key}"

        if isinstance(expected_value, dict):
            validate_environment(
                expected_value,
                value,
                field_path
            )

        elif isinstance(value, (dict, list)):
            raise ValueError(
                f"{field_path} must be a single value or null"
            )


def run_agent_1(json_data, yaml_path, output_path=None):
    """
    Use the LLM and SKILL.md to extract environment
    information and update the YAML environment section.
    """

    # 1. Read SKILL.md
    skill_path = Path(__file__).with_name("SKILL.md")

    with open(skill_path, "r", encoding="utf-8") as file:
        skill = file.read()

    # 2. Extract environment questions and answers
    env_q = json_data.get("env_q", [])
    env_a = json_data.get("env_a", [])

    if not isinstance(env_q, list) or not isinstance(env_a, list):
        raise ValueError("env_q and env_a must be lists")

    if len(env_q) != len(env_a):
        raise ValueError(
            "env_q and env_a have different numbers of entries"
        )

    qa_pairs = [
        {
            "question": question,
            "answer": answer
        }
        for question, answer in zip(env_q, env_a)
    ]

    # 3. Read current YAML template
    yaml_path = Path(yaml_path)

    with open(yaml_path, "r", encoding="utf-8") as file:
        current_yaml = yaml.safe_load(file)

    if not isinstance(current_yaml, dict):
        raise ValueError(
            "The YAML template must be a dictionary"
        )

    if "environment" not in current_yaml:
        raise ValueError(
            "YAML template has no environment section"
        )

    # 4. Prepare information for the LLM
    input_data = {
        "environment_question_answer_pairs": qa_pairs,
        "current_yaml": current_yaml
    }

    # Technical output requirements belong in Python,
    # while SKILL.md contains the guiding questions.
    output_instructions = """
Analyze the environment question-answer pairs using the
guiding questions above.

Return exactly one valid YAML document.

The document must contain only this top-level key:
environment

Requirements:
- Use exactly the same fields and nesting as the environment
  section in current_yaml.
- Do not add or remove fields.
- Use null for anything not stated in the Q&A.
- Keep numeric values numeric (no units in the value).
- Use true, false, or null for presence fields.
- Do not include Markdown formatting, code fences,
  bullet points, explanations, or any other text.
"""

    # 5. Call the LLM using SKILL.md instructions
    response = client.responses.create(
        model="gpt-6-luna",
        instructions=skill + "\n\n" + output_instructions,
        input=json.dumps(input_data, indent=2)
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
        raise ValueError(
            f"LLM returned invalid YAML: {error}\n"
            f"First 300 characters of output:\n{result_text[:300]}"
        ) from error

    if not isinstance(generated_yaml, dict):
        raise ValueError(
            "LLM did not return a YAML dictionary"
        )

    if "environment" not in generated_yaml:
        raise ValueError(
            "LLM output has no environment section"
        )

    # 8. Validate YAML structure only
    validate_environment(
        current_yaml["environment"],
        generated_yaml["environment"]
    )

    # 9. Update only the environment section
    current_yaml["environment"] = generated_yaml["environment"]

    # 10. Save updated YAML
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