"""Finite prefix tests for trace-one quartic coefficient comparisons.
u is a rational probe. G and the remaining real-factor convolutions are tested only
on a prefix. Surviving values of C do not assert irreducibility or a real example.
"""
from itertools import combinations
from pathlib import Path
from collections import Counter
import json

def mask_power(P,power,L):
    a=[1]+[0]*L
    for _ in range(power):
        a=[sum(a[i-j] for j in P if j<=i) for i in range(L+1)]
    return a

def norm(P,t,T,Q,L):
    h=mask_power(P,4,L)
    for shift,degree,sign in ((t,3,T),(2*t,2,Q)):
        q=mask_power(P,degree,L)
        for j in range(shift,L+1):
            h[j]+=sign*q[j-shift]
    return h

def nonzero_edges(a):
    return [(i,v) for i,v in enumerate(a) if i and v]

def scan(P,t,h,Q,a,b):
    d=2*t+h;s=d-t;R=sorted(d-p for p in P)
    L=3*t;scale=b**4
    HF=nonzero_edges(norm(P,t,1,Q,L));HG=nonzero_edges(norm(R,s,1,Q,L))
    cube=nonzero_edges(mask_power(P,3,L))
    alpha=P[1]
    selected={k*t for k in (1,2,3)}|{k*t+alpha for k in (1,2,3)}
    values=[];counts=Counter();present=[0]*(L+d+1);bitword=[];coeff=[];quot=[]
    def value_at(edges,n):
        return sum(c*quot[n-i] for i,c in edges if i<=n)
    def extend(n):
        seen=present[n]
        choices=(1,) if n==0 or seen else (0,1)
        for Fj in choices:
            bj=scale*Fj-seen
            if bj<0 or bj>scale or (n in selected and bj in (0,scale)):
                continue
            qj=Fj-value_at(HF,n)
            gj=qj+value_at(HG,n)
            if n<L and gj not in (0,1):
                continue
            shifts=[(n+p,bj) for p in P[1:]]+[(n+t,a*bj//b)]
            assert (a*bj)%b==0
            if any(present[i]+v>scale for i,v in shifts):
                continue
            for i,v in shifts:
                present[i]+=v
            if n==L:
                for C in (gj,gj-1):
                    if t<2*alpha:
                        assert C in ([-1,0,1] if Q==0 else [-1,0,1,2])
                    if Q==0: assert C>=-1
                    counts[C]+=1
                    if C not in [i[0] for i in values]:
                        values.append([C,bitword+[Fj]])
            else:
                if Q==0 and n<2*t:
                    # Full forward binary flip implies this through length 3t. The
                    # current node need not extend; record the assertion at leaves.
                    pass
                quot.append(qj);bitword.append(Fj);coeff.append(bj)
                if n+1==L and Q==0:
                    # All tested G indices below 3t passed at this point.
                    for l in range(2*t):
                        mj=quot[l]+value_at(cube,l)
                        assert mj in (0,1)
                extend(n+1)
                quot.pop();bitword.pop();coeff.pop()
            for i,v in shifts:
                present[i]-=v
    extend(0)
    return counts,values

def main():
    total=Counter();spectra={};examples={};masks=0
    for t in range(2,7):
        for h in range(1,t+2):
            d=2*t+h;s=t+h
            for ninner in (1,2):
                for inners in combinations([j for j in range(1,d) if j not in (t,s)],ninner):
                    P=[0,*inners,d]
                    diffs={b-a for a,b in combinations(P,2)}
                    if diffs.intersection([t,2*t,3*t,s,2*s,3*s]):continue
                    a0=P[1]
                    for Q in (0,1):
                        for num in (3,5):
                            cc,ex=scan(P,t,h,Q,num,8)
                            masks+=1
                            key=f"Q={Q}, "+("t<2a" if t<2*a0 else "2a<=t")
                            total[key]+=sum(cc.values())
                            spectra.setdefault(key,set()).update(cc)
                            for C,F in ex:examples.setdefault((key,C),{"t":t,"s":s,"P":P,"u":[num,8],"C":C,"F_prefix":F})
    out=dict(scope="Rational prefix relaxations with positive future partial rows bounded by one, masks respecting forced endpoint differences. The left prefix alone omits the far-end cofactor conditions. No full factorization is certified.",
             configurations=masks,accepted_with_endpoint_C=dict(total),
             candidate_C={k:sorted(v) for k,v in spectra.items()},
             examples=[{"regime":k,**v} for (k,_),v in examples.items()])
    Path(__file__).with_name("Green28-R22-third-prefix-controls.json").write_text(json.dumps(out,indent=2)+"\n",encoding="utf-8")
    print(out["configurations"],out["accepted_with_endpoint_C"],out["candidate_C"])

if __name__=="__main__":main()
