"""R99. Fresh mask expansion and checks of labelled differences at equality."""
from itertools import product
from collections import Counter
import json
def row(W):
    a,m,c,h,s,t=W
    tau=(a+m+c,m+h+s,c+s+t)
    return tau,sum(tau),a+c+t
def apart(x,y):
    return not any(a*b for a,b in zip(x,y))
T=[w for w in product((0,1),repeat=6) if max(row(w)[0])<2]
K=(1,0,0,0,0,0)
out=[]
for j,c,a in product(T,repeat=3):
    if not j[-1]:continue
    if not (apart(K,j) and apart(j,c) and apart(c,a)):continue
    tj,fj,gj=row(j);tc,fc,gc=row(c);ta,fa,ga=row(a)
    if gc<gj-1 or fc!=2*fj-3:continue
    if any(l+r!=z+u for l,r,z,u in zip(ta,tj,tc,row(K)[0])):continue
    out.append([''.join(map(str,W)) for W in [K,j,c,a]])
assert out==[['100000','010001','001100','100000']]
# Exact affine comparison on the generators. q=4e+h, g=4e+2h.
def proof(r,d,h):
    b=2*r;e=b+d;S=e+d;q=4*e+h;g=2*q-4*e;v=2*g+q;z=q-2*e
    J=g+z-S;n=J+v;A=3*g;B=2*g-q;D=g-q;R=v-2*e-3*S
    assert n==4*g+b and B+b==J and A-2*d==v+z-2*S
    assert A-B==v-g and A-D==v and D+S+v==A+S
    assert B+2*e==g+z and B+2*e-S==J and A+S-b==A+2*d
    assert B-S-g==D-S
    assert B-2*d-2*e==B-2*S and B-2*d+v==4*g-2*d
    assert (B+b)-(B-2*d)==S
    assert R-(B-2*d-S)==g and 4*g-2*d-S-R==v-g
    return [q,g-q,g-S-D,2*g-(B+2*e),g-S,4*g-A-S,4*g-B+2*d-v]
forms=[proof(int(i==0),int(i==1),int(i==2)) for i in range(3)]
assert all(min(c)>=0 and max(c)>0 for c in zip(*forms))
print(json.dumps(dict(remaining=out,positive_coefficients=forms,
                 endpoint="J+v=4g+b -> first loss at 4g"),indent=2))
