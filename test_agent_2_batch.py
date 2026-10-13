
import json
import os
import time
import copy
import tempfile
from pathlib import Path

import yaml

from agents.agent_2_ego.agent import run_agent_2


def validate_structure(original, updated, path="ego"):
    """Check that Agent 2 preserves the existing ego schema."""

    if isinstance(original, dict):
        if not isinstance(updated, dict):
            raise ValueError(f"Invalid structure at {path}")

        if original.keys() != updated.keys():
            raise ValueError(f"YAML fields changed at {path}")

        for key in original:
            validate_structure(
                original[key],
                updated[key],
                f"{path}.{key}"
            )


def main():
    json_dir = Path("selected_50")
    yaml_dir = Path("output/yaml")

    json_files = sorted(json_dir.glob("*.json"))

    if not json_files:
        raise FileNotFoundError(
            "No JSON files found in selected_50"
        )

    if not yaml_dir.exists():
        raise FileNotFoundError(
            "output/yaml does not exist. Run Agent 1 first."
        )

    total = len(json_files)
    successful = 0
    first_attempt_successes = 0
    retry_successes = 0
    failures = []

    print(f"\nStarting Agent 2 batch test: {total} scenarios\n")

    for index, json_path in enumerate(json_files, start=1):

        yaml_path = yaml_dir / f"{json_path.stem}.yaml"

        print(f"[{index}/{total}] {json_path.name}")

        if not yaml_path.exists():
            print("  FAILED: Agent 1 YAML not found")
            failures.append({
                "scenario": json_path.name,
                "error": "Agent 1 YAML not found"
            })
            continue

        try:
            with open(json_path, "r", encoding="utf-8") as file:
                json_data = json.load(file)

            with open(yaml_path, "r", encoding="utf-8") as file:
                original_yaml = yaml.safe_load(file)

            if not isinstance(original_yaml, dict):
                raise ValueError("Original YAML is invalid")

            if not isinstance(original_yaml.get("ego"), dict):
                raise ValueError("Original YAML has no ego section")

        except Exception as error:
            print(f"  FAILED: {error}")
            failures.append({
                "scenario": json_path.name,
                "error": str(error)
            })
            continue

        success = False
        last_error = None

        for attempt in range(1, 4):
            temp_path = None

            try:
                # Create a temporary file.
                # Do not overwrite the original YAML yet.
                with tempfile.NamedTemporaryFile(
                    mode="w",
                    suffix=".yaml",
                    prefix=".agent_2_",
                    dir=yaml_dir,
                    delete=False,
                    encoding="utf-8"
                ) as temp_file:
                    temp_path = Path(temp_file.name)

                # Run Agent 2 using the existing Agent 1 YAML.
                updated_yaml = run_agent_2(
                    json_data=json_data,
                    yaml_path=yaml_path,
                    output_path=temp_path
                )

                if not isinstance(updated_yaml, dict):
                    raise ValueError(
                        "Agent 2 returned invalid YAML"
                    )

                if not isinstance(updated_yaml.get("ego"), dict):
                    raise ValueError(
                        "Agent 2 returned an invalid ego section"
                    )

                # Verify that no top-level sections were added or removed.
                if original_yaml.keys() != updated_yaml.keys():
                    raise ValueError(
                        "Agent 2 changed the YAML sections"
                    )

                # Verify all non-ego sections remain unchanged.
                for section in original_yaml:
                    if section != "ego":
                        if updated_yaml[section] != original_yaml[section]:
                            raise ValueError(
                                f"Agent 2 modified '{section}'"
                            )

                # Verify the ego section follows the existing schema.
                validate_structure(
                    original_yaml["ego"],
                    updated_yaml["ego"]
                )

                # Preserve the original YAML.
                # Replace only the ego section.
                final_yaml = copy.deepcopy(original_yaml)
                final_yaml["ego"] = updated_yaml["ego"]

                # Save the validated result to the temporary file.
                with open(
                    temp_path,
                    "w",
                    encoding="utf-8"
                ) as file:
                    yaml.safe_dump(
                        final_yaml,
                        file,
                        sort_keys=False,
                        allow_unicode=True
                    )

                # Replace the original YAML only after validation.
                os.replace(temp_path, yaml_path)
                temp_path = None

                successful += 1
                success = True

                if attempt == 1:
                    first_attempt_successes += 1
                    print("  SUCCESS: First attempt")
                else:
                    retry_successes += 1
                    print(f"  SUCCESS: Attempt {attempt}")

                break

            except Exception as error:
                last_error = str(error)

                print(
                    f"  Attempt {attempt} failed: {last_error}"
                )

                if attempt < 3:
                    time.sleep(2)

            finally:
                # Only delete temporary files.
                # Never delete the original YAML.
                if temp_path is not None and temp_path.exists():
                    temp_path.unlink()

        if not success:
            failures.append({
                "scenario": json_path.name,
                "error": last_error
            })

            print("  FAILED after 3 attempts")

    print("\n" + "=" * 50)
    print("AGENT 2 BATCH TEST RESULTS")
    print("=" * 50)

    print(f"Total scenarios:        {total}")
    print(f"Successful scenarios:   {successful}")
    print(f"First-attempt success:  {first_attempt_successes}")
    print(f"Success after retries:  {retry_successes}")
    print(f"Failed scenarios:       {len(failures)}")
    print(f"Success rate:           {successful / total * 100:.1f}%")
    print(f"Output directory:       {yaml_dir}")

    if failures:
        print("\nFAILED SCENARIOS:")

        for failure in failures:
            print(
                f"- {failure['scenario']}: {failure['error']}"
            )

    print("\nAgent 2 batch test completed!")


if __name__ == "__main__":
    main()

