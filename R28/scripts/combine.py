"""Amalgamate R17 proof fragments to limit process starts. Proof terms are unchanged."""
from pathlib import Path
from tempfile import TemporaryDirectory
from emit import generate
import argparse, re, hashlib

ROOT=Path(__file__).resolve().parents[1]
def case_modules(path,limit=6):
    name=path.name[:5].replace("-","x")
    ns="Case"+name+"K18"
    with TemporaryDirectory() as td:
        tmp=Path(td)
        names=generate(path,tmp)
        parts=[];blocks=[]
        for m in names:
            content=(tmp/(m+".lean")).read_text(encoding="utf8")
            body=content.split("namespace Green28R16."+ns+"\n",1)[1].split("\nend Green28R16."+ns)[0].strip()
            if m==ns or m.startswith(ns+"Rup"):blocks.append(body)
            else:parts.append(body)
        groups=[parts]+[blocks[i:i+limit] for i in range(0,len(blocks),limit)]
        if len(blocks)<=2:groups=[parts+blocks]
        prev="SectorResolution\nimport ExclusionTerms"
        if name in ("04x09","03x11"):prev+="\nimport Parallel27"
        for k,items in enumerate(groups):
            mod=ns if k+1==len(groups) else ns+"Set"+str(k)
            header="import "+prev+"\n\nset_option linter.unusedVariables false\nset_option maxRecDepth 6000\n\nnamespace Green28R16."+ns
            raw="\n\n".join([header,*items,"end Green28R16."+ns,""]).encode()
            yield mod,raw
            prev=mod

def materialize(folder,sector,source=ROOT/"evidence"):
    folder.mkdir(exist_ok=True,parents=True)
    for m,raw in case_modules(source/(sector+"-k18.json.gz")):
        print(m,len(raw),hashlib.sha256(raw).hexdigest())
        (folder/(m+".lean")).write_bytes(raw)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("sectors",nargs="+")
    p.add_argument("--out",type=Path,default=ROOT/"generated")
    args=p.parse_args()
    for sector in args.sectors:materialize(args.out,sector)
