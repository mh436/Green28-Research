"""Independent data checks for R28. No solver, external package or Lean invocation."""
import argparse,gzip,json
from collections import Counter
from pathlib import Path
from check import ROOT,PARENT,digest,require,save
from generate import previous
from rup_check import verify
from audit import SECTORS

def rejection(d):
    try:verify(d)
    except ValueError as exc:return str(exc)
    raise ValueError("altered trace accepted")

def measure(folder):
    manifest=json.loads((ROOT/"evidence/inputs.json").read_bytes())
    require(manifest["parent"]==PARENT,"wrong baseline")
    records={}
    for r in manifest["sectors"]:
        file=folder/r["name"]
        z=file.read_bytes();plain=gzip.decompress(z)
        require(digest(z)==r["sha256"] and len(z)==r["compressed"] and len(plain)==r["plain"],"trace bytes")
        d=json.loads(plain)
        sector="%02d-%02d"%(d["r"],d["c"])
        require(sector==file.name[:5] and d["K"]==18 and sector not in records,"wrong case")
        base=d["base"];steps=d["steps"]
        require(len(base)==r["roots"] and len(steps)==r["steps"] and sum(len(u) for _,_,u in steps)==r["hints"],"size mismatch")
        require(verify(d)==r["steps"],"positive replay")
        # Walk backwards from the actual last empty clause. This checks dependency
        # counts independently of the forward slot reconstruction in the generator.
        reachable={steps[-1][0]};adds=0
        for clause,_,hints in reversed(steps):
            if clause in reachable:
                reachable.remove(clause);reachable.update(hints);adds+=1
        roots=Counter(v[0] for n,v,_ in base if n in reachable)
        require(sum(roots.values())==len(reachable),"unknown root")
        errors={}
        tiny=dict(d,steps=steps[:1])
        st=steps[0]
        errors["future_premise"]=rejection(dict(tiny,steps=[[st[0],st[1],[steps[-1][0]]]]))
        errors["missing_hint"]=rejection(dict(tiny,steps=[[st[0],st[1],[]]]))
        errors["literal_zero"]=rejection(dict(tiny,base=base[:1]+[[base[1][0],base[1][1],[0]]]))
        errors["duplicate_id"]=rejection(dict(tiny,base=base[:1]*2))
        errors["unfinished"]=rejection(tiny)
        require(errors["unfinished"]=="No final contradiction","unfinished control")
        records[sector]=dict(empty_clause_id=steps[-1][0],root_dependencies=dict(roots),
                rup_dependencies=adds,checked_steps=len(steps),rejections=errors)
    require(sorted(records)==SECTORS,"sector list")
    return records

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--previous",type=Path,default=previous())
    args=ap.parse_args()
    result=measure(args.previous)
    out=ROOT/"evidence/controls.json"
    if out.exists():require(result==json.loads(out.read_bytes()),"controls differ")
    else:save(out,result)
    print(len(result),"positive replays,",sum(len(v["rejections"]) for v in result.values()),"mutations rejected")
