"""Recover the five relaxed cubic alphabets and all 30 center rows over Z[u]."""
from fractions import Fraction
from itertools import product
import json
from pathlib import Path

ONE = (1, 0, 0)
U = (0, 1, 0)
V = (1, -1, 0)
U2 = (0, 0, 1)
UV = (0, 1, -1)
LO = Fraction(68232, 100000)
HI = Fraction(68233, 100000)


def bounds(v):
    # The cubic is strictly increasing. All values are linear in 1, u, u^2.
    assert LO**3+LO<1<HI**3+HI
    intervals = [(Fraction(1),Fraction(1)),(LO,HI),(LO**2,HI**2)]
    endpoints = [sorted((a*lo,a*hi)) for a,(lo,hi) in zip(v,intervals)]
    return sum(x[0] for x in endpoints),sum(x[1] for x in endpoints)


def fraction(v):
    if v in ((0,0,0),ONE):
        return False
    lo,hi = bounds(v)
    assert lo>0 or hi<0
    assert lo>1 or hi<1
    return 0<lo and hi<1


def remainder(target, terms):
    return tuple(target[k]-sum(n*v[k] for n,v in terms) for k in range(3))


def u_times(v):
    a,b,c = v
    return (c,a-c,b)


def centers(z,w):
    result = {}
    for name,v in {"empty":(0,0,0),"unit":ONE,"u":U,"v":V,"z":z,"w":w}.items():
        target = remainder(ONE,[(1,u_times(v))])
        possibilities = []
        # Every ordinary fractional value exceeds 1/18. For fixed Z,W counts
        # the ordinary u,v counts are determined by the constant/linear coordinates.
        assert min(bounds(x)[0] for x in (U,V,z,w))>Fraction(1,18)
        for l,m in product(range(18),repeat=2):
            j,linear,quad = remainder(target,[(l,z),(m,w)])
            i = linear+j
            if quad == 0 and i>=0 and j>=0:
                possibilities.append([i,j,l,m])
        result[name] = sorted(possibilities)
    return result


def check(reference):
    spectra = set()
    assert min(bounds(v)[0] for v in (U,V))>Fraction(1,4)
    for i,j in product(range(4),repeat=2):
        z = remainder(ONE,[(1,UV),(i,U),(j,V)])
        if not fraction(z):
            continue
        for a,b in product(range(4),repeat=2):
            w = remainder(ONE,[(1,U2),(1,z),(a,U),(b,V)])
            if fraction(w):
                spectra.add((z,w))
    recorded = {(tuple(x["Z"]),tuple(x["W"])):x["rows"] for x in reference["rows"]}
    assert spectra == recorded.keys()
    surviving = []
    for z,w in sorted(spectra):
        actual = centers(z,w)
        assert actual == {k:sorted(entries) for k,entries in recorded[z,w].items()}
        if all(actual.values()):
            surviving.append({"Z":list(z),"W":list(w)})
    return {"candidate_spectra":len(spectra),"center_types":6*len(spectra),
            "surviving_relaxed_spectra":surviving}


if __name__ == "__main__":
    project = Path(__file__).resolve().parents[1]
    records = json.loads((project/"review/Green28-R21-cubic-rows.json").read_bytes())
    print(json.dumps(check(records),indent=2))
