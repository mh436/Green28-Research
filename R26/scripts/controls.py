"""Exact local controls for R26. Some inputs are deliberately relaxed formal words."""
from collections import Counter
from fractions import Fraction
from itertools import product
import json
from random import Random


def at(word, j):
    return word[j] if 0 <= j < len(word) else 0


def multiply(word, factor):
    return [sum(c * at(word, j-i) for i, c in enumerate(factor) if c and i <= j)
            for j in range(len(word))]


def divide(word, mask):
    assert mask[0] == 1
    result = []
    for j, value in enumerate(word):
        result.append(value - sum(mask[i] * at(result, j-i)
                                  for i in range(1, min(j+1, len(mask))) if mask[i]))
    return result


def adjacent_quotients():
    accepted = Counter()
    uf = sorted({Fraction(p, d) for d in range(2, 18) for p in range(1, d)})
    for u, e, m, l in product(uf, (-1, 0, 1), range(-2, 4), range(-2, 4)):
        b = m - u*(1-u+e)
        c = l - u*(2*u-1-e)
        if 0 <= b <= 1 and 0 <= c <= 1 and b+u*(1-u) <= 1 and b+c+u*u <= 1:
            assert (m,l) == ((0,1) if e == -1 else (1,0))
            accepted[f"E={e}, pair={m},{l}"] += 1
    assert len(accepted) == 3
    return {"unique_rational_probes": len(uf), "admissible": dict(sorted(accepted.items()))}


def reflected_norm_rows():
    rng = Random(2601)
    counts = Counter()
    omitted = None
    for a in range(1, 9):
        for x in range(a):
            t = 3*a+x
            for h in range(1, 2*a):
                s = t+h
                end = 3*t+a
                mask = [1]+[int(z == a or (z >= 2*a and rng.randrange(3) == 0)) for z in range(1,end+1)]
                d = [1]+[rng.randrange(-2,3) for _ in range(end)]
                powers = [d]
                for _ in range(4):
                    powers.append(multiply(powers[-1],mask))
                for c in (-2, -1, 1, 3):
                    def word(r):
                        return [at(powers[4],j)+at(powers[3],j-r)+at(powers[2],j-2*r)
                                +c*at(powers[1],j-3*r)+2*at(d,j-4*r) for j in range(end+1)]
                    f = word(t)
                    g = word(s)
                    q = divide(f,mask)
                    jword = divide(q,mask)
                    kword = divide(jword,mask)
                    for i in (3*t, 3*t+a):
                        value = (f[i]+at(q,i-s)-at(q,i-t)+at(jword,i-2*s)-at(jword,i-t-s)
                                 +(1-c)*at(kword,i-3*t)-at(kword,i-t-2*s)+c*at(kword,i-3*s))
                        assert value == g[i]
                        counts["signed_rows"] += 1
                        if i == 3*t+a:
                            for name, condition in (("3h=a",3*h==a),("2h=a",2*h==a),("h=x",h==x)):
                                if condition:
                                    counts[name] += 1
                            if 3*h==a and omitted is None:
                                assert c*at(kword,0) != 0
                                omitted = {"a":a,"t":t,"h":h,"c":c,"actual":value,
                                           "after_deleting_third_slot":value-c*at(kword,0)}
    return {"rows":dict(sorted(counts.items())),"deleted_slot_control":omitted}


def first_missing():
    rng = Random(2602)
    counts = Counter()
    maximum = None
    example = None
    for a in range(1,8):
        for m in range(4,9):
            i = m*a
            j = i+a
            for r in range(i+1,i+2*a+2):
                for _ in range(4):
                    p = [int(z%a==0) if z<i else (0 if z==i else rng.randrange(2)) for z in range(j+1)]
                    mass = [rng.randrange(2) for z in p]
                    mass[0] = 1
                    for z in range(a,i,a):
                        mass[z] = 0
                    square = divide(divide(mass,p),p)
                    cube = divide(square,p)
                    correction = sum((p[i+z]-p[i+z-a])*mass[a-z] for z in range(a+1))
                    assert square[i] == mass[i]+2 and cube[i] == mass[i]+3
                    assert correction >= 0 and cube[j] == mass[j]-3*mass[i]-3*(correction+3)
                    assert cube[j] <= -8
                    counts["words"] += 1
                    counts["below" if j<r else "contact" if j==r else "above"] += 1
                    maximum = cube[j] if maximum is None else max(maximum,cube[j])
                    if j>=r and cube[j]==-8 and example is None:
                        example = dict(a=a,i=i,r=r,units=[z for z,bit in enumerate(p) if bit],
                                       mass=mass,quadratic_lead=square[i],cubic_lead=-cube[j])
    assert maximum == -8 and example is not None
    return {"counts":dict(sorted(counts.items())),"largest_fourth_read":maximum,"sharp_local_example":example}


def exhaustive_loss_boundary():
    """Exhaust the boundary bits that enter the extra two coordinates in small sections."""
    checked = 0
    signed = 0
    baseline = {(1,-1),(1,1),(2,1),(2,-2),(3,-1),(3,1),(3,-3),(3,3)}
    for a, m in product(range(1,5),(4,5)):
        i = m*a
        j = i+a
        for tail, front in product(product((0,1),repeat=a),product((0,1),repeat=a-1)):
            p = [int(z%a==0) for z in range(i)]+[0]+list(tail)
            for at_loss, at_edge in product((0,1),(-2,-1,0,1)):
                mass = [1]+list(front)+[0]*(j-a+1)
                mass[i],mass[j] = at_loss,at_edge
                square = divide(divide(mass,p),p)
                cube = divide(square,p)
                edge = sum((p[i+z]-p[i+z-a])*mass[a-z] for z in range(a+1))
                assert edge >= 0 and cube[j] == at_edge-3*at_loss-3*(edge+3)
                assert len(baseline | {(2,square[i]),(3,-cube[j])}) == 10
                checked += 1
                signed += at_edge<0
    return {"local_boundary_assignments":checked,"with_relaxed_negative_edge_mass":signed}


def prefix_lift():
    rng = Random(2603)
    comparisons = 0
    first_failure = None
    for a in range(1,7):
        for t in range(3*a,8*a):
            for _ in range(5):
                end = t+a+1
                p = [int(z%a==0) if z<=t else rng.randrange(2) for z in range(end+1)]
                b = [1]+[rng.randrange(-2,3) for _ in range(end)]
                u = divide(b,p)
                tail = [v-w for v,w in zip(multiply(b,p),b)]
                for i in range(t+a+1):
                    assert u[i] == b[i]-tail[i]+at(tail,i-a)
                    comparisons += 1
                wrong = b[end]-tail[end]+at(tail,end-a)
                if u[end]!=wrong and first_failure is None:
                    first_failure = {"a":a,"t":t,"index":end,"actual":u[end],"truncated_claim":wrong}
    assert first_failure is not None
    return {"exact_coefficients":comparisons,"first_index_outside_guarantee":first_failure}


def measure():
    return {"adjacent_quotients":adjacent_quotients(),"signed_flip":reflected_norm_rows(),
            "inverse_update":prefix_lift(),"first_missing":first_missing(),
            "exhaustive_loss_boundary":exhaustive_loss_boundary()}


if __name__ == "__main__":
    print(json.dumps(measure(),sort_keys=True,indent=2))
