"""R55. Integer index audit and local UL/Y tests, no external dependencies."""
from itertools import product
from collections import Counter
import json

def check():
    n=Counter()
    for r,d,x in product(range(1,35),range(2,70),range(1,35)):
        if d<=r or 2*x>=d: continue
        b=2*r;e=b+d;S=e+d;lam=d-r;u=S+x
        for eta in (min(b+2*x,3*b),e-2*x-1):
            if eta<b+1 or eta>=e-2*x or eta<x: continue
            p=2*u+d+eta
            assert 2*S<p<3*S
            n["index_samples"]+=1
            for a in (0,lam):
                j=a+2*x;J=S+b+j
                assert j<2*d and J<2*S and S+J<p
                assert J-x-u==b+a<e
                assert J-x<2*u and J-x>=S
                assert S+J-u==J-x and 2*S+j-u==S+a+x
                assert 2*S+j==2*u+a
                if a==lam:
                    assert p-(S+J)==eta-r
                    for i in (0,x,2*x): assert p+b+lam+i==p+r+d+i<2*p
                    if j>=d:n["lambda_past_d"]+=1
                    if j==d:n["lambda_at_d"]+=1
                for y in sorted(set((0,a//2,a))):
                    v=2*u+y
                    assert v-2*S==2*x+y and 2*S+j-v==a-y
            if 2*lam>=d:n["head2_ge_d"]+=1
    local=[]
    for high_next,corr,v in product((0,1),repeat=3):
        # Marked second term is high. Next high and next low partition RZ.
        rhs=high_next+(1-high_next)
        L=rhs-1
        Y=1-2*corr
        # corr is 0 in the theorem. The displayed Y is just a lower model.
        if not corr:
            assert Y>0 and L==0
            if v==0: assert L-1<0
            local.append(dict(next_high=high_next,has_extra_unit=v,margin=L-(1-v)))
    assert n["lambda_past_d"] and n["lambda_at_d"] and n["head2_ge_d"]
    return dict(arithmetic=dict(n),local=local)
if __name__=="__main__":
    print(json.dumps(check(),sort_keys=True,indent=2))
