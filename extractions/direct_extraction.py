import json
import yaml


def extract_metadata(json_path, yaml_path):

    # Open the JSON file
    with open(json_path, "r") as file:
        json_data = json.load(file)

    # Open the YAML file
    with open(yaml_path, "r") as file:
        yaml_data = yaml.safe_load(file)

    # Find the fields in the JSON and put them
    # into the corresponding YAML fields
    yaml_data["scenario"]["sid"] = json_data.get("sid")
    yaml_data["scenario"]["ego_id"] = json_data.get("ego")
    yaml_data["scenario"]["current_time"] = json_data.get("cur_time")
    yaml_data["scenario"]["future_time"] = json_data.get("future_time")
    yaml_data["scenario"]["related_agent_ids"] = json_data.get("rel_id", [])
    yaml_data["scenario"]["related_qa_ids"] = json_data.get("rel_qa_id", [])

    # Save the updated YAML
    with open(yaml_path, "w") as file:
        yaml.safe_dump(
            yaml_data,
            file,
            sort_keys=False
        )

    print("Metadata extraction complete.")