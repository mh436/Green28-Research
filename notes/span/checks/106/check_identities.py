"""Exact, finite regression tests for the local polynomial identities.
Not an enumeration of actual dice. No imports outside Python's standard library.
"""
from random import Random
from collections import Counter
from itertools import product
import json
from pathlib import Path
if not __debug__: raise RuntimeError('assertions required')
rng=Random(20261226)
counts=Counter()
def zeros():return [0]*(n+1)
def one():return [1]+[0]*n
def shift(a,k):return ([0]*k+a)[:n+1]
def ms(a,x):return [v*x for v in a]
def add(*args):return [sum(t) for t in zip(*args)]
def sub(a,b):return [u-v for u,v in zip(a,b)]
def cx(a,b):
    o=zeros()
    nz=[(j,y) for j,y in enumerate(b) if y]
    for i,x in enumerate(a):
        if not x:continue
        for j,y in nz:
            if i+j>n:break
            o[i+j]+=x*y
    return o
def div(a,b):
    assert b[0]==1
    nz=[(j,y) for j,y in enumerate(b) if j and y]
    o=a.copy()
    for i in range(n+1):
        for j,y in nz:
            if j>i:break
            o[i]-=y*o[i-j]
    return o
def norm(u,v):
    u2=cx(u,u)
    v2=cx(v,v)
    return add(cx(u,u2),cx(u,v2),cx(v,v2))
def mask(start=1):return [int(i>=start and rng.random()<.32) for i in range(n+1)]
def tag(u,s,first):
    v=shift(u,s)
    if first<=n:
        v[first]=1-v[first]
        v[first+1:]=mask()[first+1:]
    return v
def sample(p,q,J,s,t,here,there,up):
    global n
    n=J+(p if up else 0)
    assert min(s,t)==p and max(s,t)==q
    u=mask()
    u[0]=1
    r=u.copy()
    k=J+int(up)
    if k<=n:r[k:]=mask()[k:]
    f=mask()
    f[0]=1
    v=tag(u,s,max(s+1,J-s+int(not here)))
    w=tag(r,t,max(t+1,J-t+int(not there)))
    d=sub(v,shift(u,s))
    dp=sub(w,shift(r,t))
    assert cx(d,d)==zeros()==cx(dp,dp)
    T=shift(d,s)
    T1=shift(dp,t)
    N=norm(u,v)
    A=div(cx(f,cx(u,u)),N)
    Q=div(cx(f,cx(v,v)),N)
    H=div(cx(f,norm(r,w)),N)
    K=cx(u,A)
    ta=cx(T,A)
    tb=cx(T1,A)
    da=cx(sub(r,u),A)
    base=add(K,shift(K,2*s),shift(K,3*s))
    alt=add(K,shift(K,2*t),shift(K,3*t))
    ff=add(base,ms(ta,2),ms(shift(ta,s),3))
    hh=add(alt,ms(tb,2),ms(shift(tb,t),3),ms(da,3))
    qq=add(shift(K,2*s),ms(ta,2))
    assert f==ff and H==hh and cx(u,Q)==qq,(p,q,J,s,t,here,there,up)
    counts['three_column_inputs']+=1
    counts['coefficient_equalities']+=3*(n+1)
    if up:counts['second_row_J_plus_p']+=1
    if up and J==5*p:counts['endpoint_J_eq_5p']+=1
    if 0 in (J-2*t,J-3*t):counts['exact_shift_contacts']+=1
    if any(ta): counts['mutation_missed_T_detected']+=1
    if any(da): counts['mutation_missed_U_diff_detected']+=1
    if any(shift(ta,s)): counts['mutation_missed_cubic_detected']+=1
for p in range(1,13):
    for q in range(p+1,2*p+4):
        for J in range(2*p+1,5*p+1):
            for h1,h2 in ([(True,False),(False,True),(True,True)] if 2*q<J else [(True,False)]):
                sample(p,q,J,p,q,h1,h2,False)
                sample(p,q,J,q,p,h2,h1,False)
            if J>=3*q:sample(p,q,J,p,q,True,False,True)
def at(*indices):
    o=zeros()
    for k in indices:
        if 0<=k<=n:o[k]+=1
    return o
# Test the two competing ends through the cubic onset. No assumptions about signs of the output rows.
for p in range(3,32):
    for d in range(1,p):
        for b in range(2,p-d,2):
            e=d+b
            if d+e>p:continue
            counts['negative_shape_parameters']+=1
            counts['negative_'+('b_lt_d' if b<d else 'same' if b==d else 'b_gt_d')]+=1
            q=p+b//2
            n=3*p
            S=2*q+2*d+b+1
            P,Q=at(0,d,S),at(0,S-d,S)
            H=sub(cx(P,P),shift(cx(Q,Q),b))
            u0=at(0,d,e)
            L=sub(at(0,d),at(b))
            assert H[:p+1]==add(cx(u0,L),sub(at(e+b),at(e+d)))[:p+1]
            z=mask()
            z[0]=1
            u=u0.copy()
            start=min(e+b,e+d,p) if b!=d else p
            u[start+1:]=mask()[start+1:]
            u[p]=0
            v,w=shift(P,p),shift(Q,q)
            for vu,wr,sgn in ((v,w,-1),(w,v,1)):
                F=mask()
                F[0]=1
                r=u.copy()
                r[n]=1-r[n]
                out=div(cx(F,norm(r,wr)),norm(u,vu))
                W=div(cx(H,F),cx(u,u))
                for i in range(p+1):
                    assert out[2*p+i]==F[2*p+i]+sgn*(W[i]+int(i==p))+3*(r[2*p+i]-u[2*p+i])
                    counts['pre_cubic_and_contact_equations']+=1
# Large-span single positive change. Terms whose order exceeds 5p must not affect the formula.
for p in range(1,18):
    n=5*p
    for q in range(p+1,2*p+1):
        for step in (1,p,2*p+1):
            u=add(one(),mask(3*p+1))
            r=add(one(),mask(3*p+1))
            v=add(at(p),mask(4*p+1))
            w=at(q,q+step,2*q+step+1)
            f=mask()
            f[0]=1
            actual=div(cx(f,norm(r,w)),norm(u,v))
            K=div(f,at(0,2*p,3*p))
            expected=add(K,ms(cx(sub(r,u),K),3),cx(add(cx(w,w),cx(w,cx(w,w))),K))
            assert expected==actual
            counts['long_side_5p_tests']+=1
assert all(counts[k]>0 for k in ('mutation_missed_T_detected','mutation_missed_U_diff_detected','mutation_missed_cubic_detected','endpoint_J_eq_5p','negative_same','negative_b_gt_d','negative_b_lt_d'))
data=dict(kind='finite exact coefficient regression, no Lean invocation',seed=20261226,results=dict(sorted(counts.items())))
print(json.dumps(data,indent=1))
assert json.loads(Path(__file__).with_name('identities.json').read_bytes())==json.loads(json.dumps(data))
