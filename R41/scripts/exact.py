"""Exact, dependency-free controls for the R41 proof. No Lean invocation."""
from fractions import Fraction as F
from itertools import product

def add(*vectors):
    return tuple(map(sum, zip(*vectors)))

def scale(n, vector):
    return tuple(n * value for value in vector)

def times_a(vector, k, m, L):
    # Basis 1,a,a². This checker uses the actual a coefficient, i.e. minus q.
    x, y, z = vector
    return (L*z, x-m*z, y-k*z)

def poly(a, k, m, L):
    return a**3 + k*a**2 + m*a - L

def gram(label, j, k, m):
    w, minus_q, r = label
    q = -minus_q
    d = w-m*r-k*q
    new_d = d-2*j*q+j*j*r
    new_q = q-j*r
    return (new_d, new_q, new_d*r+new_q*(new_q-1))

one, h = (1,0,0), (1,-1,0)
zero = (0,0,0)

def test_four():
    # These polynomial identities have degree at most 2 in tau and 1 in D.
    # Four distinct values for each are sufficient by polynomial interpolation.
    checks = 0
    for eps,c,x,y in product(range(2),repeat=4):
        for tau,D in product((-3,0,1,4), repeat=2):
            k = -tau-1-2*eps
            q = 1+eps
            D0 = -k
            m = tau*tau+(1+eps)*tau+1+2*c-x+tau*y
            L = m-D
            t = (1,-q,1)
            z = (1-L,m-c-q,-tau)
            def a(label):
                return times_a(label,k,m,L)
            row3 = add(z,scale(c,a(one)),scale(eps,a(h)),a(t))
            assert row3 == one
            base = add(scale(x,t),scale(y,z),scale(c,a(h)),scale(eps,a(t)),a(z))
            b = 1-base[0]
            v = b-base[1]
            assert add(base,scale(b,h),scale(v,a(one))) == one
            assert b == 1+L*(tau-eps)-x+(L-1)*y
            assert v == L-D*(tau-eps)+eps*x+(eps+c-D)*y-c-eps
            assert -v == (D-D0)*(1+tau-eps+y)+(tau-c)+(1-eps)*x+(1+eps-c)*y
            checks += 1
    return checks

def test_survivors():
    survivors = []
    for eps,c,x,y in product(range(2),repeat=4):
        if x*y or (1-c)+(1-eps)*x+(1+eps-c)*y:
            continue
        k = -2-2*eps
        m = 3+eps+2*c-x+y
        L = m+k
        q = 1+eps
        t,z = (1,-q,1),(1-L,m-c-q,-1)
        survivors.append((k,m,L,q,-1))
        if not eps:
            assert poly(F(3,5),k,m,L) < 0
            assert F(3,5)*(1+F(3,4)) > 1
        else:
            d = m-5
            assert d in (0,1)
            assert gram(t,2,k,m) == (-d,0,-d)
            assert gram(z,2,k,m) == (1,-d,2*d-1)
            assert gram(h,2,k,m)[2] == 0
    return sorted(survivors)

def test_late():
    k,m,L = -1,2,1
    t = (1,-1,1)
    assert times_a(t,k,m,L) == h
    assert poly(F(1,2),k,m,L)<0<poly(F(3,5),k,m,L)
    assert gram(t,1,k,m) == (-1,0,-1)
    assert gram(h,1,k,m)[2] == 0
    assert gram((0,1,-1),1,k,m) == (2,0,-2)
    assert add(t,(0,1,-1)) == one
    for r,n in product((2,3,4,5),range(2)):
        z = (1-n,n-r,r)
        assert add(z,scale(n,h),scale(r,times_a(h,k,m,L))) == one
        assert gram(z,1,k,m) == (1-2*r,-n,r*(1-2*r)+2*n)
        assert gram(z,1,k,m)[2] < 0

def coeff(A,B,k):
    return sum(A[i]*B[k-i] for i in range(k+1))

def test_prefix():
    # Exhaustively check the endpoint formulas after (9) on short masks.
    # No assertion is made that these masks extend to genuine products.
    count = 0
    for p in range(1,5):
        for interior in product(range(3),repeat=2*p-1):
            U = [1]+[int(b==1) for b in interior]+[0]
            Z = [1]+[int(b==2) for b in interior]+[0]
            if coeff(U,Z,p) or coeff(U,Z,2*p):
                continue
            if any(coeff(U,Z,i)>1 for i in range(2*p)):
                continue
            for eps,c,x,y in product(range(2),repeat=4):
                W = [U[i]+(eps*U[i-p] if i>=p else 0) for i in range(2*p)]+[c]
                G = Z[:-1]+[0]
                J = Z[:-1]+[x]
                I = [0]*p+Z[:p]+[y]
                if x*y or max(W)>1 or any(a*b for a,b in zip(J,I)):
                    continue
                assert (coeff(U,G,2*p),coeff(W,Z,2*p),coeff(W,G,p)) == (0,c,eps)
                assert (coeff(U,J,p),coeff(U,I,p)) == (0,1)
                assert (coeff(W,G,2*p),coeff(W,J,p),coeff(W,I,p)) == (c,eps,1)
                assert (coeff(U,J,2*p),coeff(U,I,2*p)) == (x,y)
                count += 1
    return count
