"""Independent rank coverage. Supply --run to execute the standalone C traversal once per pair."""
import argparse,hashlib,json,subprocess,time
from pathlib import Path
from build import EXE,ROOT,SOURCE

E=ROOT/"evidence"
REPORT=E/"coverage.json"
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def require(ok,reason):
    if not ok:raise ValueError(str(reason))

def targets():
    return [(r,c) for r in range(3,12) for c in range(r,23-r)]

def reference():
    accepted = {}
    for s in range(19,24):
        data=json.loads((E/"reviewer"/f"full{s}.json").read_bytes())
        require([(x["r"],x["c"]) for x in data["coverage"]]==[(r,c) for r,c in targets() if r+c<s],"group list")
        for part in data["coverage"]:
            r,c=part["r"],part["c"]
            current=[]
            for t in part["tables"]:
                def mask(u):return sum(1<<i for i,b in enumerate(u) if b)
                rank={v:i for i,v in enumerate(t["sums"])}
                current.append([s,t["ray_count"],mask(t["unitsX"]),mask(t["unitsY"]),
                                *(rank[x+y] for x in t["X"] for y in t["Y"])])
            accepted[(r,c,s)]=sorted(current)
    return accepted

FIELDS="r c ceiling visits tests ties swaps equality_or_gap_cuts size_cuts future_cuts leaves max_coordinate".split()
def parse(raw,r,c):
    lines=raw.decode("ascii").splitlines()
    require(lines and lines[-1].startswith("S "),"missing footer")
    vals=list(map(int,lines[-1].split()[1:]))
    require(len(vals)==len(FIELDS) and vals[:3]==[r,c,23],"wrong dimensions")
    rec=dict(zip(FIELDS,vals))
    tables=[]
    for s in lines[:-1]:
        numbers=list(map(int,s.split()[1:]))
        require(s.startswith("T ") and len(numbers)==4+r*c,"invalid output")
        tables.append(numbers)
    rec["tables"]=sorted(tables)
    return rec

def validate(rec,ref):
    r,c=rec["r"],rec["c"]
    tables=rec["tables"]
    require(rec["ceiling"]==23 and rec["leaves"]==len(tables),"leaf count")
    require(rec["visits"]==1+rec["tests"]-rec["equality_or_gap_cuts"],"recursion tally")
    require(0<rec["max_coordinate"]<(1<<23),"arithmetic")
    require(all(19<=t[0]<=23 and r+c<t[0] and t[1]==1 for t in tables),"table dimension")
    for s in range(max(19,r+c+1),24):
        observed=sorted(t for t in tables if t[0]==s)
        require(observed==ref[r,c,s],(r,c,s,len(observed),len(ref[r,c,s]),"rank mismatch"))

def run():
    ref=reference()
    folder=ROOT/".build"/"scan"
    folder.mkdir(parents=True,exist_ok=True)
    src,exe=digest(SOURCE),digest(EXE)
    records=[]
    for r,c in targets():
        path=folder/f"{r}-{c}.json"
        if path.exists():
            d=json.loads(path.read_bytes())
            require(d["source"]==src and d["exe"]==exe,"changed traversal inputs")
            rec=d["case"]
        else:
            start=time.perf_counter()
            proc=subprocess.run([str(EXE),str(r),str(c),"23"],capture_output=True)
            elapsed=round(time.perf_counter()-start,4)
            if proc.returncode!=0:
                (folder/f"stop-{r}-{c}.log").write_bytes(proc.stdout+proc.stderr)
                raise RuntimeError((r,c,proc.returncode,proc.stdout[-80:],proc.stderr[-80:]))
            rec=parse(proc.stdout,r,c)
            rec.update(seconds=elapsed,stdout_sha256=hashlib.sha256(proc.stdout).hexdigest())
            path.write_bytes(json.dumps(dict(source=src,exe=exe,case=rec)).encode())
        validate(rec,ref)
        records.append(rec)
        print(len(records),r,c,rec["visits"],rec["leaves"],rec["seconds"],flush=True)
    report=dict(source_sha256=src,local_executable_sha256=exe,ceiling=23,cases=records,
                groups=len(ref),seconds=round(sum(t["seconds"] for t in records),4),
                totals={f:sum(t[f] for t in records) for f in FIELDS[3:-1]})
    return report

def check(doc):
    ref=reference()
    require(doc["source_sha256"]==digest(SOURCE),"source hash")
    cases=doc["cases"]
    require([(r["r"],r["c"]) for r in cases]==targets(),"target coverage")
    for r in cases:validate(r,ref)
    require(doc["groups"]==len(ref)==322,"groups")
    require(doc["totals"]=={f:sum(t[f] for t in cases) for f in FIELDS[3:-1]},"work totals")
    require(abs(doc["seconds"]-sum(t["seconds"] for t in cases))<0.001,"elapsed sum")
    require(doc["totals"]["leaves"]==252,"survivor tally")

if __name__=="__main__":
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument("--run",action="store_true")
    a.add_argument("--record",action="store_true",help="maintainer only, save a new report")
    args=a.parse_args()
    if args.run:
        d=run()
        check(d)
        if args.record:REPORT.write_bytes((json.dumps(d,sort_keys=True,indent=1)+"\n").encode())
        else:
            old=json.loads(REPORT.read_bytes())
            check(old)
            for x,y in zip(old["cases"],d["cases"]):
                require(all(x[k]==y[k] for k in FIELDS+["tables"]),"changed scan")
    else:
        d=json.loads(REPORT.read_bytes())
        check(d)
    print("Matched",d["groups"],"groups,",d["totals"])
