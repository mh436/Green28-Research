"""Exact relaxation on affine indices, R91 fourfold range.
No external library or solver. Finite table propagation is sound even when
distinct formal indices take the same numerical value. See corridor.md.
"""
from itertools import product
from collections import defaultdict, deque, Counter
import json
class Vec(tuple):
    def __neg__(s):return (-1)*s
    def __add__(s,t):return Vec(i+j for i,j in zip(s,t))
    def __sub__(s,t):return Vec(i-j for i,j in zip(s,t))
    def __rmul__(s,k):return Vec(k*i for i in s)

def basis(j):return Vec(int(i==j) for i in range(4))
# All cones are tested in four strictly positive coordinates.
def data(which):
    k,x,y,w=[basis(i) for i in range(4)]
    b=k+y;d=k+x;S=b+2*d;e=b+d
    if which==1:
        q=k+w;g=q+2*S+d-k
    else:raise ValueError
    v=2*g+q
    return b,d,e,S,q,g,v
def rows(which,b,d,e,S,q,g,v):
    O=0*g
    if which==1:
        grid=[base+j for base in (0*g,g,2*g,3*g,g+q,v,v+g) for j in (0*g,-e,-2*e,-S,-2*S,-b,e,S,2*S,d,-d,S+d,S+2*d,-S-e,2*S+d) if lt(base+j,4*g)]
        return grid+[t for t in [S,2*S+d,q-S,q+2*d,g-S,g+d,g+S+d,g+S+2*d,g+2*S,
                g+q-2*S,g+q-S-e,g+q-S,g+q-b,g+q,g+q+S,g+q+S+d,g+q+2*S,
                v-2*S,v-S-e,v-2*e,v-S,v-b,v,v+S,v+S+d,v+S+2*d,v+2*S,
                2*g,3*g,v+g-2*e,v+g-S,v+g+S+d,v+g+2*S] if lt(t,4*g)]
    raise ValueError

def lt(i,j):
    delta=j-i
    return min(delta)>=0 and max(delta)>0

def integer(h):
    # For h nonzero, B_{p+i}=ceil(a*h)-a*h when H_i=h.
    # At h=0 use the lower bound 0.  682/1000 < a < 683/1000.
    def ceiling(k):return -((-k*h)//1000)
    assert ceiling(682)==ceiling(683)
    return ceiling(682)

class Tables:
    def __init__(self):
        self.dom={}
        self.links=defaultdict(list)
        self.tables=[]
    def rule(self,cols,test,label):
        allowed=tuple(t for t in product(*(self.dom[c] for c in cols)) if test(*t))
        if len(allowed)==0:raise RuntimeError((label,cols))
        k=len(self.tables)
        for col in cols:self.links[col].append(k)
        self.tables.append((tuple(cols),allowed,label))
    def reduce(self,jobs,D):
        todo=deque(jobs)
        pending=set(todo)
        while todo:
            n=todo.popleft();pending.remove(n)
            cols,table,label=self.tables[n]
            keep=[set() for c in cols]
            for tup in table:
                if all(t in D[c] for c,t in zip(cols,tup)):
                    for a,b in zip(keep,tup):a.add(b)
            for c,d in zip(cols,keep):
                nd=D[c]&d
                if not nd:return (str(c),label)
                if nd!=D[c]:
                    D[c]=nd
                    for m in self.links[c]:
                        if m not in pending:
                            todo.append(m);pending.add(m)
        return None
    def prove(self,partial=()):
        D=self.dom.copy()
        for c,value in partial:
            assert value in D[c]
            D[c]={value}
        count=0;conflicts=defaultdict(int)
        def visit(D,jobs):
            nonlocal count
            count+=1
            if count>50000:raise RuntimeError('aborted search')
            contradiction=self.reduce(jobs,D)
            if contradiction:
                conflicts[contradiction[1]]+=1
                return True
            free=[k for k,v in D.items() if len(v)>1]
            if not free:return False
            k=max(free,key=lambda k:(len(self.links[k])/len(D[k]),k))
            for v in sorted(D[k]):
                dd=D.copy();dd[k]={v}
                if not visit(dd,self.links[k]):return False
            return True
        closed=visit(D,range(len(self.tables)))
        return dict(excluded=closed,variables=len(D),tables=len(self.tables),
                    nodes=count,cuts=dict(conflicts))

def build(which,drop=()):
    b,d,e,S,q,g,v=data(which)
    O=0*b
    A=(O,e,S);R=(O,S,2*S)
    cases=rows(which,b,d,e,S,q,g,v)
    M=Tables()
    def rule(*t):
        if t[-1] not in drop:M.rule(*t)
    def add(name,i):
        assert lt(i,4*g),(name,i)
        k=(name,i)
        if k in M.dom:return k
        if lt(i,O):domain={0}
        elif name=='Z' or name=='T':domain={0,1}
        elif name=='G':domain={0,1,2}
        elif name=='L':domain=set(range(0 if lt(i,3*g) else -1,3))
        else:
            assert name=='H'
            domain=set(range(-3,5))
        M.dom[k]=domain
        if lt(i,O):return k
        if name in ('G','T'):
            cs=R if name=='G' else A
            rule([k]+[Z(i-t) for t in cs],lambda a,b,c,d:a==b+c+d,name)
        if name=='H' and lt(i,g):rule([k,T(i)],lambda a,b:a==b,'baseH')
        if name=='L':
            if lt(i,g):rule([k,G(i)],lambda a,b:a==b,'baseL')
            if lt(i,2*g) and lt(i+v,4*g):
                # For L_i>0 each of three translates has an occupied column.
                for t in [O,g,v]:
                    rule([k,G(i+t)],lambda l,z:l<=0 or z==l==1,'columns')
        return k
    def Z(i):return add('Z',i)
    def T(i):return add('T',i)
    def G(i):return add('G',i)
    def H(i):return add('H',i)
    def L(i):return add('L',i)
    def Wact(i,other):
        rule([L(i),L(i-b),other],lambda k,j,z:k>=j or z==0,'active')
    for i in cases:
        assert lt(i,4*g)
        rule([G(i),L(i),L(i-g),L(i-v)],lambda z,a,b,c:z==a+b+c,'UL')
        rule([T(i),H(i),H(i-g),H(i-v)],lambda z,a,b,c:
             z==a+b+c and integer(a)+integer(b)+integer(c)<=1,'UH')
        for t in A:Wact(i,H(i-t))
        if lt(i,2*g):
            for t in A:Wact(i,T(i-t))
        for j in (g,v):
            if lt(i-j,g):
                for t in A:Wact(i,T(i-j-t))
        if lt(i+q,g):
            rule([T(i),T(i+g),T(i-q)],lambda x,y,z:x<=y+z,'response')
    if which==1:
        for i in (S,2*S+d):
            assert lt(i,g)
            if i==2*S+d:
                k=i+q-g
                assert lt(O,k) and lt(k,b) and lt(k,d) and lt(k,q)
                assert lt(4*g+k,5*g-S-e)
                rule([T(i),T(i+g),T(i-q),Z(g+d)],lambda x,y,z,l:x+l<=1+y+z,'R100')
            rule([T(i),T(i+g),T(2*g+i)],lambda x,y,z:x==0 or y==1 or z==0,'next')
            for h in A:
                t=i-q-h
                if not lt(t+2*q,g):continue
                assert lt(t,2*S+e-q)
                for mark in (g+t-S,v+t-2*S):
                    rule([Z(t),Z(mark)],lambda x,y:x<=y,'R95')
                if lt(t+S,g):rule([Z(t),Z(v+t+S)],lambda x,y:x<=y,'R95plus')
    start=[(Z(O),1),(Z(g-which*S),1)]
    for name,i in sorted(M.dom):
        if name!='Z':continue
        for t in (d,e,S,g,v,v-g):
            if ('Z',i-t) in M.dom:
                rule([Z(i),Z(i-t)],lambda a,b:a+b<=1,'gap')
    return M,start

def shrink(M,nums):
    y=Tables()
    for t in nums:
        cols,tab,label=M.tables[t]
        for c in cols:
            y.dom[c]=M.dom[c]
            y.links[c].append(len(y.tables))
        y.tables.append((cols,tab,label))
    return y

if __name__=='__main__':
    if not __debug__:raise SystemExit('Enable assertions')
    assert 682**3+682*10**6<10**9<683**3+683*10**6
    M,start=build(1)
    indexes=[0,1,5,8,71,116,119,138,141,142,143,144,145,146,170,171,172,173,174,176,179,181,183,184,186,187,189,192,205,208,248,251,255,256,333,419,445,448,449,450,451,452,453,531,532,533,534,577,578,592,596,641,642,643,663,712,949,950,951,955,957,958,1206,1210,1215,1241,1247,1248,1272,1273,1275,1276,1279,1280,1281,1287,1291,1304,1305,1322,1323,1324,1329,1382,1383,1384,1385,1400,1401,1402,1407,1408,1409,1410,1411,1415,1416,1420,1480,1481,1522,1523,1525,1529,1530,1559,1565,1578,1579,1588,1589,1590,1591,1600,1601,1608,1609,1628,1629,1636,1637,1638,1644,1665,1666,1673,1682,1683,1716,1725,1726,1727,1731,1765,1766,1786,1787,1838,1849,1852,1853,1856,2186,2189,2194,2195,2197,2203,2536,2744,2766,2888,2931,2946,2991,3014,3063,3113,3134,3170,3271,3328,3371,3475]
    assert len(set(indexes))==len(indexes) and min(indexes)>=0 and max(indexes)<len(M.tables)
    part=shrink(M,indexes)
    result=part.prove(start)
    assert result['excluded']
    result.update(rules=Counter(q[2] for q in part.tables),case='direction 1, 0 < delta + 2S + d - g < min(b, d, delta)')
    print(json.dumps(result,sort_keys=True,indent=2))
