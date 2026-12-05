"""Build or verify the compact local review archive, with a byte manifest."""
import argparse
import hashlib
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parents[1]
NAME = "Green28-R10-review.zip"
PREFIX = "Green28-R10/"

def sha(data):
    return hashlib.sha256(data).hexdigest()

def inputs():
    entries = {}
    for pattern in ("*.md", "LICENSE-MIT", "proofs/*.md", "lean/*.lean", "scripts/*.py",
                    "generated/*.lean", "checks/*.lean", "review/*.lean", "review/*.json",
                    "logs/*.txt", "logs/*.json"):
        for path in ROOT.glob(pattern):
            entries[path.relative_to(ROOT).as_posix()] = path.read_bytes()
    return dict(sorted(entries.items()))

def manifest(entries):
    return "".join(f"{sha(data)}  {rel}\n" for rel, data in entries.items()).encode("utf-8")

def verify(path):
    with zipfile.ZipFile(path) as archive:
        names = archive.namelist()
        if archive.testzip() is not None or len(names) != len(set(names)):
            raise ValueError("Archive CRC or duplicate entry")
        files = inputs()
        checks = manifest(files)
        if archive.read(PREFIX+"SHA256SUMS") != checks or (ROOT/"SHA256SUMS").read_bytes() != checks:
            raise ValueError("Manifest mismatch")
        if set(names) != {PREFIX+rel for rel in (*files, "SHA256SUMS")}:
            raise ValueError("Archive file set differs")
        for rel, data in files.items():
            if archive.read(PREFIX+rel) != data:
                raise ValueError(rel)
    checksum = f"{sha(path.read_bytes())}  {NAME}\n".encode("ascii")
    if (ROOT / (NAME+".sha256")).read_bytes() != checksum:
        raise ValueError("ZIP digest differs")
    print(len(files), "manifest entries;", checksum.decode().strip())

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    path = ROOT / NAME
    if not args.verify:
        files = inputs()
        checks = manifest(files)
        (ROOT/"SHA256SUMS").write_bytes(checks)
        files["SHA256SUMS"] = checks
        with zipfile.ZipFile(path,"w") as archive:
            for rel, data in sorted(files.items()):
                entry = zipfile.ZipInfo(PREFIX+rel,(1980,1,1,0,0,0))
                entry.create_system = 3
                entry.external_attr = 0o100644 << 16
                archive.writestr(entry,data,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
        (ROOT/(NAME+".sha256")).write_bytes(f"{sha(path.read_bytes())}  {NAME}\n".encode("ascii"))
    verify(path)

if __name__ == "__main__":
    main()
