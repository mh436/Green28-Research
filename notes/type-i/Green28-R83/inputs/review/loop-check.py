"""Independent controls on zero displacement. Finite checks do not decide existence."""
import json
from collections import Counter
from itertools import product
from pathlib import Path

def run():
    N=Counter()
    for r,d in product(range(1,10),repeat=2):
        if d==r: continue
        b=2*r
        S=b+2*d
        for x in (2*S,2*S+1,5*S+7):
            u=2*S+x
            s0=u+S
            for step in range(1,S):
                s=u+step
                units=[0,S,u,s,s0]
                if step>1:units.append(u+1)
                # Arbitrary binary inputs, to verify the signed identity even with intervening terms.
                z={k for k in range(s0+1) if ((13*k+step*r+S)%37)<11}
                G=[sum(k-l in z for l in (0,S,2*S)) for k in range(s0+1)]
                L=[]
                for k in range(s0+1):
                    L.append(G[k]-sum(L[k-l] for l in units if k>=l>0))
                for n in (s0,s0-b):
                    assert L[n]+L[n-S]==G[n]-sum(n-j in z for j in units if j>S)
                    N['signed_positions']+=1
                if step<=2*d:
                    i=2*d-step
                    assert 0<=i<2*d and i-x<0 and i+b==s0-s
                    assert s+i==s0-b and s+i+2*S+b==u+3*S
                    N['possible_pair_indices']+=1
                    if not i:N['at_zero']+=1
                else:
                    assert s>s0-b
                    N['too_late']+=1
    models=[]
    for g,hit in product(range(4),range(2)):
        if -1>=g-hit: models.append((g,hit))
    assert models==[(0,1)]
    c=dict(r=4,d=9,S=26,u=104,v=125,stop=130)
    assert c['stop']==c['u']+c['S'] and c['v']-c['u']>2*c['d']
    return dict(counts=N,predecessor=models,excluded_prefix=c)
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    out=json.dumps(run(),sort_keys=True,indent=2)
    Path(__file__).with_name('loop-check.json').write_bytes((out+'\n').encode())
    print(out)
