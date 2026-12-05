"""Enumerate exactly seventeen occupied integer sums, with R16's unit and path bounds."""
import argparse
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import combinations,product
import gzip
import importlib.util
import json
from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[1]
if not __debug__:
    raise SystemExit("Run this exact checker with Python assertions enabled.")
def module(file,name):
    spec=importlib.util.spec_from_file_location(name,file)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def encode(o):return (json.dumps(o,separators=(",",":"),sort_keys=True)+"\n").encode()

def enumerate_tables(parent,stored=None,z3dir=None):
    F=module(parent/"review/Green28-R16-support-check.py","prior_frontier")
    chain=module(parent/"scripts/chain_counts.py","prior_path")
    z3=None
    if z3dir is not None:
        sys.path.insert(0,str(z3dir.resolve()));import z3
    store={} if stored is None else {tuple(map(tuple,k)):v for k,v in stored}
    used=set();summary=[];survivors=[]
    for r in range(3,8):
        for c in range(r,16-r):
            counter=Counter()
            for a,b in product(F.flags(r),F.flags(c)):
                if chain.path_bound(a,b)>17:continue
                counter["flags"]+=1
                contact=[frozenset([(a.index(0),0),(0,b.index(0))]),
                         frozenset([(r-1-a[::-1].index(0),c-1),(r-1,c-1-b[::-1].index(0))])]
                end=(c,)*r
                @lru_cache(None)
                def nexts(state,left):
                    if not left or any(r-i+c-j-1>left for i,j in enumerate(state) if j<c):return ()
                    cells=[(i,j) for i,j in enumerate(state) if j<c and (not i or j<state[i-1])]
                    one=[z for z in cells if a[z[0]]*b[z[1]]]
                    frac=[z for z in cells if z not in one]
                    choices=[(z,) for z in one]+[s for n in range(2,len(frac)+1) for s in combinations(frac,n)]
                    result=[]
                    for group in choices:
                        picked=frozenset(group)
                        if any(picked&cc and picked!=cc for cc in contact):continue
                        row=list(state)
                        for i,j in group:row[i]+=1
                        result.append((group,tuple(row)))
                    return tuple(result)
                @lru_cache(None)
                def possible(state,left):
                    if state==end:return left==0
                    return any(possible(t,left-1) for _,t in nexts(state,left))
                def visit(st,left,ax,by,eqs,groups):
                    counter["prefixes"]+=1
                    if not left:
                        assert st==end
                        used.add(eqs)
                        if eqs not in store:
                            if z3 is None:raise ValueError("Missing terminal system")
                            try:store[eqs]=F.generate_witness(z3,16,eqs)
                            except ValueError as exc:
                                if str(exc)!="unresolved metric class":raise
                                gaps=z3.IntVector("gap",16);opt=z3.Optimize();opt.add(*[v>=1 for v in gaps])
                                opt.add(*[z3.Sum([w*v for w,v in zip(F.eqrow(16,q),gaps) if w])==0 for q in eqs])
                                opt.minimize(z3.Sum(gaps));assert opt.check()==z3.sat
                                store[eqs]={"gaps":[opt.model().eval(v).as_long() for v in gaps]}
                        w=store[eqs]
                        if "dual" in w:F.verify_dual(16,eqs,w["dual"]);counter["dual"]+=1;return
                        sums=F.verify_gaps(16,eqs,w["gaps"])
                        X=[sums[i] for i in ax];Y=[sums[i] for i in by]
                        actual=[[list((i,j)) for i in range(r) for j in range(c) if X[i]+Y[j]==s] for s in sums]
                        assert actual==[[list(z) for z in g] for g in groups] and len({x+y for x in X for y in Y})==17
                        assert all((len(g)==1)==any(a[i] and b[j] for i,j in g) for g in groups)
                        try: obstruction=list(F.domination(a,b,groups))
                        except ValueError:obstruction=None
                        survivors.append(dict(X=X,Y=Y,a=a,b=b,sums=sums,two_classes=obstruction))
                        counter["realizable"]+=1
                        return
                    h=17-left
                    for group,nxt in nexts(st,left):
                        if not possible(nxt,left-1):continue
                        rows=list(ax);cols=list(by);added=set()
                        for i,j in group:
                            if i==0:cols[j]=h
                            if j==0:rows[i]=h
                            if i*j:
                                v,u=sorted((ax[i],by[j]));assert 0<v<=u<h
                                added.add((v,u,h))
                        new=eqs+tuple(sorted(added))
                        if added and F.direct_cached(h,new):counter["positive_gap_obstructions"]+=1;continue
                        visit(nxt,left-1,rows,cols,new,groups+(group,))
                empty=(0,)*r
                if possible(empty,17):visit(empty,17,[-1]*r,[-1]*c,(),())
                possible.cache_clear();nexts.cache_clear()
            summary.append(dict(r=r,c=c,counts=dict(counter)))
            print(r,c,dict(counter),file=sys.stderr,flush=True)
    assert used==set(store)
    return dict(sizes=summary,terminal_systems=len(store),tables=survivors),[[list(k),v] for k,v in sorted(store.items())]

if __name__=="__main__":
    arg=argparse.ArgumentParser(description=__doc__);arg.add_argument("parent",type=Path)
    arg.add_argument("certificate",type=Path);arg.add_argument("summary",type=Path)
    arg.add_argument("--generate-with-z3",type=Path);a=arg.parse_args()
    prior=None if a.generate_with_z3 else json.loads(gzip.decompress(a.certificate.read_bytes()))
    result,cert=enumerate_tables(a.parent,prior,a.generate_with_z3)
    if a.generate_with_z3:
        a.certificate.parent.mkdir(parents=True,exist_ok=True)
        a.certificate.write_bytes(gzip.compress(encode(cert),mtime=0));a.summary.write_bytes(encode(result))
    else:
        assert json.loads(encode(result))==json.loads(a.summary.read_bytes())
    print("Terminal systems",len(cert),"realizable tables",len(result["tables"]))
