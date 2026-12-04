"""Regenerate the five data files in a temporary directory and compare every byte."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from verify_certificates import verify


SCRIPTS = Path(__file__).resolve().parent
BASELINE = SCRIPTS.parent / "results"
FILES = ["support-certificates.jsonl", "support-summary.json", "support-audit.json",
         "algebraic-trinomials.json", "windows.json"]


def main():
    with TemporaryDirectory() as directory:
        for name in ["enumerate_supports.py", "verify_certificates.py",
                     "algebraic_trinomials.py", "check_windows.py"]:
            subprocess.run([sys.executable, str(SCRIPTS / name), "--out", directory], check=True)
        for name in FILES:
            actual = (Path(directory) / name).read_bytes()
            if actual != (BASELINE / name).read_bytes():
                raise ValueError(f"regenerated file differs from {name}")
            print(sha256(actual).hexdigest(), name)
        print("All five regenerated files match.")
        path = Path(directory) / "support-certificates.jsonl"
        lines = path.read_text(encoding="utf8").splitlines()
        tampered = json.loads(lines[0])
        tampered["anchors"][0] = -1
        for label, rows in [("missing row", lines[1:]),
                            ("false anchor", [json.dumps(tampered), *lines[1:]])]:
            path.write_text("\n".join(rows) + "\n", encoding="utf8", newline="\n")
            try:
                verify(10, Path(directory))
            except ValueError as err:
                print(f"Rejected {label}: {err}")
            else:
                raise ValueError(f"verifier accepted {label}")


if __name__ == "__main__":
    main()
