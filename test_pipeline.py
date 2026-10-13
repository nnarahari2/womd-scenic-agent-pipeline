import json
import yaml
from pathlib import Path

from agents.agent_1_environment.agent import run_agent_1
from agents.agent_2_ego.agent import run_agent_2
from agents.agent_4_interactions.agent import run_agent_4

# CHANGE this to the folder containing your 50 JSON files
JSON_DIR = Path("extractions/json")

# Original YAMLs are used only as a source of scenario metadata.
YAML_DIR = Path("output/yaml")

# Keep test results separate from existing YAMLs.
OUTPUT_DIR = Path("output/pipeline_test")
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)


def test_pipeline(json_path, yaml_path):
    print(f"\nProcessing: {json_path.name}")

    with open(json_path, "r") as f:
        json_data = json.load(f)

    with open(yaml_path, "r") as f:
        existing_yaml = yaml.safe_load(f)

    # Start with metadata and the empty YAML structure.
    # Do not reuse previously extracted agent results.
    template_path = Path("templates/scenario_template.yaml")

    with open(template_path, "r") as f:
        fresh_yaml = yaml.safe_load(f)

    fresh_yaml["scenario"] = existing_yaml["scenario"]

    # Preserve source Q&A if present in the original YAML.
    fresh_yaml["source"] = existing_yaml.get(
        "source", fresh_yaml["source"]
    )

    test_yaml_path = OUTPUT_DIR / yaml_path.name

    with open(test_yaml_path, "w") as f:
        yaml.safe_dump(fresh_yaml, f, sort_keys=False)

    print("Running Agent 1...")
    run_agent_1(
        json_data,
        test_yaml_path,
        output_path=test_yaml_path,
    )

    print("Running Agent 2...")
    run_agent_2(
        json_data,
        test_yaml_path,
        output_path=test_yaml_path,
    )

    print("Skipping Agent 3 (not merged).")

    with open(test_yaml_path, "r") as f:
        current_yaml = yaml.safe_load(f)

    if current_yaml.get("surrounding_agents"):
        print("Running Agent 4...")
        run_agent_4(
            json_data,
            test_yaml_path,
            output_path=test_yaml_path,
        )
    else:
        print(
            "Skipping Agent 4: surrounding-agent "
            "data unavailable until Agent 3 is merged."
        )

    with open(test_yaml_path, "r") as f:
        final_yaml = yaml.safe_load(f)

    print(f"Completed: {test_yaml_path.name}")
    return final_yaml


def main():
    json_files = sorted(JSON_DIR.glob("*.json"))

    print(f"Found {len(json_files)} JSON files")

    # Test one scenario first.
    for json_path in json_files[:1]:
        yaml_path = YAML_DIR / f"{json_path.stem}.yaml"

        if not yaml_path.exists():
            print(f"Missing YAML: {yaml_path.name}")
            continue

        try:
            test_pipeline(json_path, yaml_path)
        except Exception as e:
            print(f"FAILED: {json_path.name}: {e}")


if __name__ == "__main__":
    main()
