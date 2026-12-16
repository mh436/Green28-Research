"""Exact rational polynomial contradiction on the univariate convolution rows.
A relation sum_z H_z(a) E_z(a)=1 is checked in the polynomial ring over Q.
No computer algebra library required. E_z is a discrepancy after triangular elimination.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement
def sub(r,q,scale):
    for t,v in q.items():
        r[t]=r.get(t,0)-scale*v
        if not r[t]: del r[t]
def times(g,q):
    out={}
    for k,v in g.items():
        for m,w in q.items():
            p=tuple(sorted(k+m))
            out[p]=out.get(p,0)+v*w
    return {k:v for k,v in out.items() if v}
def mirror(t):
    X,Y,a,b,S=map(t.get,('X','Y','unitsX','unitsY','sums'))
    return dict(X=[X[-1]-x for x in X[::-1]],Y=[Y[-1]-y for y in Y[::-1]],unitsX=a[::-1],unitsY=b[::-1],sums=[S[-1]-z for z in S[::-1]])
def residuals(t):
    X,Y,a,b,S=map(t.get,('X','Y','unitsX','unitsY','sums'))
    assert S==sorted({x+y for x in X for y in Y})
    A={x:{():1} if a[i] else {(i,):1} for i,x in enumerate(X)}
    B={y:{():1} for y,f in zip(Y,b) if f}
    eq={}
    for z in S:
        r={():1}
        for x,p in A.items():
            if z-x in B:sub(r,times(p,B[z-x]),1)
        if z in Y and z not in B:B[z]=r
        elif r:eq[z]=r
    assert set(B)==set(Y)
    return [i for i,u in enumerate(a) if not u],eq
def verify(t,w):
    if w['mirror']:t=mirror(t)
    vs,eq=residuals(t)
    r={}
    for z,m,p,q in w['rows']:
        assert set(m)<=set(vs) and z in eq and p and q>0
        sub(r,times({tuple(m):1},eq[z]),Q(-p,q))
    assert r=={():1},r
def proof(t,flip=False,top=8):
    v,eq=residuals(mirror(t) if flip else t)
    piv={}
    for deg in range(top+1):
        for z,e in eq.items():
            d=deg-max(map(len,e))
            if d<0:continue
            for m in combinations_with_replacement(v,d):
                r=times(e,{m:1})
                tr={(z,m):1}
                while r:
                    lead=max(r,key=lambda k:(len(k),k))
                    if lead not in piv:break
                    row,prev=piv[lead]
                    p=Q(r[lead],row[lead])
                    sub(r,row,p)
                    sub(tr,prev,p)
                if not r:continue
                if lead:
                    piv[lead]=(r,tr)
                else:
                    w=dict(mirror=flip,degree=deg,rows=[])
                    for (j,u),a in sorted(tr.items()):
                        k=Q(a,r[()])
                        w['rows'].append([j,list(u),k.numerator,k.denominator])
                    verify(t,w)
                    return w
    return None
if __name__=='__main__':
    import json,glob,sys
    from compare_rows import rows,find
    s=int(sys.argv[1])
    ts=[t for d in sorted(glob.glob(f'partial/{s}-*.json')) for t in json.load(open(d))['tables'] if t['X']>=[t['X'][-1]-i for i in t['X'][::-1]] and find(rows(t)) is None]
    for t in ts:
        a=[w for f in [True,False] if (w:=proof(t,f,7))]
        print(t['X'],len(t['Y']),[(w['degree'],len(w['rows'])) for w in a],flush=True)
