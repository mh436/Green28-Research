"""Replay the R15 small-gap certificates in standard Python. Optional regeneration uses one SAT process at a time."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

CASES = ((3, (12,)), (4, (14, 15)), (5, (16, 17)))
BASE_HASHES = {"finite_encoding.py":"60e63469ecd3a4c8ee9d23eb4c4db2146a7387abf823bff0440c9de9adbf9472",
               "check_finite.py":"b8faaf807c7c89e7a08aadfdfabbf5ba82c6b6ac4790e0f7b585874e09b07f7d"}
def digest(b): return sha256(b).hexdigest()
def require(ok, why):
    if not ok: raise ValueError(why)

def formula(m, n, holes):
    """Construct semantic clauses in the literal order of R06 Encoding.lean, with the gap clauses appended."""
    def row(k): return range(max(0,k-n),min(m,k)+1)
    atoms = [(a,i) for a1,a2,d in (("ap","au",m),("bp","bu",n)) for i in range(d+1) for a in (a1,a2)]
    atoms.extend(("frac",i) for i in range(m+1))
    atoms.extend(("pair",i,k-i) for k in range(m+n+1) for i in row(k))
    table = {a:i for i,a in enumerate(atoms,1)}
    def at(*atom): return table[atom]
    cs = []
    for pos,unit,d in (("ap","au",m),("bp","bu",n)):
        cs.extend([[-at(unit,i),at(pos,i)] for i in range(d+1)])
        cs.extend([[at(unit,0)],[at(unit,d)]])
    def conj(h,a,b): return [[-h,a],[-h,b],[h,-a,-b]]
    for i in range(m+1):
        cs.extend(conj(at("frac",i),at("ap",i),-at("au",i)))
    cs.append([at("frac",i) for i in range(m+1)])
    for k in range(m+n+1):
        for i in row(k):
            cs.extend(conj(at("pair",i,k-i),at("ap",i),at("bp",k-i)))
        for i in row(k):
            others = [at("pair",j,k-j) for j in row(k) if j!=i]
            neg = -at("pair",i,k-i)
            cs.extend([[neg,at("au",i),*others],[neg,at("bu",k-i),*others]])
            cs.extend([[-at("au",i),-at("bu",k-i),-z] for z in others])
    extra = [[-at("ap",i),-at("bp",k-i)] for k in holes for i in row(k)]
    return len(atoms),cs,extra

def dimacs(variables, clauses):
    return (f"p cnf {variables} {len(clauses)}\n"+"".join(" ".join(map(str,c))+" 0\n" for c in clauses)).encode("ascii")

def steps(variables, initial, raw, simplify=False):
    """Check hinted reverse-unit propagation. Backward trimming keeps only dependencies of the final contradiction."""
    db = {i:c for i,c in enumerate(initial,1)}
    proofs = {}
    previous = len(db)
    empty = None
    for line in raw.splitlines():
        w = line.split()
        if not w: continue
        require(len(w)>=3 and w[-1]==b"0","missing terminator")
        if w[1]==b"d":
            for key in map(int,w[2:-1]): db.pop(key,None)
            continue
        a=list(map(int,w))
        idx=a[0]; end=a.index(0,1); c=a[1:end]; hints=a[end+1:-1]
        require(empty is None and idx>previous and len(c)==len(set(c)) and all(0<abs(l)<=variables and -l not in c for l in c),"illegal RUP clause")
        previous=idx
        known={-l for l in c}
        deriv=[];needed=None
        for pos,reason in enumerate(hints):
            require(reason>0 and reason in db,"bad reference")
            old=db[reason]
            missing=[l for l in old if -l not in known]
            require(known.isdisjoint(old) and len(missing)<=1,"hint is neither unit nor conflict")
            if not missing:
                require(pos==len(hints)-1,"trailing hints")
                needed={-l for l in old}
                break
            l,=missing
            deriv.append((l,reason,[-v for v in old if v!=l]))
            known.add(l)
        require(needed is not None,"missing contradiction")
        if simplify:
            keep=[hints[-1]]
            for lit,reason,deps in reversed(deriv):
                if lit in needed:
                    needed.remove(lit)
                    needed.update(deps)
                    keep.append(reason)
            require(needed<={-l for l in c},"incomplete sliced RUP chain")
            hints=list(reversed(keep))
        proofs[idx]=(c,hints)
        db[idx]=c
        if not c: empty=idx
    require(empty is not None,"missing empty conclusion")
    if not simplify: return len(proofs)
    live={empty}
    kept=[]
    for idx,(c,hh) in reversed(proofs.items()):
        if idx in live:
            kept.append((idx,c,hh))
            live.update(k for k in hh if k>len(initial))
    encoded="".join(" ".join(map(str,[idx,*c,0,*hh,0]))+"\n" for idx,c,hh in reversed(kept))
    return len(proofs),encoded.encode("ascii")

def archived_baseline(path):
    if path is None: return None
    folder=path/"R02/repro"
    for name in BASE_HASHES:
        require(digest((folder/name).read_bytes())==BASE_HASHES[name],"published R02 file "+name)
    sys.path.insert(0,str(folder))
    from finite_encoding import SupportCNF
    from check_finite import lrat
    return SupportCNF,lrat

def compare_baseline(baseline,m,n,holes,v,core,extra):
    if baseline is not None:
        b=baseline[0](m,n)
        ext=[[-b.left[i][0],-b.right[k-i][0]] for k in holes for i in range(max(k-n,0),min(m,k)+1)]
        require(v==b.variables and core==b.clauses and extra==ext,"Lean-spec encoding differs from original R02 generator")

def relaxed_ok(m,n,holes,words):
    a,b=words
    if len(a)!=m+1 or len(b)!=n+1 or a[0]!=a[-1] or b[0]!=b[-1] or a[0]!=b[0] or a[0]!="1" or "f" not in a or set(a+b)-set("01f"): return False
    for k in range(m+n+1):
        pairs=[(a[i],b[k-i]) for i in range(max(0,k-n),min(m,k)+1) if a[i]!="0" and b[k-i]!="0"]
        if k in holes and pairs: return False
        if len(pairs)==1 and pairs[0]!=("1","1"): return False
        if len(pairs)>1 and ("1","1") in pairs: return False
    return True

def solve(solver,folder,v,cs):
    cnf=folder/"case.cnf"; trace=folder/"case.lrat"
    cnf.write_bytes(dimacs(v,cs))
    res=subprocess.run([str(solver),"--plain","--lrat","--no-binary","-q",str(cnf),str(trace)],capture_output=True,timeout=60)
    require(res.returncode in (10,20),"SAT solver exited unexpectedly")
    return res,trace

def build(dest,solver,baseline):
    from itertools import chain
    entries={};groups=[];controls=[]
    meta={"format":1,"solver":subprocess.check_output([str(solver),"--version"]).decode().strip(),
          "solver_sha256":digest(solver.read_bytes()),"baseline_files":BASE_HASHES,"pairs":groups,"relaxation_controls":controls}
    with TemporaryDirectory() as temp:
        folder=Path(temp)
        for g,holes in CASES:
            total=5*g+10
            for m in range(5,2*g+6):
                n=total-m; v,core,extra=formula(m,n,holes); cs=core+extra
                compare_baseline(baseline,m,n,holes,v,core,extra)
                res,trace=solve(solver,folder,v,cs)
                require(res.returncode==20,"unexpected satisfying assignment")
                full,small=steps(v,cs,trace.read_bytes(),True)
                count=steps(v,cs,small)
                name=f"proofs/{m:02}-{n:02}.lrat"
                entries[name]=small
                groups.append(dict(g=g,total=total,m=m,n=n,holes=list(holes),variables=v,core_clauses=len(core),gap_clauses=len(extra),
                                   dimacs_sha256=digest(dimacs(v,cs)),raw_steps=full,retained_steps=count,clause_bytes=len(small),trace=name,trace_sha256=digest(small)))
            for removed in holes:
                kept=tuple(k for k in holes if k!=removed)
                for m in range(5,2*g+6):
                    n=total-m; v,core,extra=formula(m,n,kept)
                    res,_=solve(solver,folder,v,core+extra)
                    if res.returncode!=10: continue
                    pos={int(x) for x in chain.from_iterable(line.split()[1:] for line in res.stdout.decode().splitlines() if line.startswith("v "))}
                    def word(start,degree):
                        return "".join("1" if start+2*i+1 in pos else "f" if start+2*i in pos else "0" for i in range(degree+1))
                    words=[word(1,m),word(2*(m+1)+1,n)]
                    require(relaxed_ok(m,n,kept,words) and not relaxed_ok(m,n,holes,words),"relaxation model")
                    controls.append(dict(g=g,m=m,n=n,removed=removed,kept=list(kept),words=words));break
                else: raise ValueError("could not find the expected relaxation control")
    entries["index.json"]=(json.dumps(meta,indent=2)+"\n").encode()
    with ZipFile(dest,"w") as z:
        for name,b in sorted(entries.items()):
            zi=ZipInfo(name,(1980,1,1,0,0,0));zi.create_system=3;zi.external_attr=0o100644<<16
            z.writestr(zi,b,compress_type=ZIP_DEFLATED,compresslevel=9)
    dest.with_suffix(dest.suffix+".sha256").write_bytes((digest(dest.read_bytes())+"  "+dest.name+"\n").encode())

def verify(path,baseline):
    checksum=digest(path.read_bytes())
    side=path.with_suffix(path.suffix+".sha256")
    if side.is_file():require(side.read_text().split()==[checksum,path.name],"outer checksum")
    with ZipFile(path) as z:
        meta=json.loads(z.read("index.json")); cases=meta["pairs"];controls=meta["relaxation_controls"]
        require(meta["format"]==1 and meta["baseline_files"]==BASE_HASHES,"format or baseline")
        require([(r["g"],r["m"],r["n"],tuple(r["holes"])) for r in cases]==[(g,m,5*g+10-m,hs) for g,hs in CASES for m in range(5,2*g+6)],"complete exact range")
        require(len(z.namelist())==len(cases)+1 and set(z.namelist())=={"index.json",*(r["trace"] for r in cases)},"archive inventory")
        report={}
        for r in cases:
            m,n,holes=r["m"],r["n"],r["holes"]
            v,core,extra=formula(m,n,holes); cs=core+extra
            compare_baseline(baseline,m,n,holes,v,core,extra)
            trace=z.read(r["trace"])
            require((v,len(core),len(extra),m+n)==(r["variables"],r["core_clauses"],r["gap_clauses"],r["total"]) and digest(dimacs(v,cs))==r["dimacs_sha256"] and digest(trace)==r["trace_sha256"] and len(trace)==r["clause_bytes"],"formula and proof identity")
            count=steps(v,cs,trace)
            require(count==r["retained_steps"] and 0<count<=r["raw_steps"],"proof count")
            if baseline is not None: require(count==baseline[1](cs,trace,v),"second RUP checker count")
            s=report.setdefault(m+n,Counter())
            s.update({"pairs":1,"untrimmed_steps_recorded":r["raw_steps"],"verified_steps":count})
        require([(c["g"],c["removed"]) for c in controls]==[(g,k) for g,hs in CASES for k in hs],"missing relaxation control")
        for c in controls:
            g,m,n=c["g"],c["m"],c["n"];hs=dict(CASES)[g]
            require(m+n==5*g+10 and 5<=m<=2*g+5 and c["kept"]==[k for k in hs if k!=c["removed"]] and relaxed_ok(m,n,c["kept"],c["words"]) and not relaxed_ok(m,n,hs,c["words"]),"bad Boolean relaxation control")
        # In the unlisted longer short-factor splits, its own degree is a zero of the product.
        for g,hs in CASES:
            require(all(m in hs for m in range(2*g+6,(5*g+10)//2+1)),"uncovered short-factor degree")
        return {"by_degree":report,"total_pairs":len(cases),"verified_rup_steps":sum(r["retained_steps"] for r in cases),"relaxation_controls":len(controls),"sha256":checksum}

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("certificate",type=Path)
    ap.add_argument("--baseline",type=Path,help="also compare the published R02 generator and replay its RUP checker")
    ap.add_argument("--generate",type=Path,metavar="CADICAL",help="regenerate proofs and sidecar before replay")
    args=ap.parse_args()
    baseline=archived_baseline(args.baseline)
    if args.generate: build(args.certificate,args.generate.resolve(),baseline)
    print(json.dumps(verify(args.certificate,baseline),indent=2))
