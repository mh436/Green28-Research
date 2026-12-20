"""Classify the six marks at each of six indices whenever L and W are both negative.
With v=2g+delta, N=3g+x, D=x-delta. D may be negative.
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
    # N=3g+x, A=N-g, B=N-v, C=N-2g, D=N-g-v, x=N-3g.
    # Later shifts are out of range by N < 2v < 4g.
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
            if min(la,lb)<0 or G[n]-la-lb>=0:continue
            stage['after_Y_L_and_disjointness']+=1
            if any(T[n][i]-T[a][i]-T[b][i]+T[c][i]+2*T[d][i]-T[x][i] for i in range(3)):continue
            stage['after_first_coordinate']+=1
            if F[x]==1 and G[x]==0:continue
            stage['after_early_W']+=1
            accepted.append([n,a,b,c,d,x])

    assert len(accepted)==2 and sorted(accepted)==[[0,1,0,4,0,32],[0,32,0,4,0,1]]
    assert dict(stage)==dict(after_Y_L_and_disjointness=88,after_first_coordinate=4,after_early_W=2)
    return dict(blocks=len(T),stages=stage,order=['N','N-g','N-v','N-2g','N-g-v','N-3g'],
                bit_shifts=['0','e','S','2e','S+e','2S'],possible=accepted)
def step():
    answers=[]
    for x,c,a in product(T,repeat=3):
        if G[x]>1 or G[c]<G[x] or not F[c] or F[c]!=2*F[x]:continue
        if G[x]==0 or c&x or c&a:continue
        if any(T[c][i]-T[x][i]!=T[a][i] for i in range(3)):continue
        assert G[c]==G[x] and G[a]==1
        answers.append([x,c,a])
    assert sorted(answers)==[[1,4,32],[32,4,1]]
    return answers
def advance():
    # Extracted implications in the last step. u=j+S-g marked and Z_j=1.
    from itertools import permutations
    p=[row for row in permutations(range(3)) if row[0]==0]
    good=[(u,j) for u,j in product(p, repeat=2) if u[1]==1 and not (u[2]==2 and j[2]==1)]
    assert good==[((0,1,2),(0,1,2))]
    # Independent check W bound without the restriction W in {-1,0,1}.
    triples=[]
    for prev,now,ng,nv in product(range(-1,3),range(-1,3),range(3),range(3)):
        gn=now+ng+nv
        if gn<0 or gn>2 or (ng==0 and min(prev,now)<0):continue
        assert gn>=nv and gn>=now-prev
        triples.append((prev,now,ng,nv))
    assert 0-(-1)>0+0+0
    return dict(j_and_u=good,sign_checks=len(triples))
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    q=json.dumps(dict(starts=table(),step=step(),end=advance()),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((q+'\n').encode())
    print(q)
