"""
Write a side-by-side verification report for a generated scenario YAML.

For each agent's section, the report shows the original question-and-answer
text from the WOMD JSON next to the values the agent extracted, so the
extraction can be checked by reading.

Usage (from the project root):
    python verify_output.py                       # every YAML in output/yaml/
    python verify_output.py output/yaml/<name>.yaml
    python verify_output.py <yaml> --out some/folder
"""

import argparse
from itertools import zip_longest
from pathlib import Path

import yaml


DEFAULT_YAML_DIR = Path("output/yaml")
DEFAULT_REPORT_DIR = Path("output/verification")

# (heading, YAML sections written by the agent, prefix of the source Q&A keys)
SECTIONS = [
    ("Agent 1 - Environment", ["environment"], "env"),
    ("Agent 2 - Ego", ["ego"], "ego"),
    ("Agent 3 - Surrounding agents", ["surrounding_agents"], "sur"),
    ("Agent 4 - Interactions and behaviors", ["interactions", "behaviors"], "int"),
]


def flatten(value, prefix=""):
    """Turn nested dicts and lists into (dotted_path, leaf_value) pairs."""
    rows = []

    if isinstance(value, dict):
        if not value:
            rows.append((prefix, value))
        for key, item in value.items():
            path = f"{prefix}.{key}" if prefix else str(key)
            rows.extend(flatten(item, path))

    elif isinstance(value, list):
        if not value:
            rows.append((prefix, value))
        for index, item in enumerate(value):
            rows.extend(flatten(item, f"{prefix}[{index}]"))

    else:
        rows.append((prefix, value))

    return rows


def format_value(value):
    """Show a value the way it appears in YAML, safe for a table cell."""
    if value is None:
        return "null"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (dict, list)):
        return "{}" if isinstance(value, dict) else "[]"

    text = str(value).replace("|", "\\|").replace("\n", " ")
    return text


def values_table(rows):
    """Markdown table of the fields that have a value."""
    lines = ["| Field | Value |", "|---|---|"]

    for path, value in rows:
        lines.append(f"| `{path}` | {format_value(value)} |")

    return lines


def source_block(source, prefix):
    """The original questions and answers for one section."""
    questions = source.get(f"{prefix}_q") or []
    answers = source.get(f"{prefix}_a") or []

    if not questions and not answers:
        return ["_No source Q&A found for this section._", ""]

    lines = []

    for index, (question, answer) in enumerate(
        zip_longest(questions, answers), start=1
    ):
        lines.append(f"**Q{index}:** {question if question is not None else '(missing)'}")
        lines.append("")
        lines.append(f"**A{index}:** {answer if answer is not None else '(missing)'}")
        lines.append("")

    return lines


def build_report(data, title):
    scenario = data.get("scenario") or {}
    source = data.get("source") or {}

    lines = [f"# Verification report: {title}", ""]

    lines.append("## Scenario (copied directly from the JSON)")
    lines.append("")
    lines.extend(values_table(flatten(scenario)))
    lines.append("")

    for heading, keys, prefix in SECTIONS:
        lines.append(f"## {heading}")
        lines.append("")

        lines.append("### Source Q&A")
        lines.append("")
        lines.extend(source_block(source, prefix))

        lines.append("### Extracted values")
        lines.append("")

        filled = []
        empty = []

        for key in keys:
            rows = flatten(data.get(key), key)

            for path, value in rows:
                if value is None:
                    empty.append(path)
                else:
                    filled.append((path, value))

        if filled:
            lines.extend(values_table(filled))
        else:
            lines.append("_Nothing extracted._")

        lines.append("")

        if empty:
            noun = "field" if len(empty) == 1 else "fields"
            lines.append(f"**Not specified (null), {len(empty)} {noun}:** "
                         + ", ".join(f"`{path}`" for path in empty))
            lines.append("")

    return "\n".join(lines)


def write_report(yaml_path, out_dir=DEFAULT_REPORT_DIR):
    """Read one scenario YAML and write <out_dir>/<name>.md. Returns the path."""
    yaml_path = Path(yaml_path)

    with open(yaml_path, "r", encoding="utf-8") as file:
        data = yaml.safe_load(file)

    if not isinstance(data, dict):
        raise ValueError(f"{yaml_path} does not contain a YAML dictionary")

    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    report_path = out_dir / f"{yaml_path.stem}.md"

    with open(report_path, "w", encoding="utf-8") as file:
        file.write(build_report(data, yaml_path.stem))

    return report_path


def main():
    parser = argparse.ArgumentParser(
        description="Write verification reports for generated scenario YAMLs."
    )
    parser.add_argument(
        "yaml_files",
        nargs="*",
        help="YAML files to report on (default: every file in output/yaml/)",
    )
    parser.add_argument(
        "--out",
        default=str(DEFAULT_REPORT_DIR),
        help="Folder for the reports (default: output/verification)",
    )
    args = parser.parse_args()

    if args.yaml_files:
        paths = [Path(p) for p in args.yaml_files]
    else:
        paths = sorted(DEFAULT_YAML_DIR.glob("*.yaml"))

    if not paths:
        raise FileNotFoundError(f"No YAML files found in {DEFAULT_YAML_DIR}")

    for path in paths:
        print(f"Wrote {write_report(path, args.out)}")


if __name__ == "__main__":
    main()