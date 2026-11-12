import argparse
import json
import shutil
import sys
from pathlib import Path

import yaml

from extractions.direct_extraction import extract_metadata
from agents.agent_1_environment.agent import run_agent_1
from agents.agent_2_ego.agent import run_agent_2
from agents.agent_3_surroundings.agent import run_agent_3
from agents.agent_4_interactions.agent import run_agent_4
from verify_output import write_report
from to_spec import convert_file


# Define input, output, and template directories.
JSON_DIR = Path("selected_50")
OUTPUT_DIR = Path("output/yaml")
SPEC_DIR = Path("output/spec")
REPORT_DIR = Path("output/verification")

# Scenic stage (the old Waymo-to-CARLA pipeline) lives in this folder.
# Scenic files are written inside it so `from scenic_lib.behaviors import *`
# resolves the same way it did in the verified runs.
SCENIC_STAGE_DIR = Path("scenic_stage")
SCENIC_OUT_DIR = SCENIC_STAGE_DIR / "test_outputs"
TEMPLATE_PATH = Path("templates/scenario_template.yaml")


# Define the order in which agents run.
AGENTS = [
    ("Agent 1 - Environment", run_agent_1),
    ("Agent 2 - Ego", run_agent_2),
    ("Agent 3 - Surroundings", run_agent_3),
    ("Agent 4 - Interactions and Behaviors", run_agent_4),
]


def initialize_yaml(json_path, yaml_path):
    # Create a fresh YAML file from the template.
    yaml_path.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(TEMPLATE_PATH, yaml_path)

    # Extract scenario metadata directly from the JSON.
    extract_metadata(json_path, yaml_path)

    # Read the original JSON and initialized YAML.
    with open(json_path, "r", encoding="utf-8") as file:
        json_data = json.load(file)

    with open(yaml_path, "r", encoding="utf-8") as file:
        yaml_data = yaml.safe_load(file)

    # Copy the original question-answer pairs into the YAML.
    source = yaml_data.setdefault("source", {})

    for key in (
        "env_q", "env_a",
        "ego_q", "ego_a",
        "sur_q", "sur_a",
        "int_q", "int_a",
    ):
        source[key] = json_data.get(key, [])

    # Save the initialized YAML.
    with open(yaml_path, "w", encoding="utf-8") as file:
        yaml.safe_dump(
            yaml_data,
            file,
            sort_keys=False,
            allow_unicode=True,
        )

    return json_data


def run_scenic_stage(yaml_path, make_scenic):
    """
    YAML -> spec -> Scenic. Problems here never fail the scenario itself
    (the YAML is already saved). Returns (spec_status, scenic_status) where
    each is "ok", "skipped" or "failed", or None if that step did not run.
    """
    # Step 1: spec (no LLM call).
    try:
        spec_path, notes = convert_file(yaml_path, SPEC_DIR)
    except Exception as error:
        print(f"  (spec failed: {error})")
        return "failed", None

    if spec_path is None:
        print(f"  Spec: {notes[0]}")
        return "skipped", None

    print(f"  Spec: {spec_path}")
    for note in notes:
        print(f"    - {note}")

    if not make_scenic:
        return "ok", None

    # Step 2: Scenic (one LLM call).
    try:
        sys.path.insert(0, str(SCENIC_STAGE_DIR / "pipeline"))
        from translate import translate_file

        scenic_path = translate_file(
            spec_path,
            SCENIC_OUT_DIR / f"{yaml_path.stem}.scenic",
        )
        print(f"  Scenic: {scenic_path}")
        return "ok", "ok"
    except Exception as error:
        print(f"  (scenic not written: {error})")
        return "ok", "failed"


def run_pipeline(json_path, make_scenic=True, skip_done=False):
    # Define the YAML output file for this JSON.
    yaml_path = OUTPUT_DIR / f"{json_path.stem}.yaml"

    print(f"\nProcessing: {json_path.name}")

    # With --skip-done: the verification report is only written after all four
    # agents succeed, so its existence means the agents already finished.
    if skip_done and (REPORT_DIR / f"{json_path.stem}.md").exists():
        scenic_path = SCENIC_OUT_DIR / f"{yaml_path.stem}.scenic"
        if scenic_path.exists() or not make_scenic:
            print("  Already done, skipping")
            return None, None
        print("  Agents already done, retrying spec and Scenic only")
        return run_scenic_stage(yaml_path, make_scenic)

    # Initialize the YAML and load the JSON.
    json_data = initialize_yaml(json_path, yaml_path)

    # Run each agent sequentially on the same YAML.
    for name, agent_function in AGENTS:
        print(f"  Running {name}...")

        # Read the YAML before the agent runs.
        with open(yaml_path, "r", encoding="utf-8") as file:
            before = yaml.safe_load(file)

        # Run the agent and update the YAML.
        agent_function(
            json_data,
            yaml_path,
            output_path=yaml_path,
        )

        # Read the YAML after the agent runs.
        with open(yaml_path, "r", encoding="utf-8") as file:
            after = yaml.safe_load(file)

        # Check that the YAML is valid.
        if not isinstance(after, dict):
            raise ValueError(f"{name} produced invalid YAML")

        # Identify which YAML sections the agent may update.
        allowed_sections = {
            "Agent 1 - Environment": {"environment"},
            "Agent 2 - Ego": {"ego"},
            "Agent 3 - Surroundings": {"surrounding_agents"},
            "Agent 4 - Interactions and Behaviors": {
                "interactions", "behaviors"
            },
        }[name]

        # Check that all other YAML sections remain unchanged.
        for key in before:
            if key not in allowed_sections and before[key] != after.get(key):
                raise ValueError(
                    f"{name} unexpectedly modified '{key}'"
                )

        print(f"  Completed {name}")

    print(f"  SUCCESS: {yaml_path}")

    # Write a side-by-side report of source Q&A and extracted values.
    # A report problem should never fail the scenario itself.
    try:
        report_path = write_report(yaml_path)
        print(f"  Report: {report_path}")
    except Exception as error:
        print(f"  (report not written: {error})")

    # Convert the YAML to a spec and (optionally) Scenic code.
    return run_scenic_stage(yaml_path, make_scenic)


def main():
    # Define command-line options.
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--limit",
        type=int,
        default=1,
        help="Number of JSON scenarios to process (default: 1)",
    )
    parser.add_argument(
        "--all",
        action="store_true",
        help="Process every JSON file in selected_50/",
    )
    parser.add_argument(
        "--no-scenic",
        action="store_true",
        help="Stop after the spec step (no Scenic translation, no extra LLM call)",
    )
    parser.add_argument(
        "--skip-done",
        action="store_true",
        help="Skip scenarios whose agents already finished; only retry missing spec/Scenic steps",
    )
    args = parser.parse_args()

    # Find all JSON scenario files.
    json_files = sorted(JSON_DIR.glob("*.json"))

    if not json_files:
        raise FileNotFoundError(
            f"No JSON files found in {JSON_DIR}"
        )

    # Limit the number of scenarios unless --all is specified.
    if not args.all:
        json_files = json_files[:args.limit]

    successes = 0
    failures = []
    spec_counts = {"ok": 0, "skipped": 0, "failed": 0}
    scenic_counts = {"ok": 0, "failed": 0}

    print(f"Processing {len(json_files)} scenarios")

    # Process each JSON through all four agents.
    for json_path in json_files:
        try:
            spec_status, scenic_status = run_pipeline(
                json_path,
                make_scenic=not args.no_scenic,
                skip_done=args.skip_done,
            )
            successes += 1
            if spec_status:
                spec_counts[spec_status] += 1
            if scenic_status:
                scenic_counts[scenic_status] += 1
        except Exception as error:
            failures.append((json_path.name, str(error)))
            print(f"  FAILED: {error}")

    # Display the final results.
    print("\n========== PIPELINE SUMMARY ==========")
    print(f"Successful: {successes}")
    print(f"Failed: {len(failures)}")
    print(
        f"Specs: {spec_counts['ok']} written, "
        f"{spec_counts['skipped']} skipped, {spec_counts['failed']} failed"
    )
    if not args.no_scenic:
        print(
            f"Scenic: {scenic_counts['ok']} written, "
            f"{scenic_counts['failed']} failed"
        )

    for filename, error in failures:
        print(f"  {filename}: {error}")

    print("======================================")


if __name__ == "__main__":
    main()
