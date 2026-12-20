"""Small independent controls. All arithmetic is over integers, no use of floating roots."""
from collections import Counter
from itertools import product, combinations
import json


def local():
    # Coordinates in (1,a). At k+S a small slot already contributes a.
    # All older unit contributions are nonnegative integers. Aggregate them.
    z = (0, 0)
    h = (1, -1)
    one = (1, 0)
    def add(*rows):
        return tuple(map(sum, zip(*rows)))
    values = [z, one, h, (0, 1)]
    first = [v for v in values for n in range(2) if add(v, (n, 1)) == one]
    assert first == [h]
    out = []
    for mid, n1, n2, hit in product(values, range(2), range(2), range(2)):
        if add(h, mid, (n2, 1)) != one:
            continue
        if add(h, mid, (n1, hit)) == one:
            out.append((mid, n1, n2, hit))
    assert out == [(z, 0, 0, 1)]
    # In the final contradiction write G_(u-b)=X+D, G_(u+2d)=A+D+X.
    # A,D vanish by the d and e bans. Keep the two nonnegative contributions
    # to G_(u+2d) separate. Other entries of G_(2u+2d) are relaxed to a count.
    def models(left=True, right=True):
        count = 0
        for X, D, A, l0, l1, l2, extra in product(range(2), repeat=7):
            if A or D or (left and X + D) or (right and l2):
                continue
            if A + D + X == l0 + l1 and 1 + extra == l0 + l1 + l2:
                count += 1
        return count
    counts = [models(), models(False), models(True, False)]
    assert counts == [0, 2, 1]
    return dict(mass_solution=out, projected_models_both_drop_left_drop_right=counts)


def cube(indices):
    return Counter(map(sum, product(indices, repeat=3)))


def sweep(limit):
    ct = Counter()
    witness = {}
    for r, d in product(range(1, limit+1), repeat=2):
        b, e, S = 2*r, 2*r+d, 2*r+2*d
        P = (0,e,S)
        Q = (0,d,S)
        p3, q3 = cube(P), cube(Q)
        for x in range(1, S):
            u = S+x
            ct['parameters'] += 1
            for k in range(u+d+1):
                assert k+S+2*u+x < 5*u and k+u+d < 3*u
                assert k-x-u-e < 0 and k-2*u < 0 and k-x < 2*u
                assert [k-x-t for t in P] == [k-x,k-x-e,k-u]
                assert [k-x-u-t for t in P] == [k-x-u,k-x-u-e,k-2*u]
                assert [k+S+u-t for t in P] == [k+S+u,k+u+d,k+u]
                ct['indices_in_translation'] += 1
                if k-x-u >= 0:
                    ct['second_predecessor_nonnegative'] += 1
            assert [u+2*d-j*S for j in range(3)] == [u+2*d,x+2*d,x-b]
            assert abs(x+2*d-(u+d)) == e
            assert u-b < u and 2*u+S-b == 2*u+2*d < 3*u
            # Index checks for the alternative in remaining.md.
            assert u+2*e < 2*u+S and 2*u+b < 2*u+S
            assert [u+x-j*S for j in range(3)] == [u+x,2*x,2*x-S]
            assert u+x-b-S == 2*x-b == (2*x-S)+2*d
            for k in (0,x):
                J=2*e+k
                assert J < 2*u and J-2*S == k-2*d and J-3*e == k-e
                z={0,x,k+b}
                forbidden={d,e,S,r,r+d,S-r,u,2*u}
                if any(abs(y-y0) in forbidden for y,y0 in combinations(z,2)):
                    continue
                if k+b-x in z:
                    continue
                # Verify that every unmarked cubic argument is negative, explicitly
                # zero or excluded by a known distance. No cut on the true support.
                def prior(j):
                    if j in z:
                        return 1
                    assert (j<0 or j==k+b-x or
                            any(abs(y-j) in forbidden for y in z)), (r,d,x,k,j)
                    return 0
                def read(poly,i):
                    return sum(mult*prior(i-j) for j,mult in poly.items())
                pos = [read(p3,J-t) for t in (0,u)]
                neg = [read(q3,J-3*r-t) for t in (0,u)]
                assert pos == [6,0] and neg == [0,0]
                assert J-3*r+S < 2*u+S
                # K'_i=1 at the four actual hits. Elsewhere only i<e occurs.
                hits={J,J-S,J-b,J-b-S}
                assert hits=={J,b+k,S+k,k}
                def kp(i):
                    if i in hits:
                        assert any(i-t in z for t in P)
                        return 1
                    assert i<e
                    return prior(i)
                hk = [sum(kp(J-t-j*S)-kp(J-t-j*S-b) for j in range(3))
                      for t in (0,u)]
                sigma = int(k==x)
                assert hk==[0,-sigma]
                delta = hk[0]-hk[1]+pos[0]-pos[1]-neg[0]+neg[1]
                assert delta==6+sigma
                ct['delta_'+str(delta)] += 1
                if k==x and k>=2*d:
                    ct['boundary_2S'] += 1
                    if k>e:
                        ct['positive_J_minus_3e'] += 1
                        witness.setdefault("positive_J_minus_3e", [r,d,x,J-3*e])
                if k==x:
                    assert delta+hk[1] == 6
                    witness.setdefault("lost_u_correction", [r,d,x,delta,delta+hk[1]])
    assert ct['boundary_2S'] and ct['positive_J_minus_3e']
    return dict(limit=limit,counts=dict(sorted(ct.items())),controls=witness)


if __name__ == '__main__':
    print(json.dumps(dict(local=local(),sweep=sweep(16)),indent=2))
