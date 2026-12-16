"""An independent rank traversal for four rows. Integer equalities and strict Fourier--Motzkin."""
from itertools import combinations
from functools import lru_cache
from math import gcd
from collections import Counter
import json
from check import ROOT, require, save

def primitive(a):
    g=gcd(*a)
    return a if g<2 else tuple(z//g for z in a)

def cancel(a,b,j):
    # b[j]>0. Exact substitution for a free ordered rank. Preserve signs.
    return primitive(tuple(b[j]*x-a[j]*y for k,(x,y) in enumerate(zip(a,b)) if k!=j))

@lru_cache(4096)
def feasible(fs):
    """All rows > 0. Unknowns here are unrestricted real numbers."""
    if not fs:return True
    n=len(fs[0])
    if any(not any(v) for v in fs):return False
    if all(sum(v)>0 for v in fs):return True
    if any(tuple(-x for x in v) in fs for v in fs):return False
    j=min(range(n),key=lambda k:sum(v[k]>0 for v in fs)*sum(v[k]<0 for v in fs))
    new={v[:j]+v[j+1:] for v in fs if not v[j]}
    for u in fs:
        if u[j]>0:
            for v in fs:
                if v[j]<0:new.add(cancel(v,u,j))
    return feasible(tuple(sorted(new)))

def minus(a,b):return tuple(x-y for x,y in zip(a,b))
def plus(a,b):return tuple(x+y for x,y in zip(a,b))

@lru_cache(4096)
def extend(Z,equalities):
    # Z is the list of cumulative positions expressed in free variables.
    # An all-axis rank is one new unrestricted variable above the current top.
    if not equalities:
        return tuple(z+(0,) for z in Z)+((0,)*len(Z[0])+(1,),)
    a,b=equalities[0]
    Z=Z+(plus(Z[a],Z[b]),)
    for i,j in equalities[1:]:
        f=minus(plus(Z[i],Z[j]),Z[-1])
        if any(f):
            k=next(j for j in reversed(range(len(f))) if f[j])
            if f[k]<0:f=tuple(-x for x in f)
            # Same denominator for all positions, including zero. Do not
            # separately normalize the positions after substitution.
            vals=[tuple(f[k]*x-a[k]*y for l,(x,y) in enumerate(zip(a,f)) if l!=k) for a in Z]
            g=gcd(*(v for a in vals for v in a))
            if not g:return None
            Z=tuple(tuple(x//g for x in a) for a in vals)
    ineq=tuple(sorted({primitive(minus(v,u)) for u,v in zip(Z,Z[1:])}))
    return Z if feasible(ineq) else None

def search(c):
    cap=25
    sizes=[s for s in (24,25) if 8+c<=s+2]
    # With four rows only the first and last rows are units.
    # Non-unit rows 1 and 2 form a chain of length c+1.
    mmax=min(c-2,(cap-c-1)//2)
    ranks=[[-1]*c for _ in range(4)]
    ranks[0][0]=0
    hist=Counter()
    result=[]
    def dfs(a,flags,Z):
        hist["entered"]+=1
        h=len(Z)
        if a[-1]==c:
            if h in sizes:
                require(flags[0]==flags[-1]==1 and flags.count(0)>=2,"endpoints")
                result.append((h,9,sum(x<<i for i,x in enumerate(flags)),*(q for row in ranks for q in row)))
            return
        if h>=cap:return
        mandatory=sum(flags)+int(len(flags)<c)
        if mandatory>mmax:return
        todo=4*c-sum(a)
        if h+todo<min(sizes):return
        # Mandatory unit cells are in row 0 and row 3. Longest chain of other cells.
        u=2*mandatory-sum(flags)-sum(flags[:a[-1]])
        paths=[0]*(c+1)
        for i in range(4):
            for j in range(a[i],c):
                unit=i in (0,3) and (j==c-1 or (j<len(flags) and flags[j]))
                paths[j+1]=max(paths[j+1],paths[j])+int(not unit)
        if h+u+paths[c]>cap:return
        avail=[i for i in range(4) if a[i]<c and (i==0 or a[i]<a[i-1])]
        for length in range(1,len(avail)+1):
            for rows in combinations(avail,length):
                unit=int(length==1)
                if unit and rows[0] in (1,2):continue
                if 0 in rows and a[0]==c-1 and not unit:continue
                if 3 in rows and flags[a[3]]!=unit:continue
                b=list(a)
                for i in rows:
                    ranks[i][a[i]]=h
                    b[i]+=1
                ties=tuple((ranks[i][0],ranks[0][a[i]]) for i in rows if i and a[i])
                ZZ=extend(Z,ties)
                if ZZ is None:
                    hist["infeasible"]+=1
                    continue
                dfs(tuple(b),flags+(unit,) if 0 in rows else flags,ZZ)
    dfs((1,0,0,0),(1,),((),))
    require(len(set(result))==len(result),"duplicate path")
    return sorted(result),dict(hist)

def probe(groups=range(8,20)):
    allcases=[]
    for c in groups:
        actual,counts=search(c)
        ref=[]
        for s in (24,25):
            for item in json.loads((ROOT/"external"/f"proof{s}.json").read_bytes()):
                if item["case"][:2]!=[4,c] or item["already_r29"]:continue
                t=item["table"]
                ranks=[t["sums"].index(x+y) for x in t["X"] for y in t["Y"]]
                ref.append((s,9,sum(x<<i for i,x in enumerate(t["unitsY"])),*ranks))
        require(actual==sorted(ref),"independent search 4x"+str(c))
        allcases.append(dict(r=4,c=c,counts=counts,leaves=[list(v) for v in actual]))
    return allcases

if __name__=="__main__":
    v=probe()
    require(v==json.loads((ROOT/"evidence/probe.json").read_bytes()),"probe evidence")
    print([(a["c"],a["counts"],len(a["leaves"])) for a in v])
