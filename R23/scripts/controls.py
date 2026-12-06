"""Exact row-by-row controls for R23, using only the Python standard library."""
from collections import Counter
from fractions import Fraction
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]

def divide(mask, values):
    quotient = []
    for j, value in enumerate(values):
        quotient.append(value - sum(quotient[j-p] for p in mask if 0 < p <= j))
    return quotient

def build_prefixes(a, rho, units):
    limit = 3*a
    shifts = [p for p in units if p] + [rho]
    word = [1]
    def grow():
        i = len(word)
        if i > limit:
            yield word.copy()
            return
        occupied = sum(word[i-p] for p in shifts if p <= i)
        for bit in range(2-occupied):
            word.append(bit)
            yield from grow()
            word.pop()
    yield from grow()

def independent_prefixes():
    stages = Counter()
    relations = {}
    for a in range(1,5):
        top = 3*a
        for rho in range(2*a+1,3*a+3):
            key = "below" if top<rho else "equal" if top==rho else "above"
            bucket = relations.setdefault(key, Counter())
            for pattern in range(1 << (2*a)):
                units = [0,a]+[p for p in range(a+1,top+1) if (pattern >> (p-a-1)) & 1]
                if rho in units:
                    continue
                for M in build_prefixes(a, rho, units):
                    bucket["prefixes"] += 1
                    J = divide(units, divide(units, M))
                    D = divide(units, J)
                    z = sum(M[2*a-p] for p in units if 0<p<=2*a)
                    assert D[2*a]==M[2*a]-3*z+6 and J[2*a]==M[2*a]-2*z+3
                    if J[2*a] not in (0,1,-2):
                        stages["new_at_2rho_plus_2a"] += 1
                    elif any(v not in (0,1,-3,3) for v in D):
                        stages["new_cubic_coordinate_through_3a"] += 1
                    else:
                        assert D[2*a]==3 and D[top]==3 and M[top]==1
                        assert 2*a in units and all(p<=a or p>=2*a for p in units)
                        extra = D[top-rho] if top>=rho else 0
                        assert (-extra,J[top]+extra)==(0,3)
                        stages["new_at_2rho_plus_3a"] += 1
                        bucket["one_row_from_contradiction"] += 1
    return {"stages": dict(stages), "three_a_vs_rho": relations}

def unit_rows():
    t,s,j = 6,9,50
    h = s-t
    units = [0,2,13,15]
    A = {i:Fraction(1) for i in units}
    A[t] = Fraction(1,2)
    B = {0:1,47:Fraction(1,2),50:1,56:Fraction(1,2),100:1}
    row = lambda n: sum(v*B.get(n-p,0) for p,v in A.items())
    assert all(row(j+p)==1 for p in units) and row(j+t)==1 and row(j+s)==0
    assert B.get(j+h,0)==0 and B[j-h]==Fraction(1,2) and row(t)==Fraction(1,2)
    return {"saturated_rows":[j+p for p in units], "b_j_minus_h":str(B[j-h]),
            "b_j_plus_h":0,"reversal_pulls_back_to":100-(100-j-h),
            "nonbinary_row":[t,str(row(t))],"scope":"Local saturation rows only"}

def sign_boundaries():
    tests = []
    for a,t,h,b in [(4,10,1,0),(4,10,1,1),(3,8,1,0),(2,8,1,0),(2,8,5,0)]:
        s = t+h
        P = [0,a,t+s-a,t+s]
        D = {0:1,1:b,a:-3}
        part = lambda i: sum(D.get(i-p,0) for p in P)
        j = 3*t+a
        coeff = part(j-3*s)-part(j-3*t)
        assert part(a)==-2 and coeff==(2 if 3*h>a else 3 if 3*h==a else 2+b)
        if j==2*s:
            assert sum(D.get(j-2*s-p-q,0) for p in P for q in P)==1
        tests.append({"a":a,"t":t,"h":h,"j_minus_2s":j-2*s,"j_minus_3s":j-3*s,
                      "coefficient_of_C_in_G_minus_F":coeff})
    return tests

def supplied(name):
    p = ROOT/"review"/("Green28-R23-"+name+".py")
    value = json.loads(subprocess.check_output([sys.executable,"-X","utf8","-S","-B",str(p)]))
    assert value==json.loads(p.with_suffix(".json").read_bytes())
    return value

def measure():
    assert __debug__
    front = independent_prefixes()
    checker = supplied("eight-controls")
    assert front == {k:checker[k] for k in front}
    mask = supplied("mask-control")
    assert mask["remaining"]==0 and mask["rows"][-1]["j"]==21
    reflected = supplied("reflected-identity")
    located = supplied("four-slots")
    return {"long_prefixes":{"total":checker["prefixes"],**front},
            "reflected_integer_identity": reflected, "four_slot_comparisons": located["control_counts"],
            "local_unit_shift":unit_rows(),"third_slot":sign_boundaries(),
            "fixed_quartic_control":{"last_row":21,"remaining":0}}

if __name__=="__main__":
    print(json.dumps(measure(),indent=2,sort_keys=True))
