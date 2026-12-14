"""Cap-18 discovery using the R16 grid and cap-free linear roots from the R17 run."""
import argparse
import gzip
import json
import sys
import time
from pathlib import Path

import discover as core
from patterns import TABLES, row_clause
from rup_check import verify

ROOT = Path(__file__).resolve().parents[1]
PAIRS = [(r,c) for r in range(3,17) for c in range(r,17) if r+c<=16 and 2*r+c<=20]
core.CAP = 18


def formula(r,c,previous):
    f = core.Formula(r,c)
    old = previous / "evidence" / f"{r:02}-{c:02}-k17.json.gz"
    if old.exists():
        data = json.loads(gzip.decompress(old.read_bytes()))
        for _,rule,_ in data["base"]:
            if rule[0] == "lin":
                cl = [(1 if v>0 else -1)*f.identifiers[tuple(data["names"][abs(v)])] for v in rule[1]]
                f.add(("lin",cl),cl)
    if (r,c) in TABLES:
        for flip in (0,1):
            f.add(("parallel",flip),row_clause(r,c,flip,f.identifiers))
    return f


def run(args):
    sys.path.insert(0,str(args.library.resolve()))
    for r,c in args.pairs:
        assert (r,c) in PAIRS
        if (r,c)==(3,3):
            continue
        file = ROOT / "evidence" / f"{r:02}-{c:02}-k18.json.gz"
        if file.exists():
            continue
        start = time.monotonic()
        f = formula(r,c,args.previous)
        try:
            core.discover(f,args.seconds)
        except (TimeoutError,ValueError) as exc:
            print("OPEN",r,c,exc,round(time.monotonic()-start,2),flush=True)
            continue
        cert = core.trimmed_trace(f,args.cadical.resolve())
        verify(cert)
        file.write_bytes(gzip.compress(json.dumps(cert,separators=(",",":")).encode(),mtime=0))
        print("CLOSED",r,c,len(cert["base"]),len(cert["steps"]),round(time.monotonic()-start,2),flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--previous",type=Path,default=ROOT.parent/"Green28-R17")
    parser.add_argument("--cadical",type=Path,default=ROOT.parent/"Green28-Research/.tools/lean-4.12.0-windows/bin/cadical.exe")
    parser.add_argument("--library",type=Path,default=ROOT.parent/"Green28-Research/.tools/r02-pylibs")
    parser.add_argument("--seconds",type=int,default=90)
    parser.add_argument("pairs",type=lambda s:tuple(map(int,s.split(","))),nargs="*",default=PAIRS)
    run(parser.parse_args())
