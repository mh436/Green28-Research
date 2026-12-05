"""Discover new cap-17 clauses, seeded by cap-independent arithmetic implications from R16."""
import argparse,gzip,json,sys,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def generate(parent,library,cadical,pairs):
    sys.path[:0]=[str((parent/"scripts").resolve()),str(library.resolve())]
    import discover as D
    from emit import generate as emit
    from rup_check import verify
    D.CAP=17
    for r,c in pairs:
        target=ROOT/f"evidence/{r:02}-{c:02}-k17.json.gz"
        if target.exists():continue
        start=time.monotonic()
        f=D.Formula(r,c)
        path=parent/f"evidence/{r:02}-{c:02}-k16.json.gz"
        old=json.loads(gzip.decompress(path.read_bytes()))
        for _,rule,_ in old["base"]:
            if rule[0]!="lin":continue
            cl=[(1 if v>0 else -1)*f.identifiers[tuple(old["names"][abs(v)])] for v in rule[1]]
            f.add(("lin",cl),cl)
        try:D.discover(f,220)
        except (TimeoutError,ValueError) as ex:
            print("OPEN",r,c,ex,flush=True);continue
        cert=D.trimmed_trace(f,cadical.resolve());verify(cert)
        target.write_bytes(gzip.compress(json.dumps(cert,separators=(",",":")).encode(),mtime=0))
        emit(target,ROOT/"generated")
        print("CLOSED",r,c,len(cert["base"]),len(cert["steps"]),round(time.monotonic()-start,1),flush=True)
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("parent",type=Path);p.add_argument("library",type=Path);p.add_argument("cadical",type=Path);p.add_argument("pair",nargs="*")
    from assemble import PAIRS
    a=p.parse_args();todo=[tuple(map(int,w.split(","))) for w in a.pair] or [pair for pair in PAIRS if pair!=(3,3)]
    generate(a.parent,a.library,a.cadical,todo)
