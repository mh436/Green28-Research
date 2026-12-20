"""Finite terminal states for the signed shift, plus direct coefficient controls."""
import json
from pathlib import Path
from itertools import product
from collections import Counter

def enumerate_words():
    out={}
    for n in range(1,9):
        kset=set()
        zeros=[]
        for word in product((0,1),repeat=n):
            if word[-1] or any(i*j for i,j in zip(word,word[1:])):continue
            # Direct signed sums and derivatives of the geometric series.
            J=[sum((-1)**i*word[j-i] for i in range(j+1)) for j in range(n)]
            if J[-1]!=1 or max(map(abs,J))>1:continue
            k=sum((-1)**i*(i+1)*word[n-i-1] for i in range(n))
            assert k==sum((-1)**i*J[n-i-1] for i in range(n))
            kset.add(k)
            if k==0:zeros.append(''.join(map(str,word)))
        assert zeros==([] if n<8 else ['10010100'])
        out[n]={'K':sorted(kset),'zeros':zeros}
    return out

def checks():
    C=Counter()
    for r,d in product(range(1,10),repeat=2):
        S=2*(r+d);b=2*r;H=2*S-b;e=S-d
        for x in (2*S,4*S+3,8*S+7):
            u=2*S+x
            Z=Counter(i for i in range(u) if (3*i+i*i+5*r+d)%19<=4)
            J=Counter();K=Counter();L=Counter();Y=Counter()
            F=Counter(a+c+j for j in Z for a,c in product((0,d,S),repeat=2))
            for i in range(u):
                J[i]=Z[i]-J[i-S]
                K[i]=J[i]-K[i-S]
                L[i]=Z[i]+Z[i-S]+Z[i-2*S]-L[i-S]
                Y[i]=F[i]-2*Y[i-S]-Y[i-2*S]
            for t in range(x):
                s=t+2*S
                assert s<u and L[s]==Z[s]+J[t] and L[s-b]==Z[t+H]+J[t-b]
                assert t-e+S+d==t+2*d and t+S+2*d==t+H
                assert Y[t+2*d]==Z[t+2*d]+2*J[t+d]+K[t]
                assert s-S-b==t+2*d
                C['signed_positions']+=1
                if t>=7*S:C['beyond_bound']+=1
    for n in range(2,121):
        r=3*n;d=2*n;S=10*n;H=S+2*d
        Z=set(range(n))|set(range(H,H+n))
        assert H in Z and H<2*S
        assert 4*d<S and 4*d not in Z and 2*H not in Z
        C['local_family']+=1
    return C
if __name__=='__main__':
    if not __debug__: raise SystemExit("enable assertions")
    out=json.dumps(dict(lengths=enumerate_words(),checks=checks()),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((out+'\n').encode())
    print(out)
