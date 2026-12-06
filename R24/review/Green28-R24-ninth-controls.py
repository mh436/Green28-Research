"""Exact coefficient checks for the R24 handoff. These are algebraic controls, not Lean builds."""
from math import comb
from random import Random
import json
from pathlib import Path
from runpy import run_path
base=run_path(str(Path(__file__).with_name("Green28-R24-quartic-prefix-control.py")))
divide, multiply = base["divide"], base["multiply"]

def parity_checks():
    rng=Random(24023)
    cases=0
    for a in range(2,8):
        for t in range(2*a+1,6*a+1):
            if t%a==0:
                continue
            last=t+2*a
            for _ in range(8):
                P=[int(i%a==0) if i<t else rng.randrange(2) for i in range(last+1)]
                P[t]=0
                F=[rng.randrange(2) for _ in P]
                for i in (0,a,2*a,t,last):
                    F[i]=1
                F[t-2*a]=0
                square=divide(divide(F,P),P)
                cube=divide(square,P)
                assert cube[0]==cube[2*a]==1
                assert (square[t]%2,square[last]%2)==(1,0)
                cases+=1
    return cases

def inversion_checks():
    rng=Random(52124)
    rows=0
    for a in range(1,12):
        L=2*a
        for n in range(4,10):
            for _ in range(8):
                P=[int(i in (0,a)) if i<=a else rng.randrange(2) for i in range(L+1)]
                Z=P.copy();Z[0]=0
                M=[1]+[rng.randrange(-2,3) for i in range(L)]
                D=M
                for _ in range(n-1):
                    D=divide(D,P)
                assert D[L]==M[L]-(n-1)*multiply(Z,M,L)[L]+comb(n,2)
                rows+=1
    return rows

def trinomial_ranges():
    seen=equal=0
    for r in range(2,401):
        for d in range(r+1,2*r):
            assert 0<2*r-d<r and 3*r-2*d<r and 2*d//r<=3
            if 2*d>3*r:
                assert 0<4*r-2*d<r
            if 2*d==3*r:
                t=d-r
                assert (r,d)==(2*t,3*t)
                equal+=1
            seen+=1
    for j in (1,2,3):
        assert {1,-j}&{1,-j-1}=={1}
    return dict(integer_pairs=seen,resonant_pairs=equal)

if __name__=="__main__":
    print(json.dumps(dict(scope="Parity of two linear reads in generic truncated words, signed integer norm inversion, and exact index ranges. The generic words need not come from actual products.",quartic_parity_pairs=parity_checks(),signed_inverse_coefficients=inversion_checks(),trinomial_index_ranges=trinomial_ranges()),indent=2))
