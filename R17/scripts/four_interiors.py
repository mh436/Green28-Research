"""Generate the four-interior rational identities; replay with independent integer interpolation."""
from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import permutations,product
from pathlib import Path
import gzip,json
from math import prod
from interior_algebra import ONE,X,bezout,divide,minus,plus,poly,scale,times,total

ROOT=Path(__file__).resolve().parents[1]
CERT=ROOT/"evidence/four-interiors.json.gz"
N=range(4)
INDICES=list(permutations(N))
SIGNS=[(-1)**sum(p[i]>p[j] for i in N for j in range(i+1,4)) for p in INDICES]
FACTORS=((0,1),(-1,1),(1,1),(-2,1),(1,0,1),(2,-2,1),(1,-1,1),(-1,-1,1))

def integer_tuple(p):
    if any(Fraction(x).denominator!=1 for x in p):
        raise ValueError("Nonintegral coefficient")
    return tuple(map(int,p))

def matrices():
    for rowbits in product(*[[m for m in range(1,16) if not m>>i&1] for i in N]):
        yield tuple(tuple(int(i!=j and (rowbits[i]>>j)&1) for j in N) for i in N)

@lru_cache(None)
def minor(m):
    if not m:return ONE
    return total(scale(times(v,minor(tuple(r[:j]+r[j+1:] for r in m[1:]))),(-1)**j)
                 for j,v in enumerate(m[0]) if v)

def symbolics(c):
    m=tuple(tuple(X if i==j else poly(c[i][j]) for j in N) for i in N)
    z=[minor(tuple(tuple(ONE if j==k else m[i][j] for j in N) for i in N)) for k in N]
    return minor(m),z

def pairs_from_minors():
    pairs=set()
    for c in matrices():
        d,z=symbolics(c)
        w=integer_tuple(minus(times(d,X),z[0]))
        for e in range(1,16):
            end=minus(times(d,poly(1,-1,1)),total(z[j] for j in N if e>>j&1))
            pairs.add((integer_tuple(end),w))
    return sorted(pairs)

def generate():
    data=[]
    for E,W in pairs_from_minors():
        g,k,a,b=bezout(poly(*E),poly(*W))
        shape=[]
        for factor in FACTORS:
            mult=0
            while True:
                q,r=divide(g,poly(*factor))
                if r:break
                g=q;mult+=1
            shape.append(mult)
        assert g==ONE
        data.append([E,W,integer_tuple(a),integer_tuple(b),k,shape])
    raw=(json.dumps(data,separators=(",",":"))+"\n").encode()
    return gzip.compress(raw,compresslevel=9,mtime=0)

def at(p,x):return sum(a*x**i for i,a in enumerate(p))

def determinant_value(c,x,col=None):
    m=[[1 if j==col else x if i==j else c[i][j] for j in N] for i in N]
    return sum(s*m[0][p[0]]*m[1][p[1]]*m[2][p[2]]*m[3][p[3]] for s,p in zip(SIGNS,INDICES))

# Five exact samples distinguish D and all Cramer numerators; seven distinguish E and W.
def samples(c):
    vals=[]
    for x in range(7):
        d=determinant_value(c,x)
        zs=[determinant_value(c,x,j) for j in N]
        vals.append((d,zs))
    return vals

def check_identity(row):
    E,W,a,b,k,multiplicity=row
    if k<=0 or len(multiplicity)!=len(FACTORS) or any(type(v)!=int or v<0 for v in multiplicity):
        raise ValueError("Malformed factor list")
    # The degree bound and evaluations on distinct integer points verify a polynomial identity.
    degree=max(len(a)+len(E)-2,len(b)+len(W)-2,sum(v*(len(f)-1) for f,v in zip(FACTORS,multiplicity)))
    for x in range(degree+1):
        value=k*prod(at(f,x)**v for f,v in zip(FACTORS,multiplicity))
        if at(a,x)*at(E,x)+at(b,x)*at(W,x)!=value:
            raise ValueError("Invalid Bezout identity")
    if len(E)!=7 or E[-1]!=1 or len(W)!=6 or W[-1]!=1 or at(E,Fraction(1,2))==0:
        raise ValueError("Degree, leading coefficient or half-weight obstruction")
    return tuple(at(E,x) for x in range(7)),tuple(at(W,x) for x in range(7))

def replay(data=None):
    data=json.loads(gzip.decompress(CERT.read_bytes())) if data is None else data
    lookup={check_identity(row) for row in data}
    assert len(data)==len(lookup)
    hits=Counter()
    matrix_count=system_count=0
    for c in matrices():
        # Separate permutation determinant at seven integers; no symbolic-minor code used for coverage.
        matrix_count+=1
        vals=samples(c)
        w=tuple(x*d-z[0] for x,(d,z) in enumerate(vals))
        for mask in range(1,16):
            e=tuple(d*(1-x+x*x)-sum(z[j] for j in N if mask>>j&1) for x,(d,z) in enumerate(vals))
            assert (e,w) in lookup
            hits[e,w]+=1
            system_count+=1
    assert matrix_count==7**4 and system_count==matrix_count*15 and set(hits)==lookup
    bad=[*data[0]]
    bad[4]+=1
    try:check_identity(bad)
    except ValueError:pass
    else:raise ValueError("Accepted a corrupted identity")
    return dict(interior_columns=4,matrices=matrix_count,endpoint_subsets_per_matrix=15,
                labeled_systems=system_count,distinct_polynomial_pairs=len(data),
                distinct_common_factor_lists=len({tuple(x[-1]) for x in data}),
                checked_with="integer permutation determinants at 7 distinct points and exact polynomial identities",
                negative_control="corrupted Bezout multiplier rejected",proof_level="external exact computation")

if __name__=="__main__":
    if not __debug__:raise SystemExit("Run with assertions enabled.")
    p=ArgumentParser(description=__doc__);p.add_argument("--generate",action="store_true");p.add_argument("--record",action="store_true")
    args=p.parse_args()
    if args.generate:CERT.write_bytes(generate())
    result=replay()
    if args.record:
        from check import save
        save(ROOT/"logs/four-interiors.json",result)
    print(json.dumps(result,indent=2))
