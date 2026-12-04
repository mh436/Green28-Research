"""Compare a second full R08 rebuild and the independently restored input checkout."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]

def sha(data):
    return hashlib.sha256(data).hexdigest()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("replay", type=Path)
    parser.add_argument("restored", type=Path)
    args = parser.parse_args()
    outputs = {}
    for name in ("audit.txt", "rebuild.json", "support-checks.json"):
        first = (ROOT / "logs" / name).read_bytes()
        if first != (args.replay / "logs" / name).read_bytes():
            raise ValueError(name)
        outputs[name] = sha(first)
    inventory = json.loads((ROOT / "logs/rebuild.json").read_bytes())
    head = subprocess.check_output(["git","-C",str(args.restored),"rev-parse","HEAD"],text=True).strip()
    clean = not subprocess.check_output(["git","-C",str(args.restored),"status","--porcelain"])
    if not clean or head != inventory["baseline"]:
        raise ValueError("Restored Git checkout differs")
    upstream = [row for row in inventory["modules"] if "upstream" in row]
    for row in upstream:
        if sha((args.restored / row["upstream"]).read_bytes()) != row["sha256"]:
            raise ValueError(row["upstream"])
    for rel in (Path("scripts/build.py"), Path("scripts/support_checks.py")):
        if (ROOT / rel).read_bytes() != (args.replay / rel).read_bytes():
            raise ValueError(rel)
    report = {"clean_kernel_builds":2, "modules_per_build":len(inventory["modules"]),
              "relocated_outputs_byte_identical":outputs, "restored_checkout":head,
              "restored_checkout_clean":clean, "matching_restored_upstream_sources":len(upstream),
              "comparison_scope":"Same Windows installation and upstream dependencies. Separate empty project object directories."}
    (ROOT/"logs/replay-check.json").write_bytes((json.dumps(report,indent=2)+"\n").encode())
    print(json.dumps(report, indent=2))

if __name__ == "__main__":
    main()
