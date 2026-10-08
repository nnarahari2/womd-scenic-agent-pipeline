
import json
from pathlib import Path

import yaml

from agents.agent_1_environment.agent import run_agent_1


# 1. Find the JSON files
json_files = sorted(Path("selected_50").glob("*.json"))

if not json_files:
    raise FileNotFoundError(
        "No JSON files found in selected_50"
    )

# 2. Select the first scenario
json_path = json_files[0]

print(f"Testing Agent 1 with: {json_path.name}")
print("=" * 60)

# 3. Load the WOMD JSON
with open(json_path, "r", encoding="utf-8") as file:
    json_data = json.load(file)

# 4. Show the environment Q&A
print("\nENVIRONMENT Q&A:\n")

for question, answer in zip(
    json_data.get("env_q", []),
    json_data.get("env_a", [])
):
    print("Q:", question)
    print("A:", answer)
    print()

# 5. Set template and output paths
yaml_path = Path("templates/scenario_template.yaml")

output_path = (
    Path("output/yaml") /
    f"{json_path.stem}.yaml"
)

# 6. Run Agent 1 and save the result
print("=" * 60)
print("RUNNING AGENT 1...\n")

result = run_agent_1(
    json_data=json_data,
    yaml_path=yaml_path,
    output_path=output_path
)

# 7. Display the validated environment
print("VALIDATED ENVIRONMENT:\n")

print(
    yaml.safe_dump(
        result["environment"],
        sort_keys=False
    )
)

print("=" * 60)
print("Agent 1 completed successfully!")
print(f"Saved YAML to: {output_path}")
