"""Exact algebra tests of the coordinate formulas. No polynomial counterexamples are assumed."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter
from check import require, save, ROOT, digest


def plus(*ps):
    r = {}
    for p in ps:
        for i, c in p.items():
            r[i] = r.get(i, 0) + c
    return {i:c for i,c in r.items() if c}


def scale(p, c):
    return {i:c*d for i,d in p.items() if c*d}


def mul(*ps):
    r = {0:1}
    for p in ps:
        nxt = {}
        for i, c in p.items():
            for j, d in r.items():
                nxt[i+j] = nxt.get(i+j, 0) + c*d
        r = {i:c for i,c in nxt.items() if c}
    return r


def step(x):
    # Multiply a polynomial-valued vector by a, modulo a^n+a-1.
    return [x[-1],plus(x[0],scale(x[-1],-1)),*x[1:-1]]


def direct(h, U, V, W):
    # Build a cofactor independently of the projected recursion.
    # AB is rational in this test ring. It need not be binary.
    ah = scale(V,-1)
    B = [mul(*([U]*(h-i)+[ah]*i),W) for i in range(h+1)]
    B[0] = plus(B[0],B[-1])
    prod = [plus(mul(U,x),mul(V,y)) for x,y in zip(B,step(B))]
    require(all(not p for p in prod[1:]),"nonrational product")
    projections = []
    z = B
    for _ in range(h+1):
        projections.append(z[-1])
        z = step(z)
    return B,projections[::-1]


def rows():
    cases = steps = opposite = 0
    for h, (p,t,j), v, delta, bit, unit in product(
            range(2,7),[(2,1,1),(2,4,1),(5,2,3),(3,3,2)],
            [1,-1,Q(-1,2),Q(3,2)], [1,-1,Q(1,3)], [0,1],[0,1]):
        D = p+t+j+1
        U = plus({0:1,D:1},{j:unit})
        V = plus({p:1,D-t:v},{p+j:unit+delta})
        W = plus({0:1,j+2:1},{j:bit-h*unit})
        B,T = direct(h,U,V,W)
        E = max(max(x,default=0) for x in B)
        require(B[0].get(j,0)==bit and all(j not in y for y in B[1:]),"early bit")
        for k,R in enumerate(T):
            require((min(R),max(R))==(k*p,E-k*t),"projected supports")
            require((R[k*p],R[E-k*t])==((-1)**k,(-v)**k),"extreme labels")
            require(R.get(k*p+j,0)==(-1)**k*(bit+k*delta),"offset label")
            for i in (k*p,E-k*t,k*p+j):
                require(all(i not in y for y in T[k+1:]),"unread higher component")
            if k:
                require(mul(U,R)==scale(mul(V,T[k-1]),-1),"recurrence")
                steps += 1
                if v == -1 and k%2==0:
                    require(k*p!=E-k*t and R[k*p]==R[E-k*t],"index/value distinction")
                    opposite += 1
        cases += 1
    return dict(synthetic_quotient_cases=cases,recurrences=steps,
                complementary_even_equal_labels_at_different_indices=opposite,
                modulus="a^(h+1) + a - 1; formal test algebra only, no irreducibility used")


def touch():
    good = 0
    for h,p,t in product(range(2,8),range(2,7),range(1,6)):
        if t>=p:
            continue
        m = p+t
        B,T = direct(h,{0:1,m:1},{p:1},{0:1})
        require(max(T[0])==h*m and T[h]=={h*p:(-1)**h},"tight width")
        require(all(m not in x for x in T[1:]) and T[0][m]==h,"tight row")
        require(B[0][m]==h and h not in (0,1),"expected obstruction")
        good += 1
    return dict(tight_cases=good,reason="The synthetic coefficient at p+t is h. The bit bound fails.")


def collisions():
    # Every slope having a loss on this finite k-grid is constructed as an exact fraction.
    h = 12
    slopes = sorted({Q(m,d) for m in range(-8,9) for d in range(1,9)} - {-1,0,1})
    stats = Counter()
    for b,v in product((0,1),slopes):
        ks = range(1,h+1)
        dx = {Q(1-2*b,k) for k in ks} | {(v**k-b)/k for k in ks}
        for delta in sorted(dx):
            bit = [k for k in ks if b+k*delta in (0,1)]
            hit = [k for k in ks if b+k*delta==v**k]
            require(len(bit)<=1 and len(bit)+len(hit)<=2,"three losses")
            require(not set(bit).intersection(hit),"impossible common contact")
            if bit and hit and b==1:
                require(hit==[1],"integer power gap")
            stats[f"bit_{len(bit)}_power_{len(hit)}"] += 1
    samples = []
    for b,v,delta,want in [(0,Q(2),Q(2),[1,2]),(1,Q(-2),Q(-3),[1,3]),
                            (1,Q(-1,2),Q(-3,8),[2,3]),(0,Q(1,2),Q(1,2),[1,2])]:
        lost = [k for k in range(1,h+1) if b+k*delta in (0,1,v**k)]
        require(lost==want,"false stronger one-loss assertion")
        samples.append(dict(bit=b,slope=str(v),delta=str(delta),lost=lost))
    # With v=1 the two end lists coincide at the label level.
    require(sum(Q(-1)**k!=1 for k in range(1,h+1))==6 and
            sum(Q(1)**k!=1 for k in range(1,h+1))==0,"bad slope filter")
    return dict(height=h,slopes=len(slopes),cases=sum(stats.values()),
                histogram=dict(stats),two_loss_examples=samples)


def measure():
    return dict(script_sha256={"controls.py":digest((ROOT/"scripts/controls.py").read_bytes())},
                projections=rows(),touch=touch(),intersections=collisions())


if __name__ == "__main__":
    data = measure()
    save(ROOT/"evidence/controls.json",data)
    print(data)
