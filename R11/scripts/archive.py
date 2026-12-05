"""Verify the R11 archive offline. --pack writes a deterministic local review ZIP."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parents[1]
FILES = ("R11_REPORT.md", "LEAN_VERIFICATION.md", "REPRODUCE.md", "LICENSE.md", "LICENSE-MIT",
         "lean/FifthWide.lean", "proofs/fifth-wide.md",
         "scripts/check_lean.py", "scripts/examples.py", "scripts/archive.py",
         "logs/baseline.json", "logs/audit.txt", "logs/verification.json", "logs/examples.json")
ZIP = ROOT / "Green28-R11-review.zip"


def checksum(data):
    return sha256(data).hexdigest()


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--pack", action="store_true", help="Create the local archive and checksums")
    args = cli.parse_args()
    data = {path: (ROOT / path).read_bytes() for path in sorted(FILES)}
    expected = re.findall(r"^#print axioms (\S+)$", data["lean/FifthWide.lean"].decode(), re.M)
    rows = re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]$",
                      data["logs/audit.txt"].decode(), re.M)
    record = json.loads(data["logs/verification.json"])
    if ([n for n, _ in rows] != expected or len(set(expected)) != 7 or
            {n: v.split(", ") for n, v in rows} != record["new_transitive_axiom_queries"] or
            any(set(v.split(", ")) != {"propext","Classical.choice","Quot.sound"} for _, v in rows) or
            checksum(data["lean/FifthWide.lean"]) != record["new_source_sha256"] or
            checksum(data["logs/audit.txt"]) != record["compiler_output_sha256"] or record["compiler_exit"] != 0):
        raise ValueError("Inconsistent archived proof or audit")
    example = subprocess.check_output([sys.executable, "-X", "utf8", "-B", str(ROOT / "scripts/examples.py")])
    if example.replace(b"\r\n", b"\n") != data["logs/examples.json"]:
        raise ValueError("Exact example replay differs from its archived output")
    manifest = "".join(f"{checksum(blob)}  {path}\n" for path, blob in data.items()).encode()
    if args.pack:
        (ROOT / "SHA256SUMS").write_bytes(manifest)
    if (ROOT / "SHA256SUMS").read_bytes() != manifest:
        raise ValueError("File manifest mismatch")
    entries = {**data, "SHA256SUMS": manifest}
    if args.pack:
        with ZipFile(ZIP, "w") as archive:
            for path, blob in sorted(entries.items()):
                item = ZipInfo("Green28-R11/" + path, (1980,1,1,0,0,0))
                item.create_system = 3
                item.external_attr = 0o100644 << 16
                archive.writestr(item, blob, compress_type=ZIP_DEFLATED, compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{checksum(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.is_file():
        with ZipFile(ZIP) as archive:
            if sorted(archive.namelist()) != sorted("Green28-R11/" + k for k in entries):
                raise ValueError("ZIP inventory differs")
            for path, blob in entries.items():
                if archive.read("Green28-R11/" + path) != blob:
                    raise ValueError(f"ZIP entry differs: {path}")
        if ZIP.with_suffix(".zip.sha256").read_text().split() != [checksum(ZIP.read_bytes()), ZIP.name]:
            raise ValueError("Outer ZIP digest mismatch")
        print(f"{checksum(ZIP.read_bytes())}  {ZIP.name}")
    print(f"Checked {len(data)} files, {len(rows)} recorded axiom queries and the exact examples. No compiler started.")


if __name__ == "__main__":
    main()
