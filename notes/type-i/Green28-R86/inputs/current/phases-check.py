"""Finite graph for the one-column sign rule. No coefficients guessed outside the prefix."""
from collections import deque,Counter
from pathlib import Path
import json
start=('0000','000000',False)
def advance(state,bit):
    z,j,pending=state
    if bit and '1' in z[:3]:return None
    val=bit-('-0+'.index(j[-3])-1)
    if not -1<=val<=1:return None
    b='-0+'[val+1]
    triple=b+j[-2]+j[-4]
    if triple.count('-')>=2 or ('-' in triple and '0' not in triple):return None
    return z[1:]+str(bit),j[1:]+b,bit==1 and not pending
def run():
    todo=deque([start])
    paths={start:''}
    new={}
    deg=Counter()
    while todo:
        st=todo.popleft()
        z,j,pending=st
        for b in ([1] if pending else [0,1]):
            nxt=advance(st,b)
            if nxt is None:continue
            deg['transitions']+=1
            # In a paired prefix, two successive pluses or minuses move together.
            if not nxt[-1] and j[-1] in '+-':
                assert j[-2]==j[-1] or nxt[1][-1]==j[-1] or pending
            if nxt not in paths:
                todo.append(nxt)
                paths[nxt]=paths[st]+str(b)
        if pending:continue
        # Add an isolated one, followed by all four required blanks.
        now=st
        word=j
        for b in [1,0,0,0,0]:
            now=advance(now,b)
            if now is None:break
            word+=now[1][-1]
        else:
            deg['isolated_inputs']+=1
            new.setdefault(word,paths[st]+'10000')
    assert set(new)=={'000000+00-0','--0++00-00+','-0++0-00+00'}
    assert deg['isolated_inputs']
    return dict(counts={**deg,'states':len(paths)},examples=new)
if __name__=='__main__':
    if not __debug__:raise SystemExit("enable assertions")
    msg=json.dumps(run(),indent=2,sort_keys=True)
    Path(__file__).with_suffix('.json').write_bytes((msg+'\n').encode())
    print(msg)
