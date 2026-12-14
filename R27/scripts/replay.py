"""Verify the arithmetic roots and the propositional proof. No solver imports."""
from collections import Counter
from functools import reduce
from itertools import combinations, product
from math import gcd
from pathlib import Path
import argparse, gzip, hashlib, json, time
from rup_check import verify
from patterns import row_clause, TABLES

ROOT = Path(__file__).resolve().parents[1]
PAIRS = [(r,c) for r in range(3,19) for c in range(r,19) if r+c<=16 and c+2*r<=20]
assert len(PAIRS)==29
def need(p,err):
    if not p: raise ValueError(err)

def norm(row):
    g=reduce(gcd,row) or 1
    return tuple(v//g for v in row)

def eliminate(row,pivot,k):
    if not row[k]:return row
    z=pivot[k]
    return norm([a*abs(z)-b*row[k]*(1 if z>0 else -1) for a,b in zip(row,pivot)])

def impossible(rows,neq,d):
    # Each gap variable is strictly positive. All other constraints are homogeneous.
    # Eliminate equalities by integer multiples with positive scale on inequalities.
    pos={tuple(int(i==j) for i in range(d)) for j in range(d)}
    while rows:
        row=rows.pop()
        if not any(row):continue
        k=min((i for i,v in enumerate(row) if v),key=lambda i:abs(row[i]))
        rows=[eliminate(x,row,k) for x in rows]
        pos={eliminate(x,row,k) for x in pos}
        neq=[eliminate(x,row,k) for x in neq]
    if any(not any(x) for x in neq):return "span"
    # Discard remaining disequalities. Contradiction in this relaxation suffices.
    while pos:
        if any(max(x)<=0 or tuple(-v for v in x) in pos for x in pos):return "positive"
        if all(min(x)>=0 for x in pos):break
        k=min((j for j in range(d) if any(x[j] for x in pos)),
              key=lambda j:sum(x[j]<0 for x in pos)*sum(x[j]>0 for x in pos))
        plus=[x for x in pos if x[k]>0]
        minus=[x for x in pos if x[k]<0]
        pos={x for x in pos if not x[k]}|{eliminate(x,y,k) for x in plus for y in minus}
    raise ValueError("Uncertified linear clause")

def check_roots(data):
    r,c,K=(data[k] for k in ("r","c","K"))
    slack=K+1-r-c
    names=data["names"]; ids={tuple(t):i for i,t in enumerate(names) if i}
    need(len(ids)+1==len(names),"Aliased atom")
    def cell(i,j):
        need(type(i)==type(j)==int and 0<=i<r and 0<=j<c,"Bad cell")
    steps={}
    for tag,*args in names[1:]:
        if tag=="e":
            i,j,k,l=args
            cell(i,j);cell(k,l);need(i<k and j>l,"Noncrossing equality")
            steps[ids[(tag,*args)]]=tuple([int(i<=h<k) for h in range(r-1)]+[-int(l<=h<j) for h in range(c-1)])
        elif tag=="ge":
            i,j,h=args;cell(i,j);need(type(h)==int and i+j<h<=i+j+slack,"Bad threshold")
        else:
            i,=args
            need(tag in ("a","b") and type(i)==int and 0<=i<(r if tag=="a" else c),"Bad unit flag")
    def eq(z,w):
        z,w=sorted((z,w))
        return ids["e",*z,*w]
    def incident(z):
        i,j=z
        return {eq(z,(k,l)) for k in range(r) for l in range(c) if (i-k)*(j-l)<0}
    def flag(a,i):return ids[a,i]
    def threshold(z,h,sign):
        cell(*z)
        if h<=sum(z) or h>sum(z)+slack:
            need((h<=sum(z))!=(sign==1),"Trivial root")
            return []
        return [sign*ids["ge",*z,h]]
    def root(rule,cl):
        tag,*v=rule
        if tag=="unit":
            atom,=v;a,i=names[atom]
            need(a in ("a","b") and i in (0,(r if a=="a" else c)-1),"Not an end")
            return [atom]
        if tag=="frac":
            a,=v;need(a in ("a","b"),"Bad factor")
            return [-flag(a,i) for i in range(1,(r if a=="a" else c)-1)]
        if tag=="capdist":
            z,w=v;need(abs(sum(z)-sum(w))>slack,"Rank windows meet")
            return [-eq(z,w)]
        if tag=="unitneq":
            z,w=v;i,j=z
            return [-flag("a",i),-flag("b",j),-eq(z,w)]
        if tag in ("mateA","mateB"):
            i,j=v;cell(i,j)
            return [flag("a",i) if tag=="mateA" else flag("b",j),*incident((i,j))]
        if tag in ("first","last"):
            i,j=v;need(0<i<r-1 and 0<j<c-1,"Not internal")
            low=tag=="first"
            prefix=[-flag(a,p) for a,u,size in (("a",i,r),("b",j,c))
                    for p in (range(1,u) if low else range(u+1,size-1))]
            return [flag("a",i),flag("b",j),*prefix,eq((0,j),(i,0)) if low else eq((i,c-1),(r-1,j))]
        if tag=="weight":
            i,j,k,l,u,w=v
            e=eq((i,l),(k,j));f=eq((i,w),(u,j))
            return [-flag("a",k),-flag("b",l),flag("a",u),flag("b",w),-e,-f,
                    *(incident((i,l))-{e}),*(incident((i,w))-{f})]
        if tag=="parallel":
            flip,=v
            need((r,c) in TABLES and flip in (0,1),"Unrecognized parallel rule")
            return row_clause(r,c,flip,ids)
        if tag=="nest":
            z,h=v;return threshold(z,h+1,-1)+threshold(z,h,1)
        if tag=="advance":
            z,w,h=v;need(z!=w and all(i<=j for i,j in zip(z,w)),"No strict order")
            return threshold(z,h,-1)+threshold(w,h+1,1)
        if tag in ("eqge","same"):
            e,z,w,h=v;need(e==eq(z,w),"Wrong sum equality")
            if tag=="eqge":return [-e]+threshold(z,h,-1)+threshold(w,h,1)
            return [e]+[v for p in (z,w) for v in threshold(p,h,-1)+threshold(p,h+1,1)]
        if tag=="lin":
            need(v==[cl],"Wrong arithmetic annotation")
            reason=impossible([steps[-x] for x in cl if x<0],[steps[x] for x in cl if x>0],r+c-2)
            by_kind["lin_"+reason]+=1
            return cl
        raise ValueError("Bad rule: "+tag)
    by_kind=Counter()
    for idx,rule,cl in data["base"]:
        expected=root(rule,cl)
        need(set(expected)==set(cl),("Incorrect root",r,c,idx))
        by_kind[rule[0]]+=1
    return dict(sorted(by_kind.items()))

def replay(path,r,c):
    raw=path.read_bytes();d=json.loads(gzip.decompress(raw))
    need((d["r"],d["c"],d["K"])==(r,c,18),"Wrong sector")
    counts=check_roots(d)
    additions=verify(d)
    return dict(r=r,c=c,sha256=hashlib.sha256(raw).hexdigest(),roots=len(d["base"]),
                additions=additions,hints=sum(len(x[2]) for x in d["steps"]),kinds=counts)

def all_sectors(folder,verbose=False):
    rows=[]
    for r,c in PAIRS:
        if (r,c)==(3,3):continue
        row=replay(folder/f"{r:02}-{c:02}-k18.json.gz",r,c)
        if verbose:print(r,c,row['roots'],row['additions'],flush=True)
        rows.append(row)
    return dict(cap=18,analytic=[[3,3]],sectors=rows,
                totals={k:sum(x[k] for x in rows) for k in ("roots","additions","hints")},
                by_rule=dict(sorted(sum((Counter(x['kinds']) for x in rows),Counter()).items())))

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--record",action="store_true")
    cli.add_argument("--verbose",action="store_true")
    opts=cli.parse_args()
    start=time.monotonic()
    summary=all_sectors(ROOT/"evidence",opts.verbose)
    output=ROOT/"evidence"/"sectors.json"
    if opts.record:output.write_bytes((json.dumps(summary,indent=2,sort_keys=True)+"\n").encode())
    else:need(json.loads(output.read_bytes())==summary,"Replay differs")
    print(len(PAIRS),"pairs including the analytic 3 by 3 case",summary["totals"],summary["by_rule"],
          "elapsed",round(time.monotonic()-start,3))
