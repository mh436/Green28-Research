"""Local proof checks only. All ranges are labelled. No search over dice."""
from itertools import product, permutations
from collections import Counter
import json

def distances(r,d):
    S=2*(r+d)
    return (r,d,r+d,S-d,S-r,S,S+r)

def residues():
    data={}
    for q in range(1,7):
        first=[(r,d) for r,d in product(range(q),repeat=2)
               if all(h%q for h in distances(r,d))]
        more=[(r,d) for r,d in first if 2*d%q]
        data[q]={'seven':first,'eight':more}
        if q<=5: assert not first
    assert len(first)==8 and len(more)==6
    return data

def grid(r,d,g,q):
    b=2*r
    e=b+d
    S=e+d
    v=2*g+q
    x=g-S
    assert 0<q<min(g,2*e) and x>0
    # Compare the reachable starting points, computed in two different orders.
    P={n*x+m*q for n in range(2*S//x+1) for m in range(2*S//q+1)
       if n*x+(m+1)*q < 2*S}
    reached={0}
    for t in range(2*S-q):
        if t in reached:
            for step in [x,q]:
                if t+step+q<2*S: reached.add(t+step)
    assert P==reached
    marked=set()
    for t in P:
        al=t+q
        A=g+t
        V=v+t
        C=g+al
        om=g+V-S
        i=C-3*S
        assert V<4*g and om<4*g and C<3*g and V-S<3*g and t-g<S
        assert (A-S,V-2*S,om-2*S)==(t+x,t+2*x+q,t+3*x+q)
        assert om-2*S==2*g+i and om-2*g==C-S and C-v==t-g
        assert (g+t+q-2*S)+g==V-2*S
        assert (v+t+x-S)-(V-2*S)==g
        if i>=0:
            assert i+S<g and g+i+S==V-2*S and i-3*S+2*q<g
            k=g+i-S
            assert 0<=k<2*g and k+v<4*g and k+g+S==om-2*S
            assert k+v-(v+i-S)==g
        marked.update((t,A-S,t+q,V-2*S,om-2*S))
    assert set(range(0,2*S,q))<=marked
    assert max(marked)+S+r<4*g
    return sorted(marked)

def grid_tests():
    n=0
    for r,d in product(range(1,7),repeat=2):
        S=2*(r+d)
        for g in (S+1,S+2,S+r,2*S-1,2*S,2*S+1,4*S+5):
            for q in range(1,min(g,2*S-2*d)):
                grid(r,d,g,q)
                n+=1
    # Not sufficient for realisability. Mixed differences can reject more.
    a=grid(8,13,53,12)
    assert 11 in a and 24 in a and 24-11==13
    assert all(h%q for q in (11,12) for h in distances(8,13))
    r,d,g,q=1,7,100,6
    b=2*r
    S=b+2*d
    support=grid(r,d,g,q)
    bad=distances(r,d)+(g,g+q,2*g+q)
    assert 2*d not in support and not any(i+h in support for i in support for h in bad)
    assert q+S<g and g+q+d-(g-S+2*q)==S+r and g-S+2*q in support
    # Strict cutoff: G_alpha has a third term at alpha=2*S.
    raw={0}
    G=lambda j: sum(j-i*S in raw for i in range(3))
    assert not G(2*S-1) and G(2*S)==1 and 2*S not in raw and S not in raw
    return dict(arithmetic_tuples=n,mixed=[11,24,13],
        projected_only=dict(parameters=[r,d,g,q],marks=support,
             extra_by_transfer=g+q+d,conflict=[g-S+2*q,g+q+d,S+r]))

def cases():
    # A permutation lists the column in base,g,v order.
    perm=list(permutations(range(3)))
    # k=g+i-S uses the middle, and the last row cannot be first.
    actual=[a for a in perm if a[0]==1 and a[2]!=0]
    assert actual==[(1,0,2)]
    loose=[a for a in perm if a[0]==1 and a[1]!=0]
    assert loose==[(1,2,0)]
    # In the relay base row the middle and in its g row the last are occupied.
    assert [a for a in perm if a[:2]==(1,2)]==[(1,2,0)]
    # Exact weights: pairs of coefficients in 1,a. All rows below have h>0.
    def rows(integer_only):
        extra=[(0,0),(1,0)] if integer_only else [(0,0),(1,0),(0,1)]
        return [(bb,z) for bb,z in product(extra,(0,1))
                if (1+bb[0],-1+bb[1]+z)==(1,0)]
    assert rows(True)==[((0,0),1)]
    assert ((0,1),0) in rows(False)
    # Last negative pair, with the g predecessor, v predecessor, G_m and W_m.
    def tail(active):
        return [(ng,lm,back) for ng,lm,back in product(range(1,3),(-1,0,1),(-1,0,1))
                if ng+lm+1==1 and (not active or lm>=back)]
    assert tail(True)==[(1,-1,-1)] and (1,-1,0) in tail(False)
    return dict(last_permutation=actual,without_g_ban=loose,forced_light=rows(True),
                without_integrality=rows(False),last_pair=tail(True),
                without_activation=tail(False))

def bounds():
    records={}
    for h in (3,4):
        stats=Counter()
        for r,d in product(range(1,17),repeat=2):
            b=2*r
            e=b+d
            S=e+d
            for q in range(1,(b-1)//h+1):
                xm=max(2*d+h*q,(S+d+h*q)//2)+1
                assert xm<=S
                for x in {xm,xm+1,S-1,S,S+1,S+d-1,S+d,S+h*q+d,S+q+d,S+2*q+d,S+3*q+d,3*S}:
                    if x<xm:continue
                    g=x+S
                    v=2*g+q
                    assert h*q<b and x>2*d+h*q and 2*x>S+d+h*q
                    stats['g<2S' if g<2*S else 'g>=2S']+=1
                    # Original zero rows and (13).
                    for m in range(h+1):
                        j=m*q
                        assert j+S<g and j-b<0 and j+2*d<S
                        assert g+j+2*d-S==g+j-b
                        if m<h:
                            assert v+j+S<3*g
                            assert v+j+2*d-g==g+j+q+2*d
                            assert v+j+S+2*d<3*g
                        if m==0 or m==h: continue
                        beta=j+2*S+d-g
                        stats['beta'+('<0' if beta<0 else '=0' if beta==0 else '>0')]+=1
                        assert beta+q<e and beta+2*q<min(2*e,g)
                        assert beta+q+S<g and beta+q+d<S
                        # Second application of the relay and (15).
                        ell=S+j+q+2*d
                        assert ell<g and ell-2*S<0
                        assert g+beta+q+d==ell+S and g+beta+q-S==ell-d
                        assert g+ell+g==v+j+S+2*d
                        assert g+ell+S-2*S==g+j+q+2*d
                        assert ell+S<2*g<v
                    for j in (q,2*q):
                        k=S+j+d
                        N=S+k
                        assert k+q<g and v+k<3*g and N+q<2*g
                        assert N+q+v<4*g and (g+N+q)-v==N-g
                        assert (g+N+q)-e==g+S+j+q+2*d
                        assert v+j-q-2*S+d==2*g+j+d-2*S
                        assert g+k+v<4*g
                    pos=g+q+d+S+v-g
                    assert pos==2*g+2*q+d+S and pos-v==q+d+S
                    assert pos-e==v+q+2*d
                    if h==3:
                        xi=2*S+3*q+d-g
                        m=2*S+2*q+d+v
                        assert m==3*g+xi and xi<e and xi+q<g
                        assert m-g-v==xi-q and m-2*g==g+xi
                        assert g<2*S+d or xi<b
                        if xi>=b:
                            stats['gamma possible']+=1
                            assert 0<=xi-b<d
        records[h]=dict(stats)
    # Boundary 4*q=b: the old zero row contains Z_0.
    r,d,q=6,5,3
    b=2*r;S=b+2*d
    assert 4*q==b and 4*q+2*d==S and 4*q-b==0
    return dict(records=records,strict_boundary=[r,d,q,4*q-b])

def residual():
    # Arithmetic obstructions only, not solutions of the polynomial equations.
    for g in range(40,101):
        r,d,q=2,3,21
        S=2*(r+d)
        assert 2*(S-d)<q<g and 3*q>2*r and 2*g+q<3*g
        assert all(h%q for h in distances(r,d)+(2*d,))
    return dict(family='r=2,d=3,delta=21,g>=40',local_only=True)

assert __debug__
print(json.dumps(dict(residues=residues(),grid=grid_tests(),cases=cases(),
                      transfer=bounds(),residual=residual()),sort_keys=True,indent=2))
