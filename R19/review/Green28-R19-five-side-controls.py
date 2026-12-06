"""Exact sample controls for the unbounded proofs in Green28-R19-five-side-bounds.txt.
The argument for all K is symbolic. These regressions include the relaxed patterns at which
the two counting contradictions would cease to apply. Run with Python 3.10+.
"""
import itertools
import json

ZERO, ONE, U, V = (0,0), (1,0), (0,1), (1,-1)

def mul_u(letter, trace, norm):
    x,y = letter
    return -norm*y, x+trace*y

def normalized_output(center, counts, trace, norm, w):
    i,j,k = counts
    x,y = mul_u(center,trace,norm)
    return x+j+k*w[0], y+i-j+k*w[1]

def complete_rows(center, trace, norm, w, k_limit):
    a,b = mul_u(center,trace,norm)
    out = set()
    for k in range(k_limit+1):
        # Invert the remaining two coordinates, since u and v are independent.
        j = 1-a-k*w[0]
        i = j-b-k*w[1]
        if i >= 0 and j >= 0:
            counts = (i,j,k)
            assert normalized_output(center,counts,trace,norm,w) == ONE
            out.add(counts)
    return out

def check_cardinalities(K):
    # For I, w=u^2>1/(K+1)^2; for II, u>1/2 and w=u^3/(K-1)>1/(8(K-1)).
    norm, trace, w = -1,-K,(1,-K)
    assert complete_rows(U,trace,norm,w,(K+1)**2) == {(K,0,0)}
    assert complete_rows(V,trace,norm,w,(K+1)**2) == {(0,1,1),(K-1,0,2)}
    # One extra low unit slot removes the elementary cardinality obstruction.
    assert K-1+2 == K+1
    assert normalized_output(V,(K-1,0,2),trace,norm,w) == ONE
    l = K-1
    norm,trace,w = -l,-l,(-l,K)
    cap = 8*l
    assert complete_rows(V,trace,norm,w,cap) == {(0,K,0)}
    assert {x for x in complete_rows(U,trace,norm,w,cap) if x[1]} == {(0,1,1)}
    assert {x for x in complete_rows(w,trace,norm,w,cap) if x[1]} == {(0,1,K)}
    assert {x for x in complete_rows(ZERO,trace,norm,w,cap) if x[2]} == {(0,K,1)}
    # Two high v slots and K low slots occupied by 0,w and K-2 copies of v
    # are consistent with a single zero-centered complete row.
    assert normalized_output(ZERO,(0,(K-2)+2,1),trace,norm,w) == ONE
    # One extra w in the high slots is consistent with the last w-row.
    assert normalized_output(w,(0,1,(K-1)+1),trace,norm,w) == ONE
    return 6,3

def check_third_family():
    trace,norm,w = -1,-1,(2,-3)
    assert complete_rows(U,trace,norm,w,16) == {(1,0,0)}
    assert {r for r in complete_rows(V,trace,norm,w,16) if sum(r)<=2} == {(0,2,0),(1,0,1)}
    assert (1-w[0],-w[1]) not in (ZERO,ONE,U,V,w)
    assert (1-w[0],-w[1]-1) not in (ZERO,ONE,U,V,w)

def check_indices():
    n = collisions = below_zero = 0
    for t in range(3,9):
        for size in range(2,min(t,4)+1):
            for inside in itertools.combinations(range(1,t),size-1):
                left = (0,*inside)
                a = inside[0]
                for gaps in ((1,2,3),(1,t+1,2*t+1),(t-1,t,t+1)):
                    right = tuple(t+j for j in gaps)
                    for p,q in itertools.product(right, repeat=2):
                        xpq,ypq = 3*t-p-q, 3*t+a-p-q
                        assert xpq < t and ypq < t+a
                        assert p+(ypq-t) == 2*t+a-q
                        assert q+(ypq-t) == 2*t+a-p
                        assert 2*t+a-p < t+a and 2*t-p < t
                        below_zero += int(xpq<0 or ypq<0)
                        for r in left:
                            assert 3*t+a-r-a == 3*t-r
                            assert 3*t+a-p-a == 3*t-p
                            assert t+(2*t-p) == r+(3*t-p-r)
                        collisions += int(p == q)
                        n += 1
    assert collisions and below_zero
    return n,collisions,below_zero

def main():
    upper = 40
    for K in range(2,upper+1):
        check_cardinalities(K)
    check_third_family()
    cases,collisions,negative = check_indices()
    print(json.dumps(dict(integer_parameters=[2,upper],parameters_tested=upper-1,
                          row_laws_per_parameter=6,relaxed_positive_rows_per_parameter=3,
                          third_family="coordinate identities passed",
                          signed_index_checks=cases,same_high_index=collisions,
                          checks_with_negative_subscript=negative),indent=2))

if __name__ == "__main__":
    main()
