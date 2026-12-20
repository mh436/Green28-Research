"""Integer controls. Scan a finite graph of signed states and recover short witnesses."""
from collections import Counter, deque
from pathlib import Path
import json

# Bits are in one residue modulo z. + and - on completed isolated positions alternate.
# Last four bits, last three J values, sum for all already certified singletons.
seed=((0,0,0,0),(0,0,0),0)
modes=((0,1,1),(1,1,0))
def advance(state,bit):
    s,j,iso=state
    if bit and any(s[:-1]):return
    ell=bit-j[0]
    if abs(ell)>1:return
    new=(s[1:]+(bit,),j[1:]+(ell,),-iso-int(s[-2:]==(0,1) and not bit))
    r,q,h=new
    # Alternating sum at current position. A last run of length 1 is not yet decided.
    assert q[-1]-q[-2]+q[-3]==h+int(r[-2:]==(0,1))
    if q==(1,1,1) and r[-3:] in modes:
        assert h==1
    return new

def graph():
    pending=deque([seed])
    seen={seed}
    count=Counter()
    while pending:
        state=pending.popleft()
        for bit in (0,1):
            nxt=advance(state,bit)
            if nxt is None:continue
            count['edges']+=1
            if nxt[1]==(1,1,1) and nxt[0][-3:] in modes:
                count['states_entered_'+''.join(map(str,nxt[0][-3:]))]+=1
            if nxt not in seen:
                seen.add(nxt)
                pending.append(nxt)
    assert all(-3<=a<=3 for s,j,a in seen)
    count['states']=len(seen)
    paths={seed:1}
    for i in range(1,32):
        future=Counter()
        for state,ways in paths.items():
            for bit in (0,1):
                nxt=advance(state,bit)
                if nxt is None:continue
                future[nxt]+=ways
                m=nxt[0][-3:]
                if i>=9 and nxt[1]==(1,1,1) and m in modes:
                    count['through_31_'+''.join(map(str,m))]+=ways
                    if i<18 and m==modes[1]:count['forced_minus_ten']+=ways
        paths=future
    return count

def exact(mode):
    # Independent scan only up to the boundary where t < 5z.
    gap=6 if mode==modes[0] else 10
    c=Counter()
    for X in range(6, gap+5):
        top=X+2
        for bits in range(1<<X):
            on={i for i in range(X) if bits>>i&1}|{X+i for i,m in enumerate(mode) if m}
            if any(i+d in on for i in on for d in (2,3,4)):continue
            J=lambda i:sum((-1)**h for h in range(i//3+1) if i-3*h in on)
            if any(abs(J(i))>1 for i in range(top+1)):continue
            if not all(J(i)==1 for i in range(X,top+1)):continue
            t=X-gap
            assert t in on and t-1 not in on and t+1 not in on
            c['isolated_'+str(t)]+=1
    assert c
    return c

def obstacle():
    result=[]
    for X,on in ((13,{0,1,9,14,15}),(16,{0,1,10,16,17})):
        state=seed
        vals=[]
        for i in range(X+3):
            state=advance(state,int(i in on))
            assert state is not None
            vals.append(state[1][-1])
        assert vals[-3:]==[1,1,1]
        alone=[i for i in on if i-1 not in on and i+1 not in on]
        assert len(alone)==1 and vals[alone[0]]==0 and (X-alone[0])%2==0
        result.append(dict(x_over_z=X,positions=sorted(on),isolated=alone,J=vals))
    return result
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    summary=json.dumps(dict(graph=graph(),short_011=exact(modes[0]),short_110=exact(modes[1]),controls=obstacle()),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((summary+'\n').encode())
    print(summary)
