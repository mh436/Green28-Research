"""Exact relaxation on affine indices, R91 fourfold range.
No external library or solver. Finite table propagation is sound even when
distinct formal indices take the same numerical value. See corridor.md.
"""
from itertools import product
from collections import defaultdict, deque, Counter
from pathlib import Path
import json
class Vec(tuple):
    def __add__(s,t):return Vec(i+j for i,j in zip(s,t))
    def __sub__(s,t):return Vec(i-j for i,j in zip(s,t))
    def __rmul__(s,k):return Vec(k*i for i in s)

def basis(j):return Vec(int(i==j) for i in range(4))
# All cones are tested in four strictly positive coordinates.
def data(which):
    b,d,u,w=[basis(i) for i in range(4)]
    S=b+2*d;e=b+d
    if which==1:
        q=u;g=q+2*S+d+w
    elif which==2:
        q=S+u;g=2*q-S+w
    else:raise ValueError
    v=2*g+q
    return b,d,e,S,q,g,v
def rows(which,b,d,e,S,q,g,v):
    O=0*g
    if which==1:
        return [S,2*S+d,q-S,q+2*d,g-S,g+d,g+S+d,g+S+2*d,g+2*S,
                g+q-2*S,g+q-S-e,g+q-S,g+q-b,g+q,g+q+S,g+q+S+d,g+q+2*S,
                v-2*S,v-S-e,v-2*e,v-S,v-b,v,v+S,v+S+d,v+S+2*d,v+2*S,
                v+g-2*e,v+g-S,v+g+S+d,v+g+2*S]
    return [O,q-3*S,q-2*e,q-e,q,g+q-S-2*e,g+q-2*e,g+q-S,g+q-e,g+q,
            v-2*e,v-S,v-e,v-b,v,v+g-2*e,v+g-S,v+g-e]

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
            rule([T(i),T(i+g),T(2*g+i)],lambda x,y,z:x==0 or y==1 or z==0,'next')
            for h in A:
                t=i-q-h
                assert lt(t+2*q,g)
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

# Optional deletion list for the two certificates, all constraints are generated above.
rows_used=[[0,3,4,5,6,7,8,22,34,35,36,37,40,41,44,45,71,72,73,74,78,81,82,84,85,86,90,91,93,94,95,96,97,108,111,112,115,142,145,146,147,148,149,150,152,159,176,178,179,180,181,182,183,188,213,217,218,219,220,225,226,227,248,254,256,258,260,283,289,290,294,295,296,297,298,299,308,320,321,338,343,344,345,362,363,364,377,378,379,384,403,404,405,408,409,410,417,437,438,439,440,463,464,465,466,480,481,482,487,488,489,490,491,493,506,507,514,515,524,525,534,535,536,537,544,545,554,555,556,561,567,571,572,580,581,588,597,598,599,605,606,619,620,621,625,629,630,635,636,643,646,651,652,654,656,659,710,804,807,823,896,936,941,949,952,966,975,997,1038,1044,1048,1052,1072,1077,1134,1138,1143,1158,1170,1212,1239,1256,1308],[0,1,3,4,5,8,23,24,25,28,29,30,31,32,36,37,44,51,61,66,67,68,97,98,100,102,103,105,107,129,132,134,135,136,137,139,140,141,143,144,148,149,150,161,163,164,165,166,167,168,173,199,225,227,228,229,230,232,235,236,237,253,254,255,268,269,270,276,283,292,293,294,301,302,303,304,311,312,321,322,323,327,336,337,350,351,352,356,357,358,359,360,361,365,370,371,372,376,378,381,397,423,473,474,533,542,543,560,585,625,648,650,655,668,675,701,704,710,714,716,743,753,767,769,775,780,786,791,804,807]]
def shrink(M,nums):
    y=Tables()
    for t in nums:
        cols,tab,label=M.tables[t]
        for c in cols:
            y.dom[c]=M.dom[c]
            y.links[c].append(len(y.tables))
        y.tables.append((cols,tab,label))
    return y

def check(which):
    M,start=build(which)
    indexes=rows_used[which-1]
    assert len(set(indexes))==len(indexes) and min(indexes)>=0 and max(indexes)<len(M.tables)
    part=shrink(M,indexes)
    result=part.prove(start)
    assert result['excluded']
    result.update(row_count=len(rows(which,*data(which))),rules=Counter(q[2] for q in part.tables))
    return result
def main():
    if not __debug__:raise SystemExit('Enable assertions')
    assert 682**3+682*10**6<10**9<683**3+683*10**6
    out={k:check(k) for k in (1,2)}
    print(json.dumps(out,sort_keys=True,indent=2))
if __name__=='__main__':main()
