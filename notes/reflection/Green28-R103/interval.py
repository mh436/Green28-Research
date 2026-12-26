"""Exact real intervals of 3m/k without a bound on w."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import json,sys
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home))
from check_extra import c,unbounded
from boundary import gram_grid

if not __debug__: raise RuntimeError('Assertions required')

def polynomial(H):
    # Sum of linear scores at (m,3,3), literal coefficients with m in ascending powers.
    return [c.add(*(c.sc(c.mul(x,z),2*3**(i+j))
                    for x,p in zip(H[0][1:],c.projection(),strict=True)
                    for (i,j),z in p.items() if 3-i-j==k)) for k in range(4)]
def check_interval(coef,lo,hi):
    # Substitute m=(P+Q*t)/(R+S*t), multiply by (R+S*t)^3.
    P,R=lo.numerator,lo.denominator
    Q,S=hi.numerator,hi.denominator
    signs=[]
    for n in range(4):
        parts=[]
        for d,b in enumerate(coef):
            for j in range(d+1):
                l=n-j
                if 0<=l<=3-d:
                    parts.append(c.sc(b,comb(d,j)*comb(3-d,l)*P**(d-j)*Q**j*R**(3-d-l)*S**l))
        signs.append(c.sign(c.add(*parts)))
    assert signs==[-1]*4,(lo,hi,signs)
    return signs
def run():
    out=[]
    sources=[json.loads(p.read_text()) for p in sorted((home/'inputs').glob('Q*.json'))]
    prev=F(4)
    for item in sources:
        lo,hi=F(item['lo']),F(item['hi'])
        assert lo==prev and hi>lo
        H=c.read(item['score'])
        c.gramtest(H,c.projection());gram_grid(H)
        f=polynomial(H)
        signs=check_interval(f,lo,hi)
        scale=max(abs(v) for row in H for entry in row for v in entry)//500000+1
        tests={str(i)+str(j):unbounded(H,scale,i,j) for i,j in c.product([0,1],repeat=2)}
        out.append(dict(interval=[str(lo),str(hi)],power=f,signs=signs,penalty=5000000*scale,rows=tests))
        prev=hi
    assert prev==7
    print(json.dumps(out,indent=2))
if __name__=='__main__':run()
