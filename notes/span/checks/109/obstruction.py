"""Exact test of ten-column data. The rows do not encode a pair of dice."""
from pathlib import Path
import sys, json, math
if not __debug__:raise ValueError('Do not disable assertions')
root=Path(__file__).resolve().parent
# Isolate the positive root of a^3+a=1 via rational endpoints. The signs
# used below are determined by integer interval arithmetic.
M=10**24
lo=682327803828019327369483
hi=lo+1
assert 0 < lo**3+lo*M*M < M**3 < hi**3+hi*M*M
def nn(p,q,r):
    return p*M**2+q*M*(lo if q>=0 else hi)+r*(lo**2 if r>=0 else hi**2)>=0
def verify(table):
    m,k,H,rows=[table[t] for t in ('m','k','factor','rows')]
    assert type(H)==type(m)==type(k)==int and H>0 and m>=2 and k>=4
    assert all(len(row)==11 and all(type(v)==int for v in row) for row in rows)
    assert len(set(tuple(r[1:]) for r in rows))==len(rows)>0
    exps=[(i,d-i) for d in range(4) for i in range(d,-1,-1)]
    for size,z,u,v,s,t,r,l,h,o,j in rows:
        assert size>0
        c=z+s+l
        assert c in (0,1) and z+r+j in (0,1)
        # 0 <= y <= (1+a^2)c and 0 <= w <= 3(1+a^2)/2
        assert nn(u+l,-s,l) and nn(c-u-l,s,c-l)
        assert nn(v+h,-t,h) and nn(3-2*v-2*h,2*t,3-2*h)
    ledger={}
    N=sum(row[0] for row in rows)
    for i,(p,q) in enumerate(exps,1):
        assert sum(row[0]*row[i] for row in rows)==H*m**(3-p-q)*k**(p+q)
        for j,(s,t) in enumerate(exps,1):
            pair=(p+t,q+s)
            val=sum(row[0]*row[i]*row[j] for row in rows)
            assert val==ledger.setdefault(pair,val)
    assert len(ledger)==28
    assert max(m*30<7*k, 11*k<10*m and 27*m<35*k)
    return m,k,len(rows),len(str(N)),max(abs(x) for r in rows for x in r[1:])
if __name__=='__main__':
    for m,k in ((2,12),(5,4),(7,6)):
        d=json.loads((root/f'bounded{m}-{k}.json').read_bytes())
        result=verify(d)
        assert result[:2]==(m,k)
        for col in (0,1,10):
            d['rows'][0][col]+=1
            try:verify(d)
            except AssertionError:pass
            else:raise AssertionError('Changed data passed unexpectedly')
            d['rows'][0][col]-=1
        print('m, k, distinct rows, digits of total multiplicity, column height:',*result)
    print('Checked 10 totals, 100 ordered Gram entries and all row tests for each table.')
