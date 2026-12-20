"""Audit of the affine indices as identities and inequalities, with no upper cutoffs.
The starting hypothesis and the earlier blocking/transfer lemmas are mathematical inputs.
"""
from itertools import product
from pathlib import Path
import json
class Form(tuple):
    def __add__(self,o):
        if isinstance(o,int):o=[o,0,0,0,0,0,0]
        return Form(a+b for a,b in zip(self,o,strict=True))
    __radd__=__add__
    def __neg__(self):return Form(-v for v in self)
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return (-self)+o
    def __mul__(self,o):return Form(o*v for v in self)
    __rmul__=__mul__
    def pos(self):return self[0]>0 and min(self[1:])>=0
def indices():
    # Independent nonnegative variables. z ranges between 1 and S-1
    # (for some inequalities we only need z>0 or j=S-z>0).
    R,F,X,P,T,E=[Form(int(i==j) for i in range(7)) for j in range(1,7)]
    r=1+R
    d=1+F
    e=2*r+d
    S=e+d
    x=2*S+X
    u=x+2*S
    q=2*u+e+P
    Q=q+d
    D=2*q-r+S
    z=1+T
    v=u+S-z
    n=u+v-2*S
    assert (2*u-n-d).pos() and (q-n).pos()
    assert n-u==v-2*S and n-v==x
    assert (q-v-S-d).pos() and (u-(v-2*S+d)).pos()
    assert Q+v-S-u==q+d-z
    assert Q+u-S-v==q+d-2*S+z
    assert (S-d).pos() # u-S-v+d<0 follows from v>u, handled directly below
    assert (q-(Q+u-S-(u+1+E))).pos()
    assert (u-2*S-x)==0*X
    for t in [u,v]:
        i=n-t
        assert Q+D+i-D==Q+i and Q+D+i-(D-S)==Q+i+S
        assert Q+D+i-S-D==Q+i-S and Q+D+i-S-(D-S)==Q+i
        assert Q+D+i-(D-t)==Q+n and Q+D+i-S-(D-t)==Q+n-S
        assert (D-t-S).pos() and (u-i).pos()
        assert Q+t-S-q==t-e and Q+t-S-(Q+e)==t-2*S+d
        assert Q+t-(Q+e)==t-e and Q+t+S-(Q+e)==t+d
    # Marked branch with 0<=k<d, 0<=ell<d. Either endpoint may be 0.
    k=F
    z=1+T
    d=z+k
    S=2*r+2*d
    e=S-d
    u=4*S+X
    v=u+S-z
    Q=2*u+S+P
    ell=E
    w=v+d-ell
    N=Q+v+S+d
    assert (d-k).pos() and (e-d).pos() and (v-u).pos()
    assert u+S+k-w==ell and u+S+k-v==d
    assert (N-u,N-v,N-w)==(Q+2*S+k,Q+S+d,Q+S+ell)
    assert (u-2*S-k-d).pos() and (u-S-2*d).pos()
    assert (u+S+1+T-S+d-u).pos()  # corrected w-S+d for w=u+S+y
    return dict(three_slots=True,two_reflections=True,domain_bounds=True,
                test='exact affine forms in independent nonnegative increments')
def weights():
    # Represent 1 and a, not 1 and h. Use no rounding.
    assert 2**3+2*3**2<3**3 and 3**3+3*4**2>4**3  # 2/3 < a < 3/4
    a=1j
    h=1-a
    assert h+a+h==1+h
    assert h+a==1 and h+h!=1 and a+h==1
    # These use exact small integer coordinates. A coefficient of h may not
    # occur more than three times, since h>1/4.
    admissible=[(m,c,t) for m,c,t in product(range(3),[0,1,h,a],[0,1]) if c+a*t==(1+m)*h]
    assert admissible==[(0,h,0)]
    assert 1-2*h not in [0,1,h,a] and 2*h+(1-2*h)==1
    assert not any(2*h+n*h+m*a+j==1 for n,m,j in product(range(3),range(2),range(2)))
    return dict(tight_rows='m=0, c=h, Z=0',full_rows=0,single_unrestricted_slot='1-2h',drop_one_h='a+h=1')
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    s=json.dumps(dict(positions=indices(),weights=weights()),sort_keys=True,indent=2)
    Path(__file__).with_suffix('.json').write_bytes((s+'\n').encode())
    print(s)
