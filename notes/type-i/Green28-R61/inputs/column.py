"""Finite projection for the first negative L when U contains u and 2u.
No Python modules outside the standard library are needed.
This is an exact row relaxation, not a test for existence of dice.
"""
import json
from collections import deque
from itertools import product

def letters(extra):
    masks=[]
    for y in product((0,1),repeat=(8 if extra else 6)):
        a,b,c,d,e,f,l,r=(y+(0,0))[:8]
        p=(a+b+c,b+d+e,c+e+f)
        if max(p)>1 or b+l>1 or d+l>1 or e+r>1 or d+r>1:continue
        masks.append((sum(v<<j for j,v in enumerate(y)),p,a+c+f,l+d+r))
    return sorted(masks)
Z3=(0,0,0)
origin=(0,0,Z3,Z3,0,0,0,0,0,0)
def run(extra=True,bound=10):
    alphabet=letters(extra)
    states={origin:()}
    counts=[]
    seen={origin}
    best=()
    for n in range(bound+1):
        nxt={}
        fails=0
        for parent,path in states.items():
            m1,m2,h1,h2,y1,y2,l1,l2,v1,v2=parent
            for m,f,G,Gb in alphabet:
                if m&(m1|m2):continue
                h=tuple(f[i]-h1[i]-h2[i] for i in range(3))
                if any(abs(h[i])+abs(h1[i])+abs(h2[i])>2-f[i] for i in range(3)):continue
                l=G-l1-l2
                y=sum(h)-y1-y2
                prior=Gb-v1-v2 if extra else 0
                if extra and (prior<0 or abs(l-prior)>1):continue
                if l<prior and (h!=Z3 or y or y1 or y2):continue
                if l<0:
                    if not best:best=path+(m,)
                    fails+=1
                    continue
                state=(m,m1,h,h1,y,y1,l,l1,prior,v1)
                if state not in seen:
                    seen.add(state)
                    nxt[state]=path+(m,)
        counts.append(len(nxt))
        if fails or not nxt:break
        states=nxt
    return dict(alphabet=len(alphabet),new_states_by_index=counts,
                earliest_relaxed_failure=len(best)-1,relaxed_word=best)
if __name__=='__main__':
    a=run(False)
    b=run(True)
    assert a['earliest_relaxed_failure']==7 and b['earliest_relaxed_failure']==8
    print(json.dumps(dict(one=a,two=b),indent=2))
