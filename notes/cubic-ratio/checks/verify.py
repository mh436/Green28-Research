"""Replay the published integer checks without compiling Lean or writing files."""
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent


def run(name):
    return subprocess.check_output(
        [sys.executable, "-I", "-B", "-S", str(HERE / name)], cwd=HERE
    )


def main():
    if not (HERE / "rows.json").is_file():
        raise SystemExit("Missing rows.json")
    run("rows.py")  # Compares the canonical JSON bytes with rows.json.
    print("PASS  rows.py matches rows.json")
    result = json.loads(run("check.py"))
    expected = json.loads((HERE / "expected.json").read_text(encoding="utf-8"))
    if result != expected:
        raise SystemExit("check.py disagrees with expected.json")
    print("PASS  check.py matches expected.json")
    print("Ratio pairs tested:", result["ratios_tested"])
    print("Additional exclusions:", result["new_ratio_hits_unreduced"])
    print("Distinct reduced ratios:",
          result["new_primitive_first"] + result["new_primitive_second"])


if __name__ == "__main__":
    main()
