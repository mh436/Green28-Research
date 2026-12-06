"""Exact adversarial tests for the third-weight residual, independent of Lean."""
from fractions import Fraction
from math import isqrt
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]

def sign(a,b,D):
    """Sign of a+b*sqrt(D) for nonsquare D>0 and rational a,b."""
    if b==0:return (a>0)-(a<0)
    if a==0 or (a>0)==(b>0):return 1 if b>0 else -1
    return ((a*a>b*b*D)-(a*a<b*b*D))*(1 if a>0 else -1)

def check():
    fields=weights=0
    for T in range(-8,9):
        for N in range(-8,9):
            D=T*T-4*N
            if D<=0 or isqrt(D)**2==D:continue
            for direction in (-1,1):
                # Twice the root is T+direction*sqrt(D).
                if sign(T,direction,D)<=0 or sign(2-T,-direction,D)<=0:continue
                fields+=1
                for c in range(-8,9):
                    for a in range(-9,10):
                        if (a,c) in ((0,1),(1,-1)):continue
                        if sign(2*a+c*T,c*direction,D)<=0 or sign(2-2*a-c*T,-c*direction,D)<=0:continue
                        weights+=1
                        # Compare the constant and linear coordinates in 1,u.
                        j=1+c*N
                        i=j-a-c*T
                        if min(i,j)>=0:raise AssertionError((T,N,a,c,i,j))
    # Rational coordinates are inadequate. For u=2-sqrt(2), w=u/2, uw+2v=1.
    T,N,a,c=4,2,0,Fraction(1,2)
    assert (a,c) not in ((0,1),(1,-1))
    assert 1+c*N==2 and 2-a-c*T==0
    assert sign(T,-1,8)>0 and sign(2-T,1,8)>0
    return dict(trace_range=[-8,8],norm_range=[-8,8],integer_slope_range=[-8,8],
                real_roots_tested=fields,third_weights_tested=weights,integer_pair_residuals=0,
                relaxed_row=dict(trace=T,norm=N,root="2-sqrt(2)",intercept=a,slope="1/2",i=0,j=2))

if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--record",action="store_true")
    args=p.parse_args()
    data=(json.dumps(check(),indent=2,sort_keys=True)+"\n").encode()
    path=ROOT/"evidence/partner-controls.json"
    if args.record:path.write_bytes(data)
    if path.read_bytes()!=data:raise ValueError("Third-weight control mismatch")
    print(data.decode(),end="")
