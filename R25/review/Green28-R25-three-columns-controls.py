"""Exact coefficient controls for the R25 handoff. No Lean or network access."""
from math import comb
from random import Random
from collections import Counter
import json

def product(left, right):
    return [sum(left[j]*right[i-j] for j in range(i+1)) for i in range(len(left))]

def divide(num, mask):
    out=[]
    for i,v in enumerate(num):
        out.append(v-sum(mask[j]*out[i-j] for j in range(1,i+1)))
    return out

def unit_pair_controls():
    rng=Random(25006)
    pairs=collisions=0
    for a in range(2,9):
        for p in range(a+1,2*a):
            r=2*a
            last=r+p
            for _ in range(9):
                P=[0 if i<a or i==r else rng.randrange(2) for i in range(last+1)]
                P[0]=P[a]=P[p]=1
                Z=P.copy();Z[0]=0
                F=[rng.randrange(2) for i in P]
                F[0]=F[r+a]=F[r+p]=1
                rows=[F]
                for _ in range(4):
                    rows.append(product(Z,rows[-1]))
                delta=[v[r+p]-v[r+a] for v in rows]
                assert delta[0]==delta[4]==0 and delta[3]>=2
                quotient=F
                roots=[]
                for k in range(1,19):
                    quotient=divide(quotient,P)
                    difference=quotient[r+p]-quotient[r+a]
                    assert difference==sum((-1)**l*comb(k+l-1,l)*val for l,val in enumerate(delta))
                    if difference==0:
                        roots.append(k)
                assert len(roots)<=2
                pairs+=1
                collisions+=len(roots)
    return dict(words=pairs,positive_collisions_across_words=collisions)

def four_units():
    rng=Random(25007)
    tested=0
    for a in range(2,13):
        for c in range(1,a):
            r=2*a
            h=r+c
            end=4*a+c
            P=[int(i in (0,a,h,r+2*c)) for i in range(end+1)]
            for _ in range(24):
                F=[rng.randrange(2) for i in P]
                for i in (0,a,r,h,3*a,end):
                    F[i]=1
                for i in (c,a-c,a+c):
                    F[i]=0
                first=divide(F,P)
                if first[end]!=first[3*a]:
                    continue
                quotient=F
                for k in range(1,15):
                    quotient=divide(quotient,P)
                    assert 3*(quotient[end]-quotient[3*a])==-k*(k-1)*(k+1)
                tested+=1
    assert tested>100
    return dict(words=tested,levels_per_word=14)

def subtract(poly, other, shift=0):
    while len(poly)<len(other)+shift:
        poly.append(0)
    for j,v in enumerate(other):
        poly[j+shift]-=v

def strip(poly):
    while poly and poly[-1]==0:
        poly.pop()
    return tuple(poly)

def word(r,d,e,last):
    reached={0,e}
    F=[]
    B=[]
    for i in range(last+1):
        bit=int(i in reached)
        if bit:
            reached.update((i+r,i+d))
        F.append(bit)
        val=[bit]
        if i>=r:
            subtract(val,B[i-r],1)
        if i>=d:
            subtract(val,B[i-d])
        B.append(strip(val))
    return F,B

def difference(p,q):
    out=list(p)
    subtract(out,q)
    return strip(out)

def trinomial():
    pairs=readings=0
    for r in range(4,43):
        for d in range(3*r//2+1,2*r):
            e=2*d-3*r
            F,B=word(r,d,e,12*r+2*d)
            if not (B[e]==(1,) and B[d]==B[2*r-d]==B[3*r-d]==() and B[2*d]==B[3*r] and len(B[2*d])==4):
                continue
            assert all(B[k*r+e]==B[k*r] for k in range(1,4))
            assert all(B[k*r+d+e]==B[k*r+d] for k in range(1,4))
            for k in range(1,9):
                Delta=difference(B[k*r+2*d],B[(k+3)*r])
                assert len(Delta)==k+1 and Delta[-1]==(-1)**k*comb(k+1,2)
                readings+=1
            late=difference(B[4*r+d+e],B[4*r+d])
            assert len(late)==2 and late[1]!=0
            pairs+=1
    assert pairs>50
    return dict(eligible_seeded_words=pairs,upper_coordinate_checks=readings,extra_fourth_layer_each=True)

if __name__=="__main__":
    print(json.dumps(dict(scope="Independent local binary test words with only the stated contacts. These controls check integer identities and do not establish real factorizations or the global theorem.",extra_unit_cubic=unit_pair_controls(),four_unit_difference=four_units(),trinomial_shift=trinomial()),indent=2))
