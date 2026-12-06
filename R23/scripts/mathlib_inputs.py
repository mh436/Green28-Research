"""Check source/object identity of the additional direct Mathlib imports used in R23."""
import argparse
import json
from pathlib import Path
import subprocess

from check import ROOT, digest, imports, require, save


def inventory(config):
    conf = json.loads(config.read_bytes())
    pkg = Path(conf["packages"])/"mathlib"
    revision = subprocess.check_output(["git","--no-optional-locks","-C",str(pkg),"rev-parse","HEAD"]).decode().strip()
    libs = [Path(p) for p in conf.get("library_overlay", [])] + [pkg/".lake/build/lib"]
    modules = set()
    for source in (ROOT/"lean").glob("*.lean"):
        modules.update(m for m in imports(source.read_bytes()) if m.startswith("Mathlib."))
    data = {}
    for module in sorted(modules):
        base = Path(*module.split("."))
        source = pkg/base.with_suffix(".lean")
        obj = next((lib/base.with_suffix(".olean") for lib in libs if (lib/base.with_suffix(".olean")).is_file()), None)
        require(source.is_file() and obj is not None, "Missing pinned import "+module)
        data[module] = {"source_sha256":digest(source.read_bytes()), "object_sha256":digest(obj.read_bytes())}
    return {"mathlib_revision":revision,
            "scope":"Direct Mathlib imports of new R23 Lean sources. The pinned transitive package revisions are recorded in verification.json.",
            "modules":data}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("config",type=Path)
    parser.add_argument("--record",action="store_true")
    args = parser.parse_args()
    result = inventory(args.config)
    saved = ROOT/"evidence/mathlib-imports.json"
    if args.record:
        save(saved,result)
    require(json.loads(saved.read_bytes())==result, "Mathlib inputs differ")
    print(len(result["modules"]), "direct Mathlib source/object pairs matched.")
