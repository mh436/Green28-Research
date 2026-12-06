"""Exact R18 reviewer experiment. Run with Python 3.10+; only the standard library is used.
The handoff gives the mathematical bridge to coefficients of actual polynomials.
"""
from fractions import Fraction
from itertools import combinations_with_replacement, permutations, product
from math import isqrt
import json

CORES = {
    (-3, -1, "1", "-3"): [[-1,0,0,0],[0,-1,0,0],[0,0,-1,0],[0,0,0,-1],[0,0,0,0]],
    (-2, -1, "1", "-2"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "-3", "5"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "-1", "2"): [[-2,1,0,0],[-1,0,0,0],[-1,1,-1,0],[-1,1,0,-1],[-1,1,0,0],[0,-1,0,0],[0,0,-1,0],[0,0,0,-1],[0,0,0,0],[0,1,-1,-1],[0,1,-1,0],[0,1,0,-2],[0,1,0,-1]],
    (-1, -1, "-1/5", "3/5"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "3/11", "-1/11"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "2/5", "-1/5"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "3/5", "-4/5"): [[-1,1,0,0],[0,0,0,0]],
    (-1, -1, "2", "-3"): [[-1,1,0,0],[0,0,0,0],[1,-1,0,0]],
}
ZERO, ONE, U, V = (0, 0), (1, 0), (0, 1), (1, -1)
ORIGIN = (0, 0, 0, 0)
BASIS = tuple(tuple(int(i == j) for i in range(4)) for j in range(4))
TRIPLES = tuple(q for q in product(range(5), repeat=3) if sum(q) <= 4)

def add(x, y):
    return (x[0] + y[0], x[1] + y[1])

def sub(x, y):
    return (x[0] - y[0], x[1] - y[1])

def scale(k, x):
    return (k * x[0], k * x[1])

def sign(x):
    return (x > 0) - (x < 0)

class Quadratic:
    """A chosen irrational root u of u^2 - b*u + c, and rational pairs x0+x1*u."""
    def __init__(self, b, c, branch):
        self.b, self.c, self.branch = b, c, branch
        self.discriminant = b * b - 4 * c

    def multiply(self, x, y):
        prod = x[1] * y[1]
        return (x[0]*y[0] - self.c*prod, x[0]*y[1] + x[1]*y[0] + self.b*prod)

    def divide(self, x, y):
        adjoint = (y[0] + self.b*y[1], -y[1])
        norm, linear = self.multiply(y, adjoint)
        assert linear == 0 and norm
        return tuple(Fraction(z, norm) for z in self.multiply(x, adjoint))

    def sign(self, x):
        a = 2*x[0] + self.b*x[1]
        b = self.branch*x[1]
        if not a:
            return sign(b)
        if not b or sign(a) == sign(b):
            return sign(a)
        return sign(a) * sign(a*a - b*b*self.discriminant)

def irrational_roots(c0, c1, c2):
    """The rational case is excluded for actual factors by the primitive-product lemma."""
    b, c = -Fraction(c1, c2), Fraction(c0, c2)
    disc = b*b - 4*c
    if disc <= 0:
        return
    if isqrt(disc.numerator)**2 == disc.numerator and isqrt(disc.denominator)**2 == disc.denominator:
        return
    for branch in (1, -1):
        field = Quadratic(b, c, branch)
        if field.sign(U) > 0 and field.sign(V) > 0:
            yield field

def candidate_sources():
    # H=2u or 2v. A complete w-row yields w=(1-i*u-j*v)/(u+k).
    for coeffs in ((1, -3, 1), (-1, 1, 1)):
        for field in irrational_roots(*coeffs):
            for i, j, k in TRIPLES:
                numerator = sub(sub(ONE, scale(i, U)), scale(j, V))
                yield field, field.divide(numerator, add(U, (k, 0)))
    # H=2w, u+w or v+w. Each supplies a quadratic expression for w.
    for c0, c1, c2 in ((Fraction(1,2), Fraction(-1,2), Fraction(1,2)), (1,-2,1), (0,0,1)):
        for i, j, k in TRIPLES:
            # At an actual u-column: u^2 + i*u + j*v + k*w = 1.
            for field in irrational_roots(j + k*c0 - 1, i - j + k*c1, 1 + k*c2):
                yield field, (c0 - field.c*c2, c1 + field.b*c2)

def coefficient_rows(field, w):
    symbols = (ZERO, ONE, U, V, w)
    rows = [[] for _ in symbols]
    for p in combinations_with_replacement(range(5), 4):
        summands = ZERO
        for index in p:
            summands = add(summands, symbols[index])
        for i, center in enumerate(symbols):
            if add(summands, field.multiply(U, center)) in (ZERO, ONE):
                rows[i].append(p)
    return rows

def get_alphabets():
    candidates = {}
    for field, w in candidate_sources():
        if w in (U, V) or field.sign(w) <= 0 or field.sign(sub(ONE, w)) <= 0:
            continue
        if w == sub(ONE, field.multiply(U, V)):
            continue
        key = (field.b, field.c, field.branch, w)
        candidates[key] = (field, w)
    passed = {}
    for field, w in candidates.values():
        rows = coefficient_rows(field, w)
        if not all(rows) or not any(row.count(0) == 2 for row in rows[3]):
            continue
        assert field.branch == 1
        key = (field.b, field.c, str(w[0]), str(w[1]))
        passed[key] = rows
    assert set(passed) == set(CORES)
    return passed

def pred_sites(center):
    return (center,) + tuple(tuple(x-y for x,y in zip(center, e)) for e in BASIS)

def strictly_negative_form(coefficients):
    return max(coefficients) <= 0 and min(coefficients) < 0

def domain(p):
    if p == ORIGIN:
        return (3,)  # b_t = v
    if p == BASIS[0]:
        return (1,)  # b_0 = 1
    if p in BASIS[1:]:
        return (0,)  # positive unit rows saturate these outputs
    if p == (-1, 1, 0, 0):
        return (2,)  # b_(a+t) = u for the least positive unit a
    n, m, i, j = p
    if strictly_negative_form((1-n, 1-n-m, i+j, j)):
        return (0,)  # index < 0
    if strictly_negative_form((-n, -n-m, i+j, j)):
        return (0, 1)  # index < t
    return (0, 1, 2, 3, 4)

def solve(rows, centers):
    """Exact extensional constraints, arc consistency, and complete disjoint splits."""
    layouts = [pred_sites(center) for center in centers]
    sites = sorted({s for layout in layouts for s in layout})
    rules = tuple((i, *perm) for i, block in enumerate(rows)
                  for multiset in block for perm in sorted(set(permutations(multiset))))
    indices = {s: i for i, s in enumerate(sites)}
    scopes = [[indices[s] for s in layout] for layout in layouts]
    domains = [sum(1 << val for val in domain(s)) for s in sites]
    initial = [[row for row in rules if all((1 << v) & domains[s] for s, v in zip(scope, row))]
               for scope in scopes]
    nodes = 0
    def visit(masks, tables):
        nonlocal nodes
        nodes += 1
        while True:
            changed = False
            updated = []
            for scope, choices in zip(scopes, tables):
                grouped = [0]*len(scope)
                survivors = []
                for row in choices:
                    if all(masks[s] & (1 << v) for s, v in zip(scope, row)):
                        survivors.append(row)
                        for j, val in enumerate(row):
                            grouped[j] |= 1 << val
                if not survivors:
                    return None
                updated.append(survivors)
                for s, allowed in zip(scope, grouped):
                    if allowed != masks[s]:
                        masks[s] = allowed
                        changed = True
            tables = updated
            if not changed:
                break
        splits = [(m.bit_count(), s) for s,m in enumerate(masks) if m.bit_count() > 1]
        if not splits:
            model = [m.bit_length()-1 for m in masks]
            assert all(tuple(model[s] for s in scope) in rules for scope in scopes)
            return model
        _, site = min(splits)
        for val in range(5):
            if masks[site] & (1 << val):
                child = masks.copy()
                child[site] = 1 << val
                answer = visit(child, tables)
                if answer is not None:
                    return answer
        return None
    solution = visit(domains, initial)
    return solution, nodes, len(sites)

def main():
    alphabets = get_alphabets()
    report = []
    for key in CORES:
        rows = alphabets[key]
        centers = [tuple(c) for c in CORES[key]]
        model, nodes, site_count = solve(rows, centers)
        assert model is None
        # For each individual deleted row of centers, demand an actual satisfying assignment.
        for omit in range(len(centers)):
            reduced = centers[:omit] + centers[omit+1:]
            witness, _, _ = solve(rows, reduced)
            assert witness is not None
        report.append(dict(trace=key[0], norm=key[1], third_value=key[2:],
                           centers=len(centers), sites=site_count, contradiction_nodes=nodes,
                           deletion_controls=len(centers)))
    print(json.dumps(dict(alphabets=len(report), results=report), indent=2))

if __name__ == "__main__":
    main()
