"""Read-only checks of support geometry and of the discrete-to-Lean boundary."""
from collections import Counter, defaultdict
from functools import reduce
from math import gcd
from pathlib import Path
import json, subprocess, sys
from check import PARENT,ROOT,require,save,digest

E=ROOT/"evidence"
Q=E/"reviewer"

def kernel_dimension(classes,r,c):
    """Eliminate directly on the two axes, independently of gap coordinates."""
    k=r+c-2
    piv={}
    for block in classes.values():
        i,j=block[0]
        for a,b in block[1:]:
            row=[0]*k
            for t,sign in ((a,1),(i,-1)):
                if t:row[t-1]+=sign
            for t,sign in ((b,1),(j,-1)):
                if t:row[r+t-2]+=sign
            while any(row):
                h=next(i for i,x in enumerate(row) if x)
                if h not in piv:
                    g=reduce(gcd,row)
                    piv[h]=[x//g for x in row]
                    break
                row=[piv[h][h]*x-row[h]*y for x,y in zip(row,piv[h])]
    return k-len(piv)

def blocks(x,y):
    rows=defaultdict(list)
    for i,a in enumerate(x):
        for j,b in enumerate(y):
            rows[a+b].append((i,j))
    return {z:rows[z] for z in sorted(rows)}

def key(t,reverse=False):
    x,y,u,v=[t[n] for n in ("X","Y","unitsX","unitsY")]
    if reverse:
        x,y=[x[-1]-i for i in x[::-1]],[y[-1]-i for i in y[::-1]]
        u,v=u[::-1],v[::-1]
    return tuple(map(tuple,(x,y,u,v)))

def scope(r,c,s):
    return 19<=s<=23 and 4<=r<=c and 2*r+c<=s+2 and 11<=r+c and (s<21 or 12<=r+c)

def check_occurs(t,link,patterns):
    """Read every cell of every cited sum, with multiplicity. The renaming is total
    on the indices used by the pattern and extends constantly elsewhere."""
    x,y,u,v=key(t)
    m=link["letters"]
    require(m and all(0<=i<len(x)+len(y) and not (u+v)[i] for i in m),"letter")
    rows=list(blocks(x,y).values())
    pattern=patterns[link["pattern"]]
    require(len(link["ranks"])==len(pattern),"row count")
    for template,k in zip(pattern,link["ranks"]):
        require(0<=k<len(rows),"rank")
        expected=Counter(tuple(sorted(m[z] for z in word)) for word in template)
        actual=Counter(tuple([i]*(1-u[i])+[j+len(x)]*(1-v[j])) for i,j in rows[k])
        require(actual==expected,"different row")

def reject(fn,kind):
    try:fn()
    except ValueError as exc:
        require(str(exc)==kind,("wrong reason",str(exc),kind))
        return
    raise ValueError("mutation accepted")

def measure():
    incoming=json.loads((E/"initial-check.json").read_bytes())
    replay=subprocess.check_output([sys.executable,"-X","utf8","-S","-B",str(Q/"support_replay.py"),
                                    "19","20","21","22","23"])
    require(incoming["parent"]==PARENT and incoming["cases"]==[json.loads(z) for z in replay.splitlines()],"replay")
    patterns=json.loads((E/"patterns.json").read_bytes())
    require(len(patterns["patterns"])==25,"pattern count")
    links={(e["s"],e["i"]):e for e in patterns["links"]}
    require(len(links)==len(patterns["links"])==252,"links")
    use=Counter()
    results=[]
    for s in range(19,24):
        data=json.loads((Q/f"full{s}.json").read_bytes())
        groups=[q for q in data["coverage"] if scope(q["r"],q["c"],s)]
        ts=[t for q in data["coverage"] for t in q["tables"]]
        all_keys={key(t) for t in ts}
        require(len(ts)==len(all_keys),"duplicated representative")
        active=0
        used=set()
        for i,t in enumerate(ts):
            x,y,u,v=key(t)
            require(key(t,True) in all_keys and key(t,True)!=key(t),"mirror")
            r,c=len(x),len(y)
            active+=int(scope(r,c,s) and u.count(0)>=2 and v.count(0)>=2)
            a=blocks(x,y)
            require(list(a)==t["sums"] and len(a)==s and gcd(*x,*y)==1,"representative")
            require(kernel_dimension(a,r,c)==1,"rank from axes")
            for flip in (False,True):
                X,Y,U,V=key(t,flip)
                ax,by=U.index(0),V.index(0)
                require(X[ax]==Y[by] and set(blocks(X,Y)[X[ax]])=={(ax,0),(0,by)},"end contact")
            factor=10**40+3*i+s
            lifted=blocks([factor*z+27 for z in x],[factor*z+83 for z in y])
            require(list(a.values())==list(lifted.values()),"large shifts")
            witness=links[s,i]
            used.add(witness["pattern"])
            use[witness["pattern"]]+=1
            check_occurs(t,witness,patterns["patterns"])
            bad=dict(witness,ranks=[0]+witness["ranks"][1:])
            reject(lambda:check_occurs(t,bad,patterns["patterns"]),"different row")
            bad=dict(witness,letters=[0]+witness["letters"][1:])
            reject(lambda:check_occurs(t,bad,patterns["patterns"]),"letter")
        results.append(dict(s=s,groups=len(data["coverage"]),active_groups=len(groups),tables=len(ts),
                     active_tables=active,reflected_pairs=len(ts)//2,max_degree=max(t["sums"][-1] for t in ts),
                     patterns=sorted(used)))
    require(set(use)==set(range(25)),"unused entry")
    require(kernel_dimension(blocks([0,1],[0,3]),2,2)==2,"free spacing")
    require(kernel_dimension(blocks([0,2],[0,2]),2,2)==1,"forced spacing")
    return dict(tables=len(links),sizes=results,active_groups=sum(z["active_groups"] for z in results),
        active_tables=sum(z["active_tables"] for z in results),pattern_frequency=[use[i] for i in range(25)],
        dimension_one_checks=252,first_and_last_contacts=504,large_shift_checks=252,
        changed_rows_rejected=252,changed_letters_rejected=252,reviewer_negatives=252,
        toy_nullities=[2,1],reviewer_inputs={f.name:digest(f.read_bytes()) for f in Q.glob("*") if f.is_file()})

if __name__=="__main__":
    d=measure()
    save(E/"controls.json",d)
    print(d["sizes"],d["active_groups"],d["active_tables"])
