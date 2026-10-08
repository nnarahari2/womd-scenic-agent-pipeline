
import json
from pathlib import Path

from agents.agent_1_environment.agent import run_agent_1


# --------------------------------------------------
# 1. Find all selected JSON files
# --------------------------------------------------

json_files = sorted(Path("selected_50").glob("*.json"))

if not json_files:
    raise FileNotFoundError(
        "No JSON files found in selected_50"
    )

print(f"Found {len(json_files)} JSON files")
print("=" * 60)


# --------------------------------------------------
# 2. Set YAML template and output folder
# --------------------------------------------------

yaml_template = Path("templates/scenario_template.yaml")

output_folder = Path("output/yaml")
output_folder.mkdir(parents=True, exist_ok=True)


# --------------------------------------------------
# 3. Track test results
# --------------------------------------------------

successful = []
failed = []


# --------------------------------------------------
# 4. Test Agent 1 on every JSON file
# --------------------------------------------------

for index, json_path in enumerate(json_files, start=1):

    print(f"\n[{index}/{len(json_files)}] {json_path.name}")

    try:
        # Read the WOMD JSON
        with open(json_path, "r", encoding="utf-8") as file:
            json_data = json.load(file)

        # Create a separate YAML output for this scenario
        output_path = (
            output_folder / f"{json_path.stem}.yaml"
        )

        # Run Agent 1
        result = run_agent_1(
            json_data=json_data,
            yaml_path=yaml_template,
            output_path=output_path
        )

        successful.append(json_path.name)

        print("SUCCESS: YAML validated and saved")

    except Exception as error:
        failed.append({
            "file": json_path.name,
            "error": str(error)
        })

        print(f"FAILED: {error}")


# --------------------------------------------------
# 5. Print final results
# --------------------------------------------------

print("\n" + "=" * 60)
print("AGENT 1 TEST SUMMARY")
print("=" * 60)

print(f"Total scenarios: {len(json_files)}")
print(f"Successful: {len(successful)}")
print(f"Failed: {len(failed)}")


# --------------------------------------------------
# 6. Display failures
# --------------------------------------------------

if failed:
    print("\nFAILED SCENARIOS:")

    for item in failed:
        print(f"\nFile: {item['file']}")
        print(f"Error: {item['error']}")

else:
    print("\nAll scenarios passed structural validation!")
