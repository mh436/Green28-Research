"""Exact Bernstein positivity check for the S=18 residual trinomial A=1+uX²+X⁵."""
import json
from fractions import Fraction
from math import comb
from pathlib import Path

def trim(p):
    p=list(p)
    while len(p)>1 and not p[-1]:
        p.pop()
    return p

def complement(left,right):
    return trim([int(i==0) - (left[i] if i<len(left) else 0) - (right[i] if i<len(right) else 0)
                 for i in range(max(1,len(left),len(right)))])

def bernstein_on_half(p):
    n=len(p)-1
    return [sum(Fraction(p[i]*comb(k,i),2**i*comb(n,i)) for i in range(k+1)) for k in range(n+1)]

b=[[1],[0],[1,-1],[0],[1,-1,1],[0]]
checked=[]
for n in range(6,15):
    prod=[0,*b[n-2]]
    unit=b[n-5]
    assert any(b[n-2]) or any(unit)
    q=complement(prod,unit)
    lo=bernstein_on_half(q)
    hi=bernstein_on_half(complement(q,[0]))
    assert min(lo)>=0 and max(lo)>0
    assert min(hi)>=0 and max(hi)>0
    checked.append({"index":n,"coefficients_ascending_in_u":q,"bernstein_of_b_on_zero_to_half":list(map(str,lo)),
                    "bernstein_of_one_minus_b_on_zero_to_half":list(map(str,hi))})
    b.append(q)
assert b[9]==[0,1,-2]
assert [i for i,p in enumerate(b) if any(p)]==[0,2,4,*range(6,15)]
out={"scope":"Local end-row obstruction for the single remaining primitive trinomial shape d=5,t=2, after the residue/run reduction; not a full 18-term fairness proof.",
     "input":"0<u<1/2. Saturation at 5 and the row at 3 give b1=b3=b5=0; then b2=1-u, b4=1-u+u^2.",
     "method":"Power-to-Bernstein conversion after x=2u. Every Bernstein basis function is positive for 0<x<1; nonnegative Bernstein coefficients with one positive entry imply strict positivity there.",
     "strict_positive_positions_among_0_through_14":[i for i,p in enumerate(b) if any(p)],"forced_support_size_at_least":12,
     "maximum_size_from_run_bound":11,"checks":checked}
Path(__file__).with_name("Green28-R21-trinomial18-controls.json").write_text(json.dumps(out,indent=2)+"\n",encoding="utf-8")
print("Exact positivity and upper bounds for nine consecutive cells: twelve occupied positions, while the run count permits at most eleven.")
