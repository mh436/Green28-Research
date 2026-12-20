"""Exact local tables for the positive surplus. Standard library only."""
from itertools import product
from collections import Counter
import json

# Digit order 0,e,S,2e,S+e,2S. Bit masks make the U-difference test explicit.
tau={}
for k in range(64):
    t=tuple((k&m).bit_count() for m in (7,26,52))
    if max(t)<=1:tau[k]=t
F={k:sum(t) for k,t in tau.items()}
G={k:(k&37).bit_count() for k in tau}
def low(k):
    return G[k]<=1 and (F[k]!=1 or G[k]==1)
def start():
    hist=Counter()
    survivors=[]
    negative=[]
    # j can be above or below delta. In the latter case D is zero.
    for D in tau:
        if not low(D) or F[D]>1:continue
        for B in tau:
            if B&D or F[B]!=2*F[D] or G[B]<G[D]:continue
            for j,C in product(tau,repeat=2):
                if not low(j) or j&C or C&D or G[C]<G[j]:continue
                for A in tau:
                    if A&(B|C|D) or F[A]!=2*F[C]+2*F[D]-3*F[j]:continue
                    la=G[A]-G[C]+G[j]-G[D]
                    if la<0:continue
                    for n in tau:
                        if n&(A|B) or F[n]!=F[C]+2*F[D]-2*F[j]:continue
                        ln=G[n]-la-G[B]+G[D]
                        if ln>=0:continue
                        word=(n,A,B,C,D,j)
                        hist["before_light"]+=1
                        if any(sum(c*tau[q][i] for c,q in zip((1,-1,-1,1,2,-1),word)) for i in range(3)):
                            if ln<-1 or not la or not G[C]:negative.append(word)
                            continue
                        hist["after_light"]+=1
                        assert ln==-1 and la and G[C] and D==B==0
                        survivors.append(word)
    assert sorted(survivors)==[(0,1,0,4,0,32),(0,32,0,4,0,1)] and negative
    return dict(count=hist,good=sorted(survivors),without_light=sorted(negative))
def step():
    # no third row is used to bound G_(g+t)
    pairs={(t,c) for t,c in product(tau,repeat=2)
           if low(t) and not (c&t) and G[c] and G[c]>=G[t] and F[c]==2*F[t]}
    good=[]
    for t,c in pairs:
        for a in tau:
            if a&c or any(tau[a][i]+tau[t][i]!=tau[c][i] for i in range(3)):continue
            assert G[c]==G[t] and G[a]==1
            good.append((t,c,a))
    assert sorted(good)==[(1,4,32),(32,4,1)]
    return dict(pairs=len(pairs),good=sorted(good))
def sign():
    # A negative previous L forces at least one g predecessor, even for
    # current L=0 or L>0. Remaining slots are summarized by their sum.
    tested=0
    bad=[]
    for prev,now,lg,lv,other in product(range(-1,3),range(-1,3),range(3),range(3),range(4)):
        gn=now+lg+lv+other
        if not 0<=gn<=2 or now<0 and not lg or abs(now-prev)>1:continue
        if prev<0 and not lg:
            if now-prev>gn:bad.append((prev,now,lg,lv,other))
            continue
        assert gn>=lv and now-prev<=gn
        tested+=1
    assert bad==[(-1,0,0,0,0)]
    return dict(cases=tested,without_last_step=bad)
def wrap():
    # Six possible Z positions for the final crossing.
    # k, k+b, 2e+k, t+S, t+2S, G_t (known zero).  In the
    # contradiction G_(g+t)=0, both G_t and all slots it contains
    # vanish, as does G_(g+t+S) except for its first bit.
    bad={}
    for skip in [None,'high','first_step','step']:
        survive=[]
        for k,u,v,q,l in product([0,1],repeat=5):
            if u and q or v and l:continue   # distance g
            if q<u:continue                # G_(t+S)>=L_(k+b)
            if q-u>0:continue              # would require same top bit at g+t+S
            if skip!='first_step' and q-u<1-k:continue
            if skip!='high' and k and not u and not v:continue
            if skip!='step' and l+q<v:continue
            survive.append([k,u,v,q,l])
        if skip is None:assert not survive
        else:
            assert survive
            bad[skip]=survive
    # induction: Z_k=1 and Z_(k+b)=0. previous is Z_(k-x).
    # If Z_(k-x+b)=1, G_(2e+k) must activate the top and forbid it.
    cases=[]
    for prev,up,top in product([0,1],repeat=3):
        if up and top:continue
        if top<up:continue
        if top-up<1-prev:continue
        if prev and not top:continue       # by the previous high and U_g
        cases.append([prev,up,top])
    assert cases==[[0,0,1],[1,0,1]]
    return dict(induction=cases,removed_rule=bad)
def bounds():
    points=0
    for r,d in product(range(1,10),repeat=2):
        S=2*(r+d);e=S-d;b=2*r
        for g in range(S+1,5*S+1):
            R=4*g-2*d
            assert (R-1-3*g-b)+S==g-1 and (R-3*g-b)+S==g
            assert 2*R-2*e==8*g-2*S-2*d
            assert R+2*g-S-e==6*g-2*S-d
            assert R+g-S-e==5*g-2*S-d
            assert g<2*S or R+g-S-e>R
            R=4*g
            assert R-1-3*g<g and R-1-3*g-b+S>=g
            assert 2*R-2*e==8*g-2*e
            assert R+2*g-S-e==6*g-S-e
            assert R+g-S-e==5*g-S-e
            points+=1
    return points
print(json.dumps(dict(words=len(tau),start=start(),step=step(),sign=sign(),points=bounds(),wrap=wrap()),indent=2,sort_keys=True))
