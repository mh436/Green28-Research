"""Generate the R28 incremental proof in bounded fragments from the exact R27 traces."""
import argparse, json, re
from pathlib import Path
from combine import case_modules
from check import ROOT,PARENT,digest,save,require,scan

def previous():
    return next((x for x in (ROOT/"inputs/R27",ROOT.parent/"R27",ROOT.parent/"Green28-R27") if (x/"evidence").is_dir()),ROOT.parent/"R27")

def split(path):
    sector=path.name[:5]
    if sector=="05-10":
        yield from case_modules(path);return
    ns="Case"+sector.replace("-","x")+"K18"
    parts=case_modules(path,limit=1000)
    _,roots=next(parts)
    _,steps=next(parts)
    assert next(parts,None) is None
    def body(text):
        return text.split("namespace Green28R16."+ns+"\n",1)[1].split("\nend Green28R16."+ns)[0].strip().split("\n\n")
    blocks=[];temp=[];count=hard=0
    for item in body(roots.decode()):
        lin=int("\n  omega" in item)
        root=int(item.startswith("theorem "))
        if hard+lin>440 or count+root>1900:
            blocks.append(temp);temp=[];count=hard=0
        temp.append(item);count+=root;hard+=lin
    if temp:blocks.append(temp)
    base=len(blocks)
    temp=[];count=0
    for item in body(steps.decode().replace("grid_rup ","direct_rup ")):
        if count+len(item)>8200000 and not item.startswith("theorem "):
            blocks.append(temp);temp=[];count=0
        temp.append(item);count+=len(item)
    if temp:blocks.append(temp)
    prev="SectorResolution\nimport ExclusionTerms"
    for k,items in enumerate(blocks):
        mod=ns if k+1==len(blocks) else ns+"Set"+str(k)
        if k==base:prev+="\nimport DirectTrace28"
        header="import "+prev+"\n\nset_option linter.unusedVariables false\nset_option maxRecDepth 6000\n\nnamespace Green28R16."+ns
        raw="\n\n".join([header,*items,"end Green28R16."+ns,""]).encode()
        yield mod,raw
        prev=mod

def create(source,out,only=()):
    manifest=json.loads((ROOT/"evidence/inputs.json").read_bytes())
    require(manifest["parent"]==PARENT,"parent")
    if out is not None:out.mkdir(parents=True,exist_ok=True)
    records={}
    for row in sorted(manifest["sectors"],key=lambda v:v["steps"]):
        path=source/row["name"];sector=path.name[:5]
        if only and sector not in only:continue
        require(digest(path.read_bytes())==row["sha256"],"R27 input "+sector)
        roots=steps=hints=0
        for n,raw in split(path):
            require(scan(raw),"source audit "+n)
            if out is not None:
                name=out/(n+".lean")
                if not name.exists() or digest(name.read_bytes())!=digest(raw):name.write_bytes(raw)
            a=len(re.findall(rb"^theorem h\d+",raw,re.M))
            b=raw.count(b'\\n')+raw.count(b'grid_rup ')+raw.count(b'direct_rup ')
            h=sum(l.count(b";") for l in raw.splitlines() if l.startswith((b"grid_rup ",b"direct_rup ")))
            roots+=a;steps+=b;hints+=h
            records[n]=dict(sector=sector,source=digest(raw),bytes=len(raw),roots=a,steps=b,hints=h)
            print(n,len(raw),a,b,h,flush=True)
        require((roots,steps,hints)==tuple(row[k] for k in ("roots","steps","hints")),sector+" count")
    return records

if __name__=="__main__":
    arg=argparse.ArgumentParser(description=__doc__)
    arg.add_argument("--previous",type=Path,default=previous())
    arg.add_argument("--out",type=Path,default=ROOT/"generated")
    arg.add_argument("sectors",nargs="*")
    a=arg.parse_args()
    result=create(a.previous,a.out,a.sectors)
    if not a.sectors:
        expected=ROOT/"logs/generated.json"
        if expected.exists():require(result==json.loads(expected.read_bytes()),"Manifest mismatch")
        else:save(expected,result)
