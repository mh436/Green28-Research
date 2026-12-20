"""Independent arithmetic and graph controls for R73, no real roots approximated."""
import json

from itertools import combinations, product


def compare(na,nh):
    # na*a <= nh*(1-a) via the monotone defining equation.
    if na<=0:return True
    assert nh>=0
    d=na+nh
    return nh**3+nh*d**2>=d**3

def counts():
    # Exhaust the necessary integer inequalities, no parametrization of dice.
    cap={}
    for k in range(4,61):
        ok=set()
        for A in range(k//2+1):
            n=k-A
            for paths in range(max(2,2*A),min(2*n,6)+1):
                if paths==2 and A<k-1:continue
                if not compare(n-3,2*n-paths):continue
                ok.add((A,paths))
        cap[k]=sorted(ok)
    assert cap[6] and cap[7] and all(not cap[i] for i in range(25,61))
    assert all(max(a for a,r in cap[k])<=2 for k in range(7,25))
    assert all(r<=3 for k in range(17,25) for a,r in cap[k] if a==0)
    assert all(not compare(k-3,2*k-3) for k in range(24,61))
    # In widths under 4S count common long edges, allowing weak inequalities on slot counts.
    possible=set()
    for A,pe,ps in product(range(6),range(2,12),range(3,12)):
        if (A,pe+ps) not in cap[11] or min(pe,ps)<A: continue
        if 5*A+8*(pe-A)<11 or 3*A+4*(ps-A)<11:continue
        possible.add((A,pe,ps))
    assert not possible
    just_short=[]
    for A in range(4):
        n=7-2*A
        H=2*n-(n+3)//4-(n+1)//2
        assert not compare(4-A,H)
        just_short.append(H)
    return dict(seven_maxima=just_short,coarse_overcounts={k:cap[k] for k in (7,10,11,17,23,24,25)},
                eleven_paths=sorted(possible))

def local_coeffs():
    # one root, one possible nonintegral predecessor. Integers other than zero conflict with a positive root.
    words=[]
    for before,light in product(('zero','h'),(0,1)):
        # record B as a pair of coordinates for 1 and a.
        v=(1-(before=='h'),int(before=='h')-light)
        if v in [(1,0),(0,0)]:continue
        assert v in [(1,-1),(0,1)]
        words.append((before,light,v))
    assert len(words)==2
    # At T a second predecessor h can make 2a-1 >0. Purely a one-row relaxation.
    assert 2*68232>100000 and 68233<100000
    return words

def endpoint():
    # Abstract graph at 23: all neighbors e, all distance-two S. Same differences read same color.
    def model(n):
        E={(i,i+1)for i in range(n-1)}
        S={(i,i+2)for i in range(n-2)}
        assert not(E&S)
        return all(compare(j-i+1-3,sum(i<=p<q<=j for p,q in E|S))
                   for i,j in combinations(range(n),2))
    assert model(23) and not model(24)
    # For a color with two paths, every vertex is assigned a bit.
    # If the other color visits all vertices, repeating an adjacent bit is forbidden.
    alt={}
    for n in range(3,15):
        okay=[w for w in product((0,1),repeat=n) if w[0]==0 and all(a!=b for a,b in zip(w,w[1:]))]
        assert len(okay)==1 and all(k%2==b for k,b in enumerate(okay[0]))
        alt[n]=len(okay)
    return dict(relaxed_23=model(23),relaxed_24=model(24),two_paths=alt)

print(json.dumps(dict(capacity=counts(),coefficient_cases=local_coeffs(),
                      controls=endpoint()),indent=2,sort_keys=True))
