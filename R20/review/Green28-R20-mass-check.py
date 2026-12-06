"""Exact local rows, finite additive-cube controls, and the remaining golden mass inventory."""
from collections import Counter
from itertools import combinations
import json


def subsets(items, least=1):
    return (s for k in range(least, len(items)+1) for s in combinations(items, k))


def check_rows():
    checks = 0
    for family in (1, 2, 3):
        for K in (range(2, 21) if family != 3 else (1,)):
            T, N, a, c = {1: (-K, -1, 1, -K), 2: (1-K, 1-K, 1-K, K),
                          3: (-1, -1, 2, -3)}[family]
            for name, (X,Y) in zip(('zero','unit','u','v','w'), ((0,0),(1,0),(0,1),(1,-1),(a,c))):
                for k in range(0, 2*K+6):
                    j = 1+Y*N-a*k
                    i = 1-X+Y*(N-T)-(a+c)*k
                    if min(i,j)<0 or name=='w' and k==0:
                        continue
                    if family==1:
                        if name=='v':
                            assert j+k==2 and k>=1
                        elif name=='w':
                            assert j+k==K+1 and k in (K,K+1)
                        else:
                            assert j+k<=1
                    elif family==2:
                        if name=='w':
                            assert i+k==K and (K==2 or k==K)
                        else:
                            assert i+k<=1
                        if name=='u':
                            assert i+k==1 and (K==2 or k>=1)
                    else:
                        assert j+k<=4
                        if name not in ('v','w'):
                            assert j+k<=1 and k==0
                    checks += 1
    return checks


def edges(E,D):
    targets = {a:{a-d for d in D if a-d in E} for a in E}
    incoming = Counter(a-d for a in E for d in D)
    return targets, incoming


def check_cube(E,D):
    out, inc = edges(E,D)
    if any(q>=2 and b not in E for b,q in inc.items()):
        return None
    cap = max(inc.values())
    full = set()
    for a,targets in out.items():
        assert len(targets)<=cap
        steps = [q-a for q in targets]
        for I in subsets(steps):
            b = a+sum(I)
            assert b in E and all(b-d in E for d in I) and inc[b]>=len(I)
        if len(steps)==cap:
            b = a+sum(steps)
            pred = {x for x in E if x-b in D}
            assert len(pred)==cap
            assert b-sum(b-x for x in pred)==a and b not in full
            full.add(b)
    return cap


def golden_case(E,D):
    out, inc = edges(E,D)
    if max(inc.values())!=2 or any(inc[x]!=1 and inc[x]!=2 for x in E):
        return None
    W = {x for x,q in inc.items() if q==2}
    if len(W)!=2 or not W<=E:
        return None
    l,h=sorted(W)
    if any(sum(j-w in D for j in W)!=1 for w in W):
        return None
    if any(abs(d-f)==h-l for d,f in combinations(D,2)):
        return None
    R=E-W
    a, = (r for r in R if r-l in D)
    b, = (r for r in R if r-h in D)
    assert a!=b
    delta=h-l
    assert b==a+delta or (a,b)==(l-delta,h+delta)
    special={a,b,l,h}
    for r in R-{a,b}:
        assert len(out[r])==1 and out[r].isdisjoint(special)
    if len(R)==2 and {min(E),max(E)}==R:
        assert (a,b)==(l-delta,h+delta)
    return 'parallel' if b==a+delta else 'progression'


def check_geometry():
    stats=Counter()
    offsets=(-3,-2,-1,1,2,3)
    for extras in ((),*subsets(tuple(range(1,8)))):
        E={0,*extras}
        for ds in subsets(offsets):
            D=set(ds)
            cap=check_cube(E,D)
            if cap is None:
                continue
            stats['closure_cap_'+str(cap)]+=1
            kind=golden_case(E,D)
            if kind:
                stats['golden_'+kind]+=1
    assert golden_case({0,1,5,6},{-5,-1,1})=='parallel'
    assert golden_case({0,1,2,3},{-1,1})=='progression'
    return stats


def mass():
    answer=[]
    for h in range(6,56):
        for J in range(1,56):
            S=J*((h+1)*(h-2)+1)
            if S>55:
                continue
            for r in range(2,56):
                for m in range(2,56):
                    z=J*(h-2)-r-m
                    s=J+r+2*m
                    if z>=2:
                        answer.append(dict(S=S,h=h,J=J,z=z,r=r,s=s,m=m))
    assert answer==[dict(S=55,h=8,J=1,z=2,r=2,s=7,m=2)]
    return answer


if __name__=='__main__':
    print(json.dumps(dict(row_checks=check_rows(),geometry=check_geometry(),mass=mass()),
                     sort_keys=True,indent=2))
