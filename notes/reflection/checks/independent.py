"""Independent checks of all nine matrices using exact cubic arithmetic."""
import json, sys, os
from pathlib import Path
from fractions import Fraction
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from test import *
from open import allrows, ratio

if not __debug__:
    raise SystemExit("Run without -O")
p=Path(__file__).resolve().parent.parent
def load(name):
    return json.loads((p/name).read_bytes())

sub=[load("Green28-R103/inputs/Q%d.0_%d.0.json"%(j,j+1)) for j in (4,5,6)]
ex=load('Green28-R103/extra.json')
prior=load('Green28-R102/score.json')
ds=[dict(lo=t['m'],hi=t['m'],score=t['score']) for t in ex if t['m'] in (2,3)]+prior
assert [(q['lo'],q['hi']) for q in ds]==[(2,2),(3,3),(4,5),(6,8),(9,0)]
assert ds==load('Green28-R103/inputs/certificates.json')
for d in ds:verify(d)
# k=1,2,3, m>=2. For small 3m/k<7 use direct evaluation.
print('Also checked for k <= 3:')
for k in range(1,4):
    for m in range(2,7):
        if 3*m>=7*k:continue
        key=next(i for i,d in enumerate(ds) if sign(total(scale(c,(3*m)**(3-j)*k**j) for j,c in enumerate(target_coeffs(unpack(d['score'])[0][1:])))) < 0)
        print((m,k),'certificate',key+1)
more=sorted(sub,key=lambda x:Fraction(x['lo']))+[{'lo':7,'hi':0,'score':next(u['score'] for u in ex if u['m']==7)}]
assert [(Fraction(d['lo']),Fraction(d['hi'])) for d in more]==[(4,5),(5,6),(6,7),(7,0)]
for d in more:
    T=unpack(d['score'])
    counters=allrows(T)
    ratio(T,Fraction(d['lo']),Fraction(d['hi']))
    print('Unbounded w',d['lo'],d['hi'] or 'infinity','passed',counters)
print('All nine scores independently verified.')
