"""Polynomial identities and integer prefix controls for the review-side R22 deductions.
These are signed/local controls. They do not claim an original nonnegative factorization.
"""
import json
from fractions import Fraction
from itertools import combinations
from pathlib import Path

def trim(p):
    p=list(p)
    while p and p[-1]==0:
        p.pop()
    return p

def add(p,q,scale=1):
    return trim([(p[i] if i<len(p) else 0)+scale*(q[i] if i<len(q) else 0)
                 for i in range(max(len(p),len(q)))])

def at(seq,i):
    return seq[i] if 0<=i<len(seq) else 0

def mul_x(p,raise_by=1,scale=1):
    return trim([0]*raise_by+[scale*a for a in p])

def two_towers():
    pairs=nonzero_alpha=overlap=0
    example=None
    for t in range(1,9):
        for a in range(1,15):
            if a==t:
                continue
            for d in [max(a,t)+1,max(a,t)+4]:
                units=sorted({0,a,d,*[i for i in (a+2,a+4) if i<d and i!=t]})
                for seed in range(4):
                    end=6*t+a
                    F=[int((i*i+3*i+seed)%7 in (0,1,3)) for i in range(end+1)]
                    F[0]=F[a]=1
                    b=[]
                    for j,f in enumerate(F):
                        poly=trim([f])
                        if j>=t:
                            poly=add(poly,mul_x(b[j-t]),-1)
                        for i in units[1:]:
                            if i<=j:
                                poly=add(poly,b[j-i],-1)
                        b.append(poly)
                        assert len(poly)<=j//t+1
                    for k in range(1,7):
                        sign=(-1)**k
                        left=b[k*t]
                        reduced=add(b[k*t+a],mul_x(b[a],k,sign),-1)
                        assert len(left)==len(reduced)==k+1
                        assert left[-1]==sign and reduced[-1]==-k*sign
                        pairs+=1
                        nonzero_alpha+=bool(b[a])
                        overlap+=a>=t
                        if b[a] and example is None:
                            example=dict(t=t,a=a,k=k,formal_at_a=b[a],raw=b[k*t+a],reduced=reduced)
    return dict(tower_pairs=pairs,alpha_at_least_t=overlap,nonzero_formal_base=nonzero_alpha,
                example_of_base_correction=example)

def cube_mask(P,n,end):
    v=[1]+[0]*end
    for _ in range(n):
        v=[sum(v[i-p] for p in P if p<=i) for i in range(end+1)]
    return v

def quotient(num,den):
    assert den[0]==1
    q=[]
    for i,c in enumerate(num):
        q.append(c-sum(den[j]*q[i-j] for j in range(1,min(i+1,len(den)))))
    return q

def mask_controls():
    counts={"two_alpha_below_t":0,"two_alpha_equals_t":0,"t_below_two_alpha":0}
    values=set()
    edge={}
    for t in range(2,13):
        for a in range(1,t+3):
            if a==t:
                continue
            upto=min(2*a,t)
            for more_count in (0,1,2):
                for more in combinations([i for i in range(a+1,upto+1) if i!=t],more_count):
                    P=[0,a,*more]
                    for occupied in ([],[1],[2],[3],[4],[1,3],[2,4]):
                        E=[int(i==0 or i in occupied) for i in range(upto+1)]
                        if upto==t:
                            E[t]=0
                        F=[sum(E[i-p] for p in P if p<=i) for i in range(upto+1)]
                        if max(F)>1 or (upto==t and F[t]!=0):
                            continue
                        if upto==t:
                            F[t]=1
                        if t<2*a:
                            n2=quotient(E[:t],cube_mask(P,1,t-1))
                            for j,n in enumerate(n2):
                                assert n==E[j]-sum(E[j-p] for p in P[1:] if p<=j)
                                assert -1<=n<=1 and (n!=1 or E[j]==1)
                                for u in (Fraction(2,7),Fraction(3,5)):
                                    for m in range(-2,4):
                                        b=m+(1-u)*n
                                        if 0<=b<=1:
                                            assert m in (0,1) and m+n in (0,1) and (m!=1 or b>0)
                            counts["t_below_two_alpha"]+=1
                            continue
                        for T in (0,1):
                            h=cube_mask(P,4,upto)
                            if upto==t:
                                h[t]+=T
                            d=quotient(F,h)
                            if 2*a<t:
                                expected=E[upto]-3*sum(E[upto-p] for p in P[1:] if p<=upto)+6
                                assert d[upto]==expected and expected>=3
                                counts["two_alpha_below_t"]+=1
                            else:
                                assert d[t]==7-T
                                counts["two_alpha_equals_t"]+=1
                            values.add(d[upto])
                            edge.setdefault(str(d[upto]),{"a":a,"t":t,"units_prefix":P,"E":E,"T":T,"D_at_2a":d[upto]})
    assert 3 in values and 6 in values and 7 in values
    return dict(counts=counts,observed_values=sorted(values),controls=edge)

if __name__=="__main__":
    result={"scope":"Finite exact controls only. The arbitrary degree, seven-value and quartic statements are supplied as written deductions.",
            "tower":two_towers(),"prefix":mask_controls()}
    Path(__file__).with_name("Green28-R22-spectrum-controls.json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(result["tower"]["tower_pairs"],"pairs;",result["prefix"]["counts"],result["prefix"]["observed_values"])
