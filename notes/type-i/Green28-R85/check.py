"""Exact coefficient and index controls. No sampling is used in the theorem."""
from itertools import product
import json

# Elements of Z + Zh, h=1-a. Equality is coordinatewise by the rational
# root test on X^3+X-1. Everything ordered below separates on 31/100<h<32/100.
O=(0,0)
I=(1,0)
A=(1,-1)
H=(0,1)
V=(O,I,A,H)
def add(*xs):return tuple(sum(v[i] for v in xs) for i in (0,1))
def gt(x,y=O):
    return all(100*(x[0]-y[0])+h*(x[1]-y[1])>0 for h in (31,32))

def rows():
    assert 68**3+68*100**2<100**3<69**3+69*100**2
    heavy=(H,H,A)
    assert add(*heavy)==add(I,H) and gt(add(*heavy),I)
    for i in range(3):
        assert not gt(add(*(heavy[:i]+heavy[i+1:])),I)
    # Allow even two extra h before applying same-sum uniqueness.
    fits=[]
    for m,c,f in product(range(3),V,(O,A)):
        if add(c,f)==(0,1+m):fits.append((m,c,f))
    assert fits==[(0,H,O)]
    assert gt(A,add(H,H)) and gt(I,add(H,H,H)) and gt(add(*([H]*4)),I)
    # All possible nonnegative combinations small enough after two h.
    feasible=[]
    for a,h,u in product(range(2),range(5),range(2)):
        mass=add(*([H]*(2+h)+[A]*a+[I]*u))
        if not gt(mass,I):feasible.append((a,h,u))
        assert mass!=I
    assert feasible==[(0,0,0),(0,1,0)]
    assert gt((1,-2)) and (1,-2) not in V
    # The optional longer branch. With three h, an a is necessary.
    assert gt(I,add(H,H,H)) and gt(add(A,H,H),I)
    return {'short':add(*heavy),'two_row_fits':fits,'below_one':feasible,
            'unconstrained_column':(1,-2),'negative_c_minus_d':H}

def slots():
    marked=zero_k=zero_l=unmarked=oldwrong=0
    for r,d in product(range(1,18),range(1,19)):
        e=2*r+d
        S=e+d
        for x in (2*S,2*S+1,10**14+S):
            u=x+2*S
            q=2*u+e
            Q=q+d
            for z in range(1,S):
                v=u+S-z
                n=u+v-2*S
                assert n+d<2*u<=q and v+d+S<q
                assert v-2*S+d<u and n-u==x+v-u and n-v==x
                assert Q+v-S-u==q+d-z
                assert v-S-u==-z
                for s in (u,v):
                    assert Q+s-e-(s-S)==q+2*d
                    assert Q+s-S-q==s-e
                    assert Q+s-S-(Q+e)==s-2*S+d
                    assert n-s+S==u+v-s-S
                unmarked+=1
                if z>d:continue
                k=d-z
                for delta in range(1,d+1):
                    w=v+delta
                    l=u+S+k-w
                    assert 0<=k<d<e and 0<=l<d and l==d-delta
                    N=Q+v+S+d
                    assert (N-Q-u,N-Q-v,N-Q-w)==(2*S+k,S+d,S+l)
                    assert 2*S+k+d<u and S+l+d<u
                    marked+=1
                    zero_k+=k==0
                    zero_l+=l==0
                    if delta>z:
                        y=delta-z
                        assert w-S==u+y and w-S+d>u and w-S!=x+S+y
                        assert S+w-u==2*S+y and w-u<S+e
                        assert v-w==-delta and S+v-w==S-delta
                        # The alternative proof, both endpoints included.
                        for t in (0,d):
                            T=v+S+t
                            assert v-T+S==-t and T+d-t==v+S+d
                            assert v+d-u==S+k and v+d-w==l
                        oldwrong+=1
    return dict(no_mark_tests=unmarked,marked_tests=marked,
                k_zero=zero_k,l_zero=zero_l,wrong_subscripts_detected=oldwrong)
if __name__=='__main__':
    if not __debug__:raise SystemExit("enable assertions")
    print(json.dumps(dict(row_controls=rows(),index_controls=slots()),indent=2,sort_keys=True))
