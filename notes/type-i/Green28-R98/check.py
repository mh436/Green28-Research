from itertools import product
from collections import Counter
D={}
for w in product(range(2),repeat=6):
    a,c,s,t,p,o=w
    f=(a+c+s,c+t+p,s+p+o)
    if max(f)>1:continue
    D[''.join(map(str,w))]=(a+s+o,f,w)

def gap(a,b):
    return all(x+y!='11' for x,y in zip(a,b))
P=[]
for k in D:
    g,t,_=D[k]
    if g>1 or (sum(t)==1 and not g):continue
    for j in D:
        gg,tj,_=D[j]
        if gg<g or not gap(j,k):continue
        for c in D:
            gc,tc,_=D[c]
            if gc<gg-g or not gap(j,c) or sum(tc)!=2*sum(tj)-3*sum(t):continue
            for a in D:
                ga,ta,_=D[a]
                if not gap(c,a):continue
                if any(i+m!=n+y for i,m,n,y in zip(ta,tj,tc,t)):continue
                P.append((k,j,c,a,ga-gc+gg-g))
import json
assert len(P)==11
assert all(row[3][2]=='0' and sum(D[row[3]][1])<=1 for row in P)
assert sum(row[0]=='100000' for row in P)==3
basis=[(k,j,c,a,L) for k,j,c,a,L in P if L==-1]
jumps=[(before,before+wa+wn,wn,wa) for before in range(7)
    for wn in [0,1] for wa in [-1,0,1] if before+wa+wn<0]
assert jumps==[(0,-1,0,-1)]
print(json.dumps(dict(exact_jump=jumps,alphabet=len(D),all_words=P,
              negative_A=basis),indent=2))
