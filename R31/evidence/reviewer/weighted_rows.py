"""A second, independent checker for convolution table certificates.
Every difference is multiplied by a positive monomial, then summed.
Monomials are tuples of fractional variable indices, one index per factor.
"""
from collections import Counter
import json,sys
from pathlib import Path
here=Path(__file__).resolve().parent
assert __debug__

def poly(t,combo):
    X,Y,a,b=[t[key] for key in ('X','Y','unitsX','unitsY')]
    sums=sorted({x+y for x in X for y in Y})
    assert sums==t['sums'] and set(a)==set(b)=={0,1}
    v=set(i for i,u in enumerate(a) if not u)|set(len(a)+j for j,u in enumerate(b) if not u)
    D=Counter()
    for mon,i,j in combo:
        assert set(mon)<=v and 0<=i<len(sums) and 0<=j<len(sums) and i!=j
        for u,x in enumerate(X):
            for w,y in enumerate(Y):
                z=x+y
                if z in [sums[i],sums[j]]:
                    term=tuple(sorted(list(mon)+([] if a[u] else [u])+([] if b[w] else [len(a)+w])))
                    D[term]+=1 if z==sums[i] else -1
    return D
def divides(u,v):
    return not (Counter(u)-Counter(v))
def prove(t,combo):
    D=poly(t,combo)
    L=sorted(D.elements())
    R=sorted((-D).elements())
    if not L or len(L)<len(R):return
    def rec(j,rem,inds):
        if j==len(R):return inds
        for i in rem:
            if divides(L[i],R[j]):
                ans=rec(j+1,rem-{i},inds+[i])
                if ans is not None:return ans
    m=rec(0,set(range(len(L))),[])
    if m is not None:
        return dict(rows=combo,m=m)
def check(t,w):
    D=poly(t,w['rows'])
    L=sorted(D.elements())
    R=sorted((-D).elements())
    m=w['m']
    assert len(set(m))==len(m)==len(R)
    assert all(0<=i<len(L) and divides(L[i],r) for i,r in zip(m,R))
    assert len(L)>len(R) or any(L[i]!=r for i,r in zip(m,R))

def special20(t):
    # E13-E11 + B8(E21-E14), and the reflected instance.
    a=t['X']==[0,3,5,7]
    y=8 if a else 18-8
    assert t['Y'][-1]==18 and t['X'][-1]==7
    f=lambda z:t['sums'].index(z if a else 25-z)
    return prove(t,[([],f(13),f(11)),([len(t['X'])+t['Y'].index(y)],f(21),f(14))])
def special21(t):
    from derive_rows import search
    X=t['X']
    if X==[0,3,5,7] and len(t['Y'])==12:
        return prove(t,[([2],13,0),([2,9],2,11),([2,11],9,2),([],2,9),([9],1,7),([9],14,19)])
    if X>[X[-1]-x for x in X[::-1]]:return search(t,1)
    r=len(X)
    b=t['Y']
    u=dict(X=[X[-1]-x for x in X[::-1]],Y=[b[-1]-y for y in b[::-1]],
           unitsX=t['unitsX'][::-1],unitsY=t['unitsY'][::-1],sums=[t['sums'][-1]-z for z in t['sums'][::-1]])
    if X==u['X']:return search(t,1)
    w=special21(u)
    if w:
        flip=lambda i:r-1-i if i<r else 2*r+len(b)-1-i
        return prove(t,[([flip(v) for v in mon],20-i,20-j) for mon,i,j in w['rows']])
def selftest(t,w):
    check(t,w)
    broken={'m':w['m']+[9999],'rows':w['rows']}
    try:check(t,broken)
    except AssertionError:return
    raise AssertionError('negative control accepted')
def main(s):
    data=json.loads((here/f'full{s}.json').read_bytes())
    certs=json.loads((here/f'rows{s}.json').read_bytes())
    tables=[t for c in data['coverage'] for t in c['tables']]
    out=[]
    assert len(tables)==len(certs)==data['counts']['geometric']
    for t,cert in zip(tables,certs):
        assert t['X']==cert['X'] and t['Y']==cert['Y'] and t['unitsX']==cert['a'] and t['unitsY']==cert['b']
        w=None
        if cert['certificate']:
            L,R,m=cert['certificate']
            w=prove(t,[([],i,j) for i,j in zip(L,R)])
            assert w
        elif s==20:w=special20(t)
        elif s==21:w=special21(t)
        if s<=21:assert w,(t['X'],t['Y'])
        if w:selftest(t,w)
        out.append(w)
    path=here/f'weighted{s}.json'
    path.write_text(json.dumps(out,indent=2)+'\n',encoding='utf8')
    for t,w in zip(tables,json.loads(path.read_bytes())):
        if w:check(t,w)
    print(s,Counter((len(w['rows']),max(len(a) for a,i,j in w['rows'])) if w else 'open' for w in out),flush=True)
if __name__=='__main__':
    for s in sys.argv[1:]:main(int(s))
