"""Integer elimination. Results are small *recipes* for addition, order and cancellation.
No numerical LP solver is used. No arithmetic certificate is trusted by Lean.
"""
from math import gcd

def simplify(w):
    d=gcd(*w)
    return [x//d for x in w] if d>1 else w

def solve(names,cl,r,c):
    # coefficients of left - right on successive independent gaps
    m=len(cl);d=r+c-2
    def vector(lit):
        _,i,j,k,l=names[abs(lit)]
        return [-int(i<=h<k) for h in range(r-1)]+[int(l<=h<j) for h in range(c-1)]
    v=[vector(x) for x in cl]
    pos=[j for j,t in enumerate(cl) if t>0]
    assert len(pos)<=1
    # On positive gap variables isolate pivot gaps P = free part + linear combination
    # of assumed equalities, with denominators cleared.
    rows=[];piv=[]
    for a in [i for i in range(m) if i not in pos]+pos:
        w=v[a]+[int(i==a) for i in range(m)]
        for i,t in zip(piv,rows):
            if w[i]:w=simplify([t[i]*x-w[i]*y for x,y in zip(w,t)])
        if not any(w[:d]):
            if pos and w[d+pos[0]]:return w[d:]
            continue
        if pos and a==pos[0]:break
        if min(w[:d])>=0 or max(w[:d])<=0:return w[d:]
        j=next(i for i,x in enumerate(w[:d]) if x)
        if w[j]<0:w=[-t for t in w]
        for k,t in enumerate(rows):
            if t[j]:rows[k]=simplify([w[j]*x-t[j]*y for x,y in zip(t,w)])
        rows.append(w);piv.append(j)
    for _ in range(200):
        b=min((p for p,t in zip(piv,rows) if sum(t[:d])>0),default=None)
        if b is None:raise ValueError('consistent arithmetic root')
        k=piv.index(b);t=rows[k]
        j=next((i for i,a in enumerate(t[:d]) if a<0),None)
        if j is None:return t[d:]
        w=[-a for a in t]
        for a,u in enumerate(rows):
            if a!=k and u[j]:rows[a]=simplify([w[j]*x-u[j]*y for x,y in zip(u,w)])
        rows[k]=w;piv[k]=j
    raise ValueError('pivot cap')

def recipe(names,cl,r,c):
    weights=solve(names,cl,r,c)
    x=[];y=[];order=[]
    for a,v in enumerate(cl):
        _,i,j,k,l=names[abs(v)]
        if weights[a]<0:i,j,k,l=k,l,i,j
        x+=abs(weights[a])*[i,r+j]
        y+=abs(weights[a])*[k,r+l]
    for i,j in zip(sorted(x),sorted(y)):
        if i!=j:order.append((i,j))
    if order and order[0][0]>order[0][1]:
        weights=[-v for v in weights]
        order=[(j,i) for i,j in order]
    assert all(i<j and (i<r)==(j<r) for i,j in order)
    assert bool(order)!=any(a>0 and w for a,w in zip(cl,weights))
    return weights,order

if __name__=='__main__':
    import sys, json, gzip,time
    from pathlib import Path
    from collections import Counter
    T=time.monotonic();cnt=Counter();s=Counter()
    for file in sorted((Path(__file__).resolve().parents[1]/'evidence/traces').glob('*.gz')):
        data=json.loads(gzip.decompress(file.read_bytes()))
        for cid,rule,clause in data['base']:
            if rule[0]!='lin':continue
            w,p=recipe(data['names'],clause,data['r'],data['c'])
            cnt.update([sum(map(abs,w))]);s.update([sum(abs(t) for x,t in zip(clause,w) if x>0)])
    print(cnt,s,time.monotonic()-T)
