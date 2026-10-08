
import json
from pathlib import Path

import yaml

# Folders containing your original JSONs and generated YAMLs
json_folder = Path("selected_50")
yaml_folder = Path("output/yaml")

json_files = sorted(json_folder.glob("*.json"))

if not json_files:
    raise FileNotFoundError("No JSON files found.")

reviewed = 0
missing = 0

for index, json_path in enumerate(json_files, start=1):
    yaml_path = yaml_folder / f"{json_path.stem}.yaml"

    if not yaml_path.exists():
        print(f"\nMISSING YAML: {json_path.name}")
        missing += 1
        continue

    with open(json_path, "r", encoding="utf-8") as file:
        json_data = json.load(file)

    with open(yaml_path, "r", encoding="utf-8") as file:
        yaml_data = yaml.safe_load(file)

    print("\n" + "=" * 65)
    print(f"SCENARIO {index}/{len(json_files)}")
    print(f"File: {json_path.name}")
    print("=" * 65)

    print("\nORIGINAL ENVIRONMENT Q&A:\n")

    for question, answer in zip(
        json_data.get("env_q", []),
        json_data.get("env_a", [])
    ):
        print("Q:", question)
        print("A:", answer)
        print()

    print("EXTRACTED ENVIRONMENT YAML:\n")

    print(
        yaml.safe_dump(
            yaml_data["environment"],
            sort_keys=False,
            allow_unicode=True
        )
    )

    reviewed += 1

print("\n" + "=" * 65)
print("REVIEW SUMMARY")
print("=" * 65)
print(f"Scenarios displayed: {reviewed}")
print(f"Missing YAML files: {missing}")
print("\nReview the extracted values against the original answers.")
