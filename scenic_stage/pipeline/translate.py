"""
translate.py — English-schema YAML to Scenic translator.

Usage:
    python pipeline/translate.py <input.yaml> [-o <output.scenic>] [--model MODEL]

Reads a schema-compliant YAML file, calls OpenAI with the system prompt from
prompts/system_prompt.md, and writes the resulting Scenic code to disk.

Does not run the scenario — only translates. For validation and execution,
see validate.py (coming next).

Changes from the original version:
  - The model comes from OPENAI_MODEL in .env (override with --model).
  - Uses the Responses API, like the agents in the main pipeline.
  - temperature and max_tokens are no longer sent: some newer models reject
    them, and multi-car scenarios need more room than the old 2000-token cap.
    Output may therefore vary slightly between runs.
  - translate_file() can be imported and called from another script.
"""

import argparse
import os
import sys
from pathlib import Path

from dotenv import load_dotenv
from openai import OpenAI

# Project root resolution: assume this file lives in <root>/pipeline/translate.py
PROJECT_ROOT = Path(__file__).resolve().parent.parent
SYSTEM_PROMPT_PATH = PROJECT_ROOT / "prompts" / "system_prompt.md"
DEFAULT_OUTPUT_DIR = PROJECT_ROOT / "test_outputs"

# Load .env from this folder, or from the folder above it (the main project).
# Values already set in the environment are not overwritten.
load_dotenv(PROJECT_ROOT / ".env")
load_dotenv(PROJECT_ROOT.parent / ".env")

DEFAULT_MODEL = os.getenv("OPENAI_MODEL", "gpt-6-luna")  # override via --model


def load_system_prompt() -> str:
    if not SYSTEM_PROMPT_PATH.exists():
        sys.exit(f"ERROR: system prompt not found at {SYSTEM_PROMPT_PATH}")
    return SYSTEM_PROMPT_PATH.read_text()


def strip_markdown_fences(text: str) -> str:
    """
    Remove leading/trailing markdown code fences if present.
    LLMs frequently wrap code in ```scenic ... ``` despite instructions.
    This is defensive cleanup, not a validator.
    """
    text = text.strip()
    if text.startswith("```"):
        # Remove first line (```scenic or just ```)
        text = text.split("\n", 1)[1] if "\n" in text else ""
    if text.endswith("```"):
        text = text.rsplit("\n", 1)[0] if "\n" in text else ""
        text = text.rstrip("`").rstrip()
    return text.strip() + "\n"


def translate_yaml_to_scenic(yaml_text: str, model: str, system_prompt: str) -> str:
    client = OpenAI()
    response = client.responses.create(
        model=model,
        instructions=system_prompt,
        input=yaml_text,
    )

    if response.status != "completed":
        raise ValueError(
            f"LLM response incomplete. Status: {response.status}. "
            f"Details: {response.incomplete_details}"
        )

    raw_output = response.output_text
    if not raw_output or not raw_output.strip():
        raise ValueError("LLM returned empty output")

    return strip_markdown_fences(raw_output)


def translate_file(input_path, output_path=None, model=None) -> Path:
    """
    Translate one spec YAML file to a .scenic file and return the output path.
    Raises an exception on failure (does not call sys.exit), so another
    script can catch the error and keep going.
    """
    input_path = Path(input_path)

    if not input_path.exists():
        raise FileNotFoundError(f"input YAML not found: {input_path}")

    if output_path is None:
        output_path = DEFAULT_OUTPUT_DIR / f"{input_path.stem}.scenic"
    output_path = Path(output_path)

    system_prompt = load_system_prompt()
    scenic_code = translate_yaml_to_scenic(
        input_path.read_text(),
        model or DEFAULT_MODEL,
        system_prompt,
    )

    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(scenic_code)
    return output_path


def main():
    parser = argparse.ArgumentParser(description="Translate YAML scenario to Scenic")
    parser.add_argument("input", type=Path, help="Path to input YAML file")
    parser.add_argument(
        "-o", "--output", type=Path, default=None,
        help="Path for output .scenic file (default: same name as input with .scenic extension)"
    )
    parser.add_argument(
        "--model", default=DEFAULT_MODEL,
        help=f"OpenAI model name (default: {DEFAULT_MODEL})"
    )
    args = parser.parse_args()

    if not args.input.exists():
        sys.exit(f"ERROR: input YAML not found: {args.input}")

    print(f"Reading YAML from: {args.input}")
    print(f"Loading system prompt from: {SYSTEM_PROMPT_PATH}")
    print(f"Calling {args.model}...")

    try:
        output_path = translate_file(args.input, args.output, args.model)
    except Exception as e:
        sys.exit(f"ERROR: translation failed: {e}")

    scenic_code = output_path.read_text()
    print(f"Wrote Scenic output to: {output_path}")
    print(f"Output size: {len(scenic_code)} chars, {len(scenic_code.splitlines())} lines")


if __name__ == "__main__":
    main()
