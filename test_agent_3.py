import json
from pathlib import Path

import yaml

from agents.agent_3_surroundings.agent import run_agent_3

stem = "scid_2b1c16edcb3ac7f2__aid_403__atype_1"

json_path = Path("selected_50") / f"{stem}.json"
yaml_in = Path("output/yaml") / f"{stem}.yaml"
yaml_out = Path("output/yaml") / "test_agent_3_output.yaml"

with open(json_path, "r", encoding="utf-8") as f:
    data = json.load(f)

result = run_agent_3(data, yaml_in, yaml_out)

print(yaml.safe_dump(result["surrounding_agents"], sort_keys=False))