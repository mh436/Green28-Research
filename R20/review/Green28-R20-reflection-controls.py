"""Exact controls for the quadratic reversal argument; no Lean or numerical roots."""
from math import isqrt
from random import Random
from pathlib import Path
import hashlib,json
out=Path(__file__).resolve().parent
def plus(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b,T,N):
    x,y=a; z,w=b
    return x*z-N*y*w, x*w+y*z+T*y*w
def conv(A,B,T,N):
    prod=[(0,0)]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): prod[i+j]=plus(prod[i+j],mul(a,b,T,N))
    return prod
def moments(F,T,N):
    s=q=(0,0)
    for g in F:
        s=plus(s,g);q=plus(q,mul(g,g,T,N))
    return s,q
rng=Random(280020)
quadratics=[]
coeff_checks=products=0
for T in range(-12,13):
    for N in range(-11,11):
        delta=T*T-4*N
        if delta<=0 or isqrt(delta)**2==delta or N*(1-T+N)>=0: continue
        quadratics.append([T,N])
        for a in range(-15,16):
            for b in range(-15,16):
                M=a*a-a-N*b*b
                L=2*a*b+T*b*b-b
                twice_trace=2*(2*M+T*L)
                assert twice_trace==(2*a+b*T-1)**2+delta*b*b-1
                assert twice_trace>=0 and (twice_trace==0)==(b==0 and a in (0,1))
                coeff_checks+=1
        for _ in range(12):
            d=rng.randrange(2,10); t=rng.randrange(1,d)
            A=[(1,0)]+[(rng.randrange(2),0) for _ in range(d-1)]+[(1,0)]
            A[t]=(0,1)
            B=[(1,0)]+[(rng.randrange(-2,4),rng.randrange(-2,4)) for _ in range(rng.randrange(2,9))]+[(1,0)]
            assert moments(conv(A,B,T,N),T,N)==moments(conv(A[::-1],B,T,N),T,N)
            products+=1
A=[(1,0),(1,0),(0,0),(1,0)]; B=[(1,0),(0,0),(0,0),(0,0),(1,0)]
F=conv(A,B,-1,-1); G=conv(A[::-1],B,-1,-1)
assert F!=G and all(c in {(0,0),(1,0)} for c in F+G)
control={"quadratic_minpolys_with_root_between_zero_and_one":len(quadratics),"integer_pair_trace_tests":coeff_checks,"exact_polynomial_reversal_tests":products,
         "ordinary_binary_factor_control":{"F":[i for i,c in enumerate(F) if c[0]],"reverseA_times_B":[i for i,c in enumerate(G) if c[0]]},
         "hypothesis_controls":{"nonreal_field_i_trace_of_g_squared_minus_g":-2,"nonintegral_rational_half_g_squared_minus_g":"-1/4"},
         "what_was_checked":"The quadratic trace formula and equality case, the coefficient sum and sum of squares of a single-factor reversal. These finite controls illustrate the identities; the unrestricted proof is in the accompanying audit."}
(out/"Green28-R20-reflection-controls.json").write_text(json.dumps(control,indent=2)+"\n",encoding="utf-8")
print(json.dumps(control))
