"""Check the orientation table and the projection of a three-cycle. No full dice inferred."""
import json,itertools
from pathlib import Path
def sign_table():
    # Fixed Z_t, only the ten g,v entries in the two radius-2 windows.
    good=[]
    for w in itertools.product(range(2),repeat=10):
        a,b=w[:5],w[5:]
        dirs=[]
        for n in range(3):
            if not all((a[2+n-i]+b[2+n-i]+(n==i))==1 for i in range(3)):break
            if sum(a[n:n+3])!=1 or sum(b[n:n+3])!=1:break
            dirs.append(a[2+n::-1][:3].index(1))
        else:
            sign=dirs[0]
            assert b[sign+2] and sum(b)==2
            good.append([sign,a,b])
    assert len(good)==2
    return sorted(good)
def cycle(r,d,first):
    S=2*(r+d)
    e=S-d
    K,B=1,2
    g=3*S+K+B
    v=2*g-B
    T={0,1,2}
    forbidden={r,d,r+d,S-r,S+r,e,S,g,v,v-g}
    orientation={t:1+(first-1+t)%2 for t in T}
    assert not any(j-i in forbidden for i in T for j in T)
    assert all(v+t+2*S+S+r<4*g-S-d for t in T)
    forced=set(T)
    for t in T:
        y,=[z for z in (t+K,t-B) if z in T]
        assert (orientation[t]!=orientation[y])==(y>t)
        assert t+K+B not in T
        z=orientation[t]
        forced.update([g+t-z*S,g+t+(3-z)*S,v+t-(3-z)*S,v+t+z*S,2*g+K+t])
        if z==2:forced.add(g+t-e)
    bad=sorted([j,i,j-i] for i in forced for j in forced if j-i in forbidden)
    return dict(r=r,d=d,g=g,v=v,start=first,marks=sorted(forced),collisions=bad)
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    cases=[cycle(4,7,first) for first in (1,2)]
    assert [158,140,18] in cases[0]['collisions'] and [159,141,18] in cases[1]['collisions']
    open_example=next([cycle(r,d,f) for f in (1,2)] for r,d in itertools.product(range(4,15),repeat=2)
                      if r!=d and not any(cycle(r,d,f)['collisions'] for f in (1,2)))
    msg=json.dumps(dict(possible_windows=sign_table(),killed_by_gaps=cases,
        only_these_tests_passed=open_example),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((msg+'\n').encode())
    print(json.dumps([[(c['r'],c['d'],c['start'],c['collisions']) for c in x] for x in [cases,open_example]]))
