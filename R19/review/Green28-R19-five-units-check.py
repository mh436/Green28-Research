"""R19 reviewer check: a one-fraction factor with five units cannot face three fractional values.

Assumptions and their connection to real convolution are detailed in Green28-R19-five-units.txt.
All inequalities, quadratic coefficients and finite word checks are exact. Python 3.10+; no dependencies.
"""
from fractions import Fraction
from itertools import product, combinations_with_replacement, permutations
from math import isqrt
import json

# Algebraic coordinates (trace, norm, integer intercept and slope of w).
CORES = {
    (-4, -1, 1, -4): [[-1,0,0,0,0],[0,-1,0,0,0],[0,0,-1,0,0],[0,0,0,-1,0],[0,0,0,0,0]],
    (-3, -1, 1, -3): [[-1,0,0,0,0],[0,-1,0,0,0],[0,0,-1,0,0],[0,0,0,-1,0],[0,0,0,0,-1],[0,0,0,0,0]],
    (-2, -1, 1, -2): [[-1,1,0,0,0],[0,0,0,0,0]],
    (-1, -1, -3, 5): [[-1,1,0,0,0],[0,0,0,0,0]],
    (-1, -1, -1, 2): [[-2,1,0,0,0],[-1,0,0,0,0],[-1,1,-1,0,0],[-1,1,0,-1,0],[-1,1,0,0,-1],[-1,1,0,0,0],[0,-1,0,0,0],[0,0,-1,0,0],[0,0,0,-1,0],[0,0,0,0,-1],[0,0,0,0,0],[0,1,-1,-1,0],[0,1,-1,0,-1],[0,1,-1,0,0],[0,1,0,-2,0],[0,1,0,-1,-1],[0,1,0,-1,0],[0,1,0,0,-2],[0,1,0,0,-1]],
    (-1, -1, 2, -3): [[-1,1,0,0,0],[0,0,0,0,0],[1,-1,0,0,0]],
}
ZERO, ONE, U, V = (0,0), (1,0), (0,1), (1,-1)
LETTERS = "01uvw"
BASIS = tuple(tuple(int(i == j) for i in range(5)) for j in range(5))
ORIGIN = (0, 0, 0, 0, 0)
CONTACT = (-1, 1, 0, 0, 0)
COUNTS = tuple(q for q in product(range(6), repeat=3) if sum(q) <= 5)

def sign(x):
    return (x > 0) - (x < 0)

def quadratic_sign(t, disc, branch, x):
    # 2*(a+b*u) = (2*a+b*t) + branch*b*sqrt(disc).
    a, b = 2*x[0] + x[1]*t, branch*x[1]
    if not a:
        return sign(b)
    if not b or sign(a) == sign(b):
        return sign(a)
    return sign(a)*sign(a*a - b*b*disc)

def scalar_candidates():
    """Coordinate matching at the endpoint and one actual fractional column."""
    for i,j,k in COUNTS:
        if i+j+k != 2:
            continue
        for I,J,K in COUNTS:
            if k:
                # Endpoint H = i*u + j*v + k*w and u^2+I*u+J*v+K*w=1.
                den = k+K
                t = Fraction(k*(J-I) + K*(1+i-j), den)
                n = Fraction(k*(J-1) + K*(1-j), den)
                intercept = (1-n-j)/k
                slope = (t-1-i+j)/k
            else:
                # Endpoint determines t,n; the actual w-column determines w.
                t, n = 1+i-j, 1-j
                # (u+K) * (intercept+slope*u) = 1-J + (J-I)*u.
                den = K*(t+K)+n
                if not den:
                    continue  # then the polynomial vanishes at rational -K
                intercept = Fraction((t+K)*(1-J)+n*(J-I), den)
                slope = Fraction(K*(J-I)-(1-J), den)
            if all(val.denominator == 1 for val in (t,n,intercept,slope)):
                yield tuple(map(int,(t,n,intercept,slope)))

def allowed_rows(t,n,w):
    """For each central symbol, the possible multisets in the five unit slots."""
    symbols = ZERO, ONE, U, V, w
    rows = [[] for _ in symbols]
    for row in combinations_with_replacement(range(5), 5):
        a = sum(symbols[s][0] for s in row)
        b = sum(symbols[s][1] for s in row)
        for s,(x,y) in enumerate(symbols):
            # u*(x+y*u) = -n*y + (x+t*y)*u.
            pair = (a-n*y, b+x+t*y)
            if pair == ZERO or pair == ONE:
                rows[s].append(row)
    return rows

def classify():
    result = {}
    for t,n,x,y in set(scalar_candidates()):
        disc = t*t - 4*n
        if disc <= 0 or isqrt(disc)**2 == disc:
            continue
        w = x,y
        if w in (U,V,(1-n,t-1)):
            continue
        for branch in (-1,1):
            if any(quadratic_sign(t,disc,branch,s) <= 0 for s in (U,V,w,(1-x,-y))):
                continue
            rows = allowed_rows(t,n,w)
            if not all(rows):
                continue
            if not any(row.count(0) == 3 for row in rows[3]):
                continue
            assert branch == 1  # an output of enumeration, not an assumption
            result[(t,n,x,y)] = rows
    assert result.keys() == CORES.keys()
    return result

def neighbors(site):
    return (site,) + tuple(tuple(a-b for a,b in zip(site,e)) for e in BASIS)

def negative(coeffs):
    return max(coeffs) <= 0 and min(coeffs) < 0

def site_domain(site):
    if site == ORIGIN:
        return (3,)
    if site == BASIS[0]:
        return (1,)
    if site in BASIS[1:]:
        return (0,)
    if site == CONTACT:
        return (2,)
    n,m,i,j,k = site
    if negative((1-n,1-n-m,i+j+k,j+k,k)):
        return (0,)
    if negative((-n,-n-m,i+j+k,j+k,k)):
        return (0,1)
    return tuple(range(5))

def solve(rows, centers):
    """Exact propagation followed by a disjoint split of any unfixed finite symbol."""
    legal = [(s,*p) for s,block in enumerate(rows) for r in block for p in sorted(set(permutations(r)))]
    layouts = [neighbors(c) for c in centers]
    sites = sorted({s for layout in layouts for s in layout})
    ids = {p:i for i,p in enumerate(sites)}
    scopes = [tuple(ids[s] for s in layout) for layout in layouts]
    masks = [sum(1 << v for v in site_domain(s)) for s in sites]
    nodes = 0
    def visit(domains,tables):
        nonlocal nodes
        nodes += 1
        while True:
            changed = False
            narrowed = []
            for scope,table in zip(scopes,tables):
                kept = []
                new_masks = [0]*len(scope)
                for row in table:
                    if all(domains[s] & (1 << v) for s,v in zip(scope,row)):
                        kept.append(row)
                        for i,v in enumerate(row):
                            new_masks[i] |= 1 << v
                if not kept:
                    return None
                narrowed.append(kept)
                for s,m in zip(scope,new_masks):
                    if m != domains[s]:
                        domains[s] = m
                        changed = True
            tables = narrowed
            if not changed:
                break
        options = [(m.bit_count(),s) for s,m in enumerate(domains) if m.bit_count()>1]
        if not options:
            values = [m.bit_length()-1 for m in domains]
            assert all(tuple(values[s] for s in scope) in legal for scope in scopes)
            assert all(v in site_domain(s) for s,v in zip(sites,values))
            return values
        site = min(options)[1]
        for v in range(5):
            if domains[site] & (1 << v):
                child = domains.copy()
                child[site] = 1 << v
                witness = visit(child,tables)
                if witness is not None:
                    return witness
        return None
    model = visit(masks,[legal]*len(scopes))
    return model,nodes,len(sites),len(legal)

def main():
    results = []
    for key,rows in sorted(classify().items()):
        centers = [tuple(c) for c in CORES[key]]
        model,nodes,sites,tiles = solve(rows,centers)
        assert model is None
        for i in range(len(centers)):
            model,_,_,_ = solve(rows,centers[:i]+centers[i+1:])
            assert model is not None
        results.append(dict(trace=key[0],norm=key[1],w=key[2:],centers=len(centers),
                            sites=sites,ordered_rows=tiles,contradiction_nodes=nodes,
                            positive_deletion_controls=len(centers)))
    print(json.dumps(dict(alphabets=len(results),results=results,
                          total_deletions=sum(r["positive_deletion_controls"] for r in results)),indent=2))

if __name__ == "__main__":
    main()
