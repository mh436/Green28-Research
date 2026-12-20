"""Integer checks for R84. No sampling of hypothetical full decompositions."""
from itertools import product
import json

def triple_ok(j):
    w = j[-5::2]
    return w.count(-1) <= 1 and not (-1 in w and all(w))

def append(state, bit):
    marks, history, owed = state
    if owed and bit == 0:
        return
    if bit and any(marks[:-1]):
        return
    value = bit-history[-3]
    if abs(value)>1:
        return
    h = history[1:]+(value,)
    if not triple_ok(h):
        return
    return marks[1:]+(bit,),h,bit and not marks[-1]

def walk():
    root=((0,)*4,(0,)*11,False)
    states=[root]
    seen={root}
    terminals=set()
    edges=0
    paths={root:''}
    witnesses={}
    for state in states:
        m,j,owed=state
        if j[-4]==-1:
            assert -1 in (j[-3],j[-5])
        for bit in (0,1):
            nxt=append(state,bit)
            if nxt is None:
                continue
            edges+=1
            if nxt not in seen:
                states.append(nxt)
                paths[nxt]=paths[state]+str(bit)
                seen.add(nxt)
        if any(m) or owed:
            continue
        end=state
        for bit in [1,0,0,0,0]:
            end=append((end[0],end[1],False),bit)
            if end is None:break
        if end is None:continue
        j=end[1]
        if j[-5]==1:assert j[-4]==j[-6]==0
        s=''.join("0+-"[a] for a in j)
        terminals.add(s)
        witnesses.setdefault(s,paths[state]+'10000')
    assert len(terminals)==3
    return dict(states=len(states),edges=edges,terminal_words=witnesses)

def older():
    found=[]
    for x,points in [(13,[0,1,9,14,15]),(16,[0,1,10,16,17])]:
        vals={}
        for i in range(x+3):vals[i]=int(i in points)-vals.get(i-3,0)
        assert [vals[x+a] for a in range(3)]==[1,1,1]
        k,=[p for p in points if not any(p+n in points for n in (-1,1))]
        assert vals[k]==0 and vals[k-9]==1 and {0,1}<=set(points) and k-9 in (0,1)
        found.append(dict(x=x,Z=points,k=k,n=k-9))
    return found

def fill():
    # Weight in basis 1,h. Exclude any 1 or a by 1+2h>1 and a+2h>1.
    # 4h>1 and 2h<a follow from 2/3<a<3/4.
    assert 2**3 + 2*3**2 < 3**3 and 3**3+3*4**2 > 4**3
    trials=good=0
    for mz,ml,rz,rl in product(range(2),repeat=4):
        if mz+ml>1 or rz+rl>1:continue
        ends={i for i,n in enumerate([mz,ml]) if not n}
        starts={i for i,n in enumerate([rz,rl]) if not n}
        assert ends and starts
        for t,s in product(ends,starts):
            trials+=1
            if s==t:good+=1
    assert good>0
    assert all((0,h)!=(1,0) for h in (2,3))
    # With either cleared column incorrectly freed, 1-2h is legal in [0,1].
    assert (1,-2+2)==(1,0)
    return dict(directional_pairs=trials,same_provider=good,free_column=[1,-2])

def indices():
    tested=0
    for r,d in product(range(1,32),repeat=2):
        S=2*(r+d)
        if S%3 or r==d:continue
        z=S//3
        for x in [2*S,2*S+1,11*S+z,10**20*S+1]:
            u=2*S+x
            v,w=u+2*z,u+4*z
            n=v+x
            D=4*u+2*S+r
            assert n==u+x+2*z and n+d<2*u
            for t in (u,v):
                m=n-t
                assert m+S in (u-S,v-S)
                assert D+m-(D-t)==n and D+m-S-(D-t)==n-S
                assert m<u and m+d<u
            assert w-v>d and d-z<z
            tested+=1
    return tested

print(json.dumps(dict(local_paths=walk(),old_relaxations=older(),reflection=fill(),
                      index_samples=indices()),indent=2,sort_keys=True))
