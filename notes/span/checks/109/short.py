"""Uniform small-span checks, all k,m left after the two proved intervals."""
from pathlib import Path
import sys,math,json
from collections import Counter,defaultdict
from itertools import combinations,product
sys.path.insert(0,str(Path(__file__).resolve().parent))
from four import scan
if not __debug__:raise RuntimeError
def groups(S,k):
    out=defaultdict(list)
    for inner in combinations(range(1,S),k-2):
        A=(0,*inner,S)
        key=bytes(sorted(j-i for i,j in combinations(A,2)))
        out[key].append(A)
    return list(out.values())
def joint(D,p,q,k,m,pool,counter):
    # Work after orienting the two sides so p<q. W need not equal V*.
    S=D-p-q
    def rev(X):return tuple(D-i for i in reversed(X))
    for g in pool:
        for L in g:
            V=tuple(p+i for i in L)
            for T in g:
                if T==L:continue
                W=tuple(q+i for i in T)
                if set(V)&set(W):continue
                counter[0]+=1
                d=min(set(L)^set(T))
                e=d+2*(q-p)
                J=2*q+d
                if J>5*p:continue
                if any(x+p in W and (x<2*p or x+3*p>D) for x in V):continue
                if any(x+q in V and (x<2*q or x+3*q>D) for x in W):continue
                counter[1]+=1
                avoid=set(V)|set(W)|{J}
                # Both endpoints of U are heavy. U matches L before e,
                # and matches T before d. U and either light mask are disjoint.
                force={x for x in L if x<e}|{D}
                if force&avoid:continue
                free=set(range(e,D))-avoid
                if any(x+p in force or x+q in force for x in force):continue
                # If W=V*, U W*=V U* forces U=U*. Otherwise enumerate U.
                if W==rev(V):
                    if m%2:
                        if D%2:continue
                        force.add(D//2)
                    force.update(D-j for j in list(force))
                    if not force<=free|{x for x in L if x<e}|{D}:continue
                    free=sorted(j for j in free-force if j*2<D and D-j in free)
                    n=m-len(force)
                    if n<0 or n%2:continue
                    candidates=(tuple(sorted(force|set(x)|{D-j for j in x})) for x in combinations(free,n//2))
                else:
                    if m<len(force):continue
                    candidates=(tuple(sorted(force|set(x))) for x in combinations(sorted(free),m-len(force)))
                for U in candidates:
                    assert len(U)==m and not set(U)&avoid
                    if any(x+p in U for x in V) or any(x+q in U for x in W):continue
                    if any(x+p in U or x+q in U or x+p in W or x+q in V for x in U):continue
                    if (2*k*sum(U))%m:continue
                    if W!=rev(V) and Counter(x-y for x in U for y in W)!=Counter(x-y for x in V for y in U):continue
                    counter[2]+=1
                    yield U,V,W
def check(top=36,report=True):
    from functools import lru_cache
    lookup=lru_cache(maxsize=3)(groups)
    run=Counter();cand=Counter();total=Counter();nondual=0
    import hashlib
    logs=[]
    work=[0]*3
    calls=hard=0
    for D in range(1,top+1):
        for p in range(1,D):
            for q in range(p+1,min(D-p-3,3*p//2)+1):
                if D>=4*q+5:continue
                S=D-p-q
                for k in range(4,min((D+1-2*p)//2,S+1)+1):
                    for m in range(2,D+2-2*k):
                        if 7*k<=30*m and 10*m<=11*k or 35*k<=27*m:continue
                        run[k,m]+=1
                        for U,V,W in joint(D,p,q,k,m,lookup(S,k),work):
                            if W!=tuple(D-x for x in reversed(V)):nondual+=1
                            logs.append([list(U),list(V),list(W)])
                            cand[k,m]+=1
                            fail,n,d=scan(U,V,D*2,250000,W)
                            calls+=n;hard=max(hard,n)
                            if fail:
                                fail,n,d=scan(U,W,D*2,250000,V)
                                calls+=n;hard=max(hard,n)
                            assert not fail,(D,U,V,W,n,d)
                            total[k,m]+=1
        if report:print('D',D,'total',sum(cand.values()),'largest search',hard,flush=True)
    assert cand==total
    return dict(max_D=top,shapes=dict((str(k),v) for k,v in sorted(run.items())),runs=sum(run.values()),
       counted=dict((str(k),v) for k,v in sorted(cand.items())),checked=sum(cand.values()),
       models=hashlib.sha256(json.dumps(sorted(logs),separators=(',',':')).encode('ascii')).hexdigest(),
       asymmetric=nondual,stages=work,calls=calls,max_calls=hard)
if __name__=='__main__':print(check(*map(int,sys.argv[1:])))
