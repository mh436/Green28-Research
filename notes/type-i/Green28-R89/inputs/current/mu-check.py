"""Classify the six marks at each of six indices around the first negative L.
The only input to this finite calculation is the list of local rules in mu.md.
"""
from itertools import product
from collections import defaultdict, Counter
from pathlib import Path
import json
def blocks():
    for z in range(64):
        a,b,c,d,e,f=[(z>>i)&1 for i in range(6)]
        t=(a+b+c,b+d+e,c+e+f)
        if max(t)<=1:
            yield z,t,sum(t),a+c+f
all_blocks=list(blocks())
T={z:t for z,t,_,_ in all_blocks}
F={z:y for z,_,y,_ in all_blocks}
G={z:y for z,_,_,y in all_blocks}
idx=defaultdict(list)
for z in T:idx[F[z]].append(z)
def table():
    # N=mu, A=N-g, B=N-v, C=N-2g, D=N-g-v, x=N-3g.
    # All negative rows other than these have already dropped out.
    stage=Counter()
    accepted=[]
    for x,c,d in product(T,repeat=3):
        if G[x]>1 or G[d]>1 or G[c]<G[x]:continue
        if (x&c) or (c&d):continue
        fa=2*F[c]+2*F[d]-3*F[x]
        fb=2*F[d]
        fn=F[c]+2*F[d]-2*F[x]
        for a,b,n in product(idx[fa],idx[fb],idx[fn]):
            if (n&(a|b)) or (a&(b|c|d)) or (b&d):continue
            la=G[a]-G[c]-G[d]+G[x]
            lb=G[b]-G[d]
            if min(la,lb)<0 or G[n]-la-lb!=-1:continue
            stage['after_Y_L_and_disjointness']+=1
            if any(T[n][i]-T[a][i]-T[b][i]+T[c][i]+2*T[d][i]-T[x][i] for i in range(3)):continue
            stage['after_first_coordinate']+=1
            if F[x]==1 and G[x]==0:continue
            stage['after_early_W']+=1
            if x==32 and c==4:continue
            accepted.append([n,a,b,c,d,x])
    assert accepted==[[0,32,0,4,0,1]]
    assert stage==dict(after_Y_L_and_disjointness=57,after_first_coordinate=4,after_early_W=2)
    return dict(blocks=len(T),stages=stage,order=['mu','mu-g','mu-v','mu-2g','mu-g-v','mu-3g'],
                bit_shifts=['0','e','S','2e','S+e','2S'],possible=accepted)
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    q=json.dumps(table(),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((q+'\n').encode())
    print(q)
