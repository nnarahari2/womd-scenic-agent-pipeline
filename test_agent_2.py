
import json
from pathlib import Path

import yaml

from agents.agent_2_ego.agent import run_agent_2


def main():
    json_dir = Path("selected_50")
    yaml_dir = Path("output/yaml")

    json_files = sorted(json_dir.glob("*.json"))

    if not json_files:
        raise FileNotFoundError("No JSON files found in selected_50")

    json_path = json_files[0]
    yaml_path = yaml_dir / f"{json_path.stem}.yaml"

    if not yaml_path.exists():
        raise FileNotFoundError(
            f"Agent 1 YAML not found: {yaml_path}"
        )

    with open(json_path, "r", encoding="utf-8") as file:
        json_data = json.load(file)

    print(f"Testing Agent 2 with: {json_path.name}")

    print("\nEGO Q&A:")
    for question, answer in zip(
        json_data.get("ego_q", []),
        json_data.get("ego_a", [])
    ):
        print(f"Q: {question}")
        print(f"A: {answer}")

    # Save to a separate file to protect Agent 1's output.
    output_path = Path("output/test_agent_2.yaml")

    updated_yaml = run_agent_2(
        json_data=json_data,
        yaml_path=yaml_path,
        output_path=output_path
    )

    print("\nVALIDATED EGO:")
    print(
        yaml.safe_dump(
            updated_yaml["ego"],
            sort_keys=False,
            allow_unicode=True
        )
    )

    print("Agent 2 completed successfully!")
    print(f"Saved YAML to: {output_path}")


if __name__ == "__main__":
    main()
