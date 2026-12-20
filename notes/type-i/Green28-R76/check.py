"""Short exact coefficient checks. This is not an enumeration of actual decompositions."""
from collections import Counter
from itertools import product
import json

def coefficients(r,d):
    b=2*r
    e,S=b+d,b+2*d
    P,Q=(0,e,S),(0,d,S)
    R=(0,S,2*S)
    a=Counter()
    for i,k in product(P,R):
        a[i+k]+=1
        a[i+k+b]-=1
    a.update(sum(v) for v in product(P,repeat=3))
    a.subtract(3*r+sum(v) for v in product(Q,repeat=3))
    l,m=2*e,e+S
    loc=sorted({q-i for q in (l,m) for i,n in a.items() if n and 0<=i<=q})
    loc=sorted(set(loc)|{0,b,l,2*d,r+3*d,r-d,d-r,S+d})
    loc=[j for j in loc if j>0]
    ban={r,d,e,S,r+d,S-r,S+r}
    def go(rest,z):
        if not rest:
            if (b in z)==(l in z):return
            if b not in z and S+d in z:return
            f=lambda j:sum(a[j-i] for i in z)
            assert f(l)==3+3*(b in z)-(r-d in z),(r,d,z,f(l))
            if b in z:
                assert f(l)==6
                yield 'low'
            else:
                assert f(m)==7-(2*d in z)-(r+3*d in z)-3*(d-r in z)
                if d-r in z:
                    assert (f(l),f(m))==(3,4)
                    yield 'high_comp'
                else:
                    assert f(m) in (6,7)
                    yield 'high_bare'
            return
        i=rest[0]
        yield from go(rest[1:],z)
        if all(i-j not in ban for j in z):yield from go(rest[1:],z|{i})
    yield from go(loc,{0})

def simultaneous(budget):
    # z at p-e,p-S. Three distinct ordinary units needed
    # for the slots p+b,p-d,p-2d. Permit the p+M pairing freely.
    models=[]
    for m,s,front,X,Y,Z in product(range(2),repeat=6):
        if m+s>1 or X+Y+Z>budget:continue
        if 1+front+Y<4-m or 1+X+Z<3-s:continue
        models.append((m,s,front,X,Y,Z))
    return models

def cutoff(g,r,d):
    b,e,S=2*r,2*r+d,2*r+2*d
    assert g>=2*S
    # Relative locations around j=p+b-t. If j<g no T, else j-g<e,
    # the h topping-up the row is a direct unit reading from j-g.
    m=0
    for j in range(-S,g+e):
        assert j+S<2*g
        if j<g:continue
        assert 0<=j-g<e and j+S-g<g
        m+=1
    assert m==e
    # At equality j-g=e, with the sole low mark at zero, T_e=1
    # but G_{e+S}=0. This is only a local failed implication.
    assert e+S not in (0,S,2*S)
    return m

if __name__=='__main__':
    values=Counter()
    sizes=[]
    for r,d in product(range(1,11),repeat=2):
        if r==d:continue
        values.update(coefficients(r,d))
        for g in range(4*(r+d),4*(r+d)+30):
            sizes.append(cutoff(g,r,d))
    assert not simultaneous(2)
    assert simultaneous(3)==[(1,0,1,1,1,1)]
    print(json.dumps(dict(projected_supports=values,parameter_pairs=90,
      interval_controls=len(sizes),j_positions=sum(sizes),
      two_positions=simultaneous(2),allow_third=simultaneous(3),
      boundary={'j-g':'e','T_e':1,'G_(e+S)':0,'low_Z':[0]}),
      sort_keys=True,indent=2))
