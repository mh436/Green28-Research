"""Prefix exclusion for the concrete R22 quartic and mask. Arithmetic in Q[u]."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
import json

zero=(0,0,0,0)
one=(1,0,0,0)
def add(x,y): return tuple(i+j for i,j in zip(x,y))
def sub(x,y): return tuple(i-j for i,j in zip(x,y))
def times_u(x):
    a,b,c,d=x
    return (-d,a+3*d,b-d,c+d)

def polynomial(x):
    return (((x-1)*x+1)*x-3)*x+1

@lru_cache(None)
def sign(coeff):
    if coeff==zero: return 0
    lo,hi=Fraction(0),Fraction(1,2)
    while True:
        lower=upper=Fraction(0)
        for v in coeff[::-1]:
            options=(lower*lo,lower*hi,upper*lo,upper*hi)
            lower,upper=min(options)+v,max(options)+v
        if lower>0: return 1
        if upper<0: return -1
        mid=(hi+lo)/2
        if polynomial(mid)>0: lo=mid
        else: hi=mid

def run(limit):
    frontier=[(one,)]
    counts=[]
    for j in range(1,limit+1):
        next_front=[]
        distribution=Counter()
        for word in frontier:
            v=zero
            for p in (2,15,17):
                if j>=p: v=add(v,word[j-p])
            if j>=7: v=add(v,times_u(word[j-7]))
            assert sign(v)>=0
            if v==zero:
                distribution["free"]+=1
                for val in (zero,one): next_front.append(word+(val,))
            elif sign(sub(one,v))>=0:
                distribution["forced"]+=1
                next_front.append(word+(sub(one,v),))
            else:
                distribution["oversaturated"]+=1
        counts.append(dict(j=j,incoming=len(frontier),branches=dict(distribution),outgoing=len(next_front)))
        frontier=next_front
        if not frontier: break
    return dict(field="u^4-u^3+u^2-3u+1=0, 0<u<1/2",units=[0,2,15,17],t=7,scope="Actual forward binary convolution through the indicated degree; degrees of subsequent cofactors unrestricted, B(0)=1.",rows=counts,remaining=len(frontier))

if __name__=="__main__":
    print(json.dumps(run(45),indent=2))