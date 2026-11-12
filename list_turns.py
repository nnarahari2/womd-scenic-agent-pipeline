import yaml
from pathlib import Path

rows = []
for path in sorted(Path("output/spec").glob("*.yaml")):
    spec = yaml.safe_load(path.read_text(encoding="utf-8"))
    for agent in spec.get("agents", []):
        if agent.get("id") == "ego" and agent.get("intent") != "straight":
            rows.append((path.stem, agent.get("intent")))

for name, intent in rows:
    print(f"{intent:12} {name}")
print(f"\n{len(rows)} spec(s) with a non-straight ego maneuver")