"""Check two R09 replays byte for byte and record the evidence without local paths."""
import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RECORDS = (
    "logs/audit.txt",
    "logs/build.txt",
    "logs/rebuild.json",
    "logs/support-checks.json",
    "logs/external-degree28.json",
)


def inventory(root):
    return {path.name for path in (root / "lean").glob("*.lean")}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("second", type=Path, help="Root of the separately rebuilt R09 copy")
    args = parser.parse_args()
    second = args.second.resolve()
    if second == ROOT or inventory(second) != inventory(ROOT):
        raise ValueError("Provide a separate replay with the same Lean module names")
    hashes = {}
    names = sorted("lean/" + name for name in inventory(ROOT))
    for rel in [*names, *RECORDS]:
        data = (ROOT / rel).read_bytes()
        if data != (second / rel).read_bytes():
            raise ValueError(f"Replay differs at {rel}")
        hashes[rel] = hashlib.sha256(data).hexdigest()
    build = json.loads((ROOT / "logs/rebuild.json").read_bytes())
    modules = build["modules"]
    origins = {
        "baseline": sum("upstream" in m for m in modules),
        "r08": sum("r08" in m for m in modules),
        "r09": sum("upstream" not in m and "r08" not in m for m in modules),
    }
    if not build["empty_objects_at_start"] or sum(origins.values()) != len(modules):
        raise ValueError("Project object provenance is inconsistent")
    result = {
        "comparison": "Two separate Windows runs with the same pinned toolchain and dependency caches",
        "lean_sources": len(names),
        "replay_outputs": len(RECORDS),
        "modules_per_run": origins,
        "byte_equal_sha256": hashes,
    }
    output = (json.dumps(result, indent=2) + "\n").encode("utf-8")
    (ROOT / "logs/replay-check.json").write_bytes(output)
    print(f"Equal bytes for {len(names)} Lean sources and {len(RECORDS)} outputs; {origins}")


if __name__ == "__main__":
    main()
