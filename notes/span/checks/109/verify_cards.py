"""Independent exact replay of the eight cards over Z[a], with one negative control per card."""
from pathlib import Path
from fractions import Fraction as F
import json,sys,copy
if not __debug__:raise ValueError('assertions must be enabled')
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
from open import unpack,allrows,ratio
def check():
    data=json.loads((here.parent/'cards.json').read_bytes())
    cuts=list(map(F,['7/10','1','7/5','8/5','9/5','23/10','13/5','33/10']))
    assert len(data)==8
    n=0
    for i,d in enumerate(data):
        lo,hi=(cuts[i:i+2] if i<7 else (F(35,9),F(4)))
        assert i==d['id'] and lo==F(d['start']) and hi==F(d['end'])
        A=unpack(d['score'])
        assert allrows(A)==d['n']
        ratio(A,lo,hi)
        z=copy.deepcopy(d['score'])
        z[1][0][0]+=1
        try:allrows(unpack(z))
        except AssertionError:n+=1
        else:raise AssertionError('undetected tampering')
        print('card',i,'3m/k from',lo,'to',hi,'counters',d['n'])
    print('all',len(data),'exact certificates verified and',n,'altered scores rejected')
if __name__=='__main__':check()
