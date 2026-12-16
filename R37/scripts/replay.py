"""Link the exact pattern lists printed by Lean to actual rank fibers, including multiplicities."""
import json,re
from collections import Counter
from check import ROOT,require,digest

def read(data,k):
    return json.loads(data[k])

def printed(data):
    text=data["logs/audit.txt"].decode()
    patterns=[]
    for round_,name,start,end in [(31,"catalog",0,25),(37,"extra",25,58)]:
        body=text.split(f"def Green28R{round_}.{name} : List Green28R31.Pattern :=\n")[1].split("\ndef ")[0]
        keys=sorted(map(int,re.findall(rf"Green28R{round_}\.shape(\d\d)",body)))
        require(keys==list(range(start,end)),"printed members")
        for n in keys:
            raw=text.split(f"def Green28R{round_}.shape{n:02d} : Green28R31.Pattern :=\n")[1]
            pat,_=json.JSONDecoder().raw_decode(raw)
            patterns.append(pat)
    require("def Green28R37.family : List Green28R31.Pattern :=\nGreen28R31.catalog ++ Green28R37.extra\n" in text,"printed append")
    return patterns

def match(t,p,z):
    X,Y=t["X"],t["Y"]
    flags=t["unitsX"]+t["unitsY"]
    ids=z["letters"]
    require(all(0<=i<len(flags) and not flags[i] for i in ids),"assignment not fractional")
    require(len(z["ranks"])==len(p)>0,"all rows used")
    for k,row in zip(z["ranks"],p):
        require(0<=k<len(t["sums"]),"rank index")
        n=t["sums"][k]
        # Use exponents directly. Never reduce equal products to a set.
        fiber=[tuple(i for i in (i0,len(X)+j) if not flags[i])
               for i0,x in enumerate(X) for j,y in enumerate(Y) if x+y==n]
        require(all(0<=i<len(ids) for word in row for i in word),"letter index")
        marked=Counter(tuple(sorted(ids[i] for i in word)) for word in row)
        require(fiber and Counter(fiber)==marked,"incorrect full convolution class")
        require(Counter(fiber[:-1])!=marked,"deleted cell accepted")

def validate(data,full=False):
    seq=printed(data)
    prior=read(data,"evidence/R31-index.json")
    current=read(data,"evidence/links.json")
    require(seq==current["patterns"] and seq[:25]==prior["patterns"],"patterns versus actual Lean output")
    old={(x["s"],x["i"]):x for x in prior["links"]}
    index={(x["s"],x["i"]):x for x in current["links"]}
    count=0
    for s in range(20,24):
        tables=[t for r,c,group in read(data,f"evidence/prior{s}.json") for t in group]
        for i,t in enumerate(tables):
            z=old[s,i]
            require(0<=z["pattern"]<25,"previous catalogue")
            match(t,seq[z["pattern"]],z)
            count+=1
    require(count==236,"previous tables")
    observed=set()
    rows={}
    for s in (24,25):
        tables=read(data,f"external/proof{s}.json")
        matched=Counter()
        for i,v in enumerate(tables):
            t=v["table"]
            if min(t["unitsX"].count(0),t["unitsY"].count(0))==1:continue
            z=index[s,i]
            require(0<=z["pattern"]<58,"new catalogue")
            match(t,seq[z["pattern"]],z)
            observed.add((s,i))
            matched["inherited" if z["pattern"]<25 else "new"]+=1
        rows[s]=dict(matched)
    require(observed==set(index) and len(index)==len(current["links"])==642,"new tables")
    probes=read(data,"evidence/probe.json")
    require([v["c"] for v in probes]==list(range(8,20)),"four row groups")
    for v in probes:
        c=v["c"]
        expect=[]
        for s in (24,25):
            for z in read(data,f"external/proof{s}.json"):
                t=z["table"]
                if z["already_r29"] or len(t["X"])!=4 or len(t["Y"])!=c:continue
                mask=lambda f:sum(2**j for j,i in enumerate(f) if i)
                expect.append([s,mask(t["unitsX"]),mask(t["unitsY"])]+[t["sums"].index(x+y) for x in t["X"] for y in t["Y"]])
        require(v["r"]==4 and v["counts"]["entered"]>0 and sorted(expect)==v["leaves"],"independent enumeration")
    samples=read(data,"logs/samples.json")["samples"]
    require(len(samples)==8 and {(a["arm"],a["r"],a["c"]) for a in samples}==
        {(x,r,c) for x in ("rank25","rays25") for r,c in [(4,8),(4,16),(5,13),(6,7)]},"C samples")
    for a in samples:
        raw=data["external/{arm}/case{r:02}-{c:02}.txt".format(**a)]
        key="ranks25" if a["arm"]=="rank25" else "rays25"
        require(a["byte_equal"] and digest(raw)==a["actual"] and digest(data[f"external/{key}.c"])==a["source"],"C sample binding")
    reviewer=read(data,"logs/reviewer-replay.json")
    require(all(digest(data["external/"+n])==v for n,v in reviewer["byte_equal"].items()),"reviewer replay")
    if full:
        from geometry import check
        from make import generate
        from probe import probe
        require(check()==read(data,"evidence/geometry.json"),"geometry")
        for path,raw in generate().items():require(data[path]==raw,"regeneration "+path)
        require(probe([16])==[v for v in probes if v["c"]==16],"independent quick search")
    return dict(previous=count,printed=len(seq),application=rows,negative_matches=count+len(index))

if __name__=="__main__":
    from archive import payload
    print(validate(payload(),True))
