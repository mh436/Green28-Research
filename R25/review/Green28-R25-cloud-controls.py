"""Replay the two cloud identities on finite exact controls before handoff."""
from math import comb
from fractions import Fraction
from random import Random
from pathlib import Path
from runpy import run_path
import json
ops=run_path(str(Path(__file__).with_name('Green28-R25-three-columns-controls.py')))
mul,div=ops['product'],ops['divide']

def norm(mask,shift,C,N):
    top=len(mask)-1
    powers=[[1]+[0]*top]
    for _ in range(4):
        powers.append(mul(powers[-1],mask))
    def at(v,i):
        return 0 if i<0 else v[i]
    return [sum(w*at(powers[4-j],i-j*shift) for j,w in enumerate((1,1,1,C,N))) for i in range(top+1)]

def endpoint():
    rng=Random(25309)
    cases=0
    for a in range(1,5):
        for t in range(3*a,4*a+1):
            for h in range(1,t-a):
                s=t+h;d=t+s;end=d+a
                for trial in range(3):
                    P=[0]*(end+1)
                    for i in range(d//2+1):
                        bit=int(i in (0,a,t-a)) if i<a or i in (0,a,t-a,t,s) else rng.randrange(2)
                        P[i]=P[d-i]=bit
                    D=[1]+[rng.randrange(-2,3) for _ in range(end)]
                    C,N=trial-1,2-trial
                    F=mul(norm(P,t,C,N),D);G=mul(norm(P,s,C,N),D)
                    K=div(F,P);L=div(K,P)
                    assert G[end]==F[end]+K[t+a]-K[s+a]+(L[a-h] if h<=a else 0)-L[a]
                    assert (L[a-h] if h<=a else 0)==(F[a-h] if h<=a else 0)
                    cases+=1
    return cases

def top_coordinate():
    tests=0
    for n in range(5,151):
        for T in (0,1):
            for K in (0,1):
                D=comb(n,2)*K-comb(n+1,3)+1-n*(1-T)
                assert D<=1-comb(n,3)<1-n
                assert D not in (0,1,1-n,comb(n,2)+1-T)
                tests+=1
    rational_checks=0
    for den in range(2,28):
        for num in range(1,den):
            u=Fraction(num,den)
            assert 1+2*u-u*u>1
            rational_checks+=1
    return tests,rational_checks

if __name__=='__main__':
    nt,nu=top_coordinate()
    print(json.dumps(dict(scope="Truncated integer word-ratio calculations and arithmetic tests for the two public-context replies. The signed words need not be binary or actual factorizations.",signed_quartic_ratio_rows=endpoint(),top_coordinates=nt,rational_mass_checks=nu),indent=2))
