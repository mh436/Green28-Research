"""Exact moment and matching checks. No numerical solver or network."""
import ast, json
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import product, combinations_with_replacement as multi
from math import lcm
from pathlib import Path

if not __debug__: raise RuntimeError("Assertions required")
home=Path(__file__).resolve().parent
O=(0,0,0); I=(1,0,0)
def vsum(vectors):return tuple(map(sum,zip(*vectors)))
def adot(x,b):return sum(i*j for i,j in zip(x,b,strict=True))
def moment(c,y,w):
    x=(c-y[2],y[2]-y[0],-y[1])
    return ((c,)+tuple(y)+tuple(w)+tuple(y[i]*y[j]-w[i]*w[j] for i in range(3) for j in range(i,3))+
            tuple(x[i]*w[j]-y[i]*x[j] for i in range(3) for j in range(3)))
def goal(m):return (m**3+9*m+27,)+(3*m*m+27,-9*m,27)*2+(0,)*15
def lower(z):
    k=10**12; L=682327803828
    assert L**3+L*k*k<k**3<(L+1)**3+(L+1)*k*k
    return z[0]*k*k+z[1]*(L+(z[1]<0))*k+z[2]*(L+(z[2]<0))**2
def negmul(z):return (-z[2],z[2]-z[0],-z[1])
def legal(c,y,w):
    assert c in (0,1) and all(type(j)==int for j in (*y,*w))
    assert min(lower(y),lower(w),lower(vsum([(c,0,0),negmul(y)])),
               lower(vsum([(3,0,0),negmul(w),negmul(w)])))>=0
def solve(columns,rhs):
    # All independent columns, allow extra equations.
    d=len(columns)
    rows=[[Q(v) for v in s] for s in zip(*columns,rhs,strict=True)]
    for j in range(d):
        i=next(i for i in range(j,len(rows)) if rows[i][j])
        rows[j],rows[i]=rows[i],rows[j]
        pivot=rows[j][j]
        rows[j]=[x/pivot for x in rows[j]]
        nz=[(t,r) for t,r in enumerate(rows[j]) if r]
        for i,row in enumerate(rows):
            if i!=j and (b:=row[j]):
                for k,e in nz:row[k]-=e*b
    assert all(not any(s) for s in rows[d:])
    result=[r[-1] for r in rows[:d]]
    assert min(result)>0
    den=lcm(*(x.denominator for x in result))
    nums=[int(x*den) for x in result]
    assert all(adot(nums,line)==den*expected for line,expected in zip(zip(*columns),rhs,strict=True))
    return den,nums

marks=[(1,I,O),(0,O,I),(1,O,O),(1,(1,-1,0),O),(1,(2,-1,0),O)]
def old():
    src=ast.parse((home/'inputs/check.py').read_text(encoding='utf-8-sig'))
    data={a.targets[0].id:ast.literal_eval(a.value) for a in src.body
          if isinstance(a,ast.Assign) and isinstance(a.targets[0],ast.Name) and a.targets[0].id in ['types','joint']}
    rows=data['types']
    cols=[moment(*r) for r in rows]
    assert len(rows)==22
    solve(cols,goal(6))
    forced=vsum(moment(*r) for r in marks)
    den,cnt=solve(cols,[1000*q-s for q,s in zip(goal(6),forced)])
    table=Counter(dict(zip(rows,cnt)));table.update({r:den for r in marks})
    assert len(table)==26 and den==644365876
    for row in table:legal(*row)
    T=data['joint']
    Y=sorted({row[1] for row in table}-{O});W=sorted({row[2] for row in table}-{O})
    assert (len(Y),len(W),len(T))==(24,22,68)
    fy=dict(zip(Y,T[22:46]));fw=dict(zip(W,T[46:]));fy[O]=fw[O]=0
    pool=[(1,y,w) for y in fy for w in fw]+[(0,O,w) for w in W]
    assert len(pool)==597
    for r in pool:
        legal(*r)
        assert adot(moment(*r),T[:22])>=fy[r[1]]+fw[r[2]]
    def bucket(s):
        d=defaultdict(list)
        for x in multi(s,3):d[vsum(x)].append(x)
        return d
    a,b=bucket(fy),bucket(fw);shared=a.keys()&b.keys()
    P=[(l,r) for z in shared-{O} for l,r in product(a[z],b[z])]
    assert len(shared)==356 and len(P)==628
    assert {y for l,r in P for y in l}==set(fy) and {w for l,r in P for w in r}==set(fw)
    assert min(sum(fy[s] for s in l)+sum(fw[t] for t in r) for l,r in P)>=0
    values=[adot(goal(m),T[:22]) for m in (6,7,8)]
    assert max(values)<0
    return dict(height14_scale=1000*den,rows=len(pool),sums=len(shared),triples=len(P),dual=values)
def positive(path):
    data=json.loads(path.read_text(encoding='utf-8'))
    m=data['m']
    rows=[(z[0],tuple(z[1:4]),tuple(z[4:])) for z in data['rows']]
    pairs=[[tuple(v) for v in z] for z in data['pairs']]
    Y=sorted({r[1] for r in rows});W=sorted({r[2] for r in rows})
    assert len(set(rows))==len(rows)
    cols=[]
    for c,y,w in rows:
        legal(c,y,w)
        cols.append(moment(c,y,w)+tuple(int(v==y) for v in Y)+tuple(int(v==w) for v in W))
    for y1,y2,w1,w2 in pairs:
        assert y1 in Y and y2 in Y and w1 in W and w2 in W
        assert vsum([y1,y2])==vsum([w1,w2])
        cols.append((0,)*22+tuple(-[y1,y2].count(v) for v in Y)+tuple(-[w1,w2].count(v) for v in W))
    rhs=goal(m)+(0,)*(len(Y)+len(W))
    den,sol=solve(cols,rhs)
    # Also project the kernel of the two count tables to moments.
    n=len(rows);counts=sol[:n];paircounts=sol[n:]
    for idx,pool in enumerate([Y,W]):
        lhs=Counter();rhs0=Counter()
        for r,t in zip(rows,counts): lhs[r[1+idx]]+=3*t
        for b,t in zip(pairs,paircounts):
            for z in b[2*idx:2*idx+2]+[O]:rhs0[z]+=3*t
        assert all(lhs[z]==rhs0[z] for z in pool if z!=O)
        assert sum(lhs.values())==6*sum(paircounts)
    # A strict square solution on the 19 moment coordinates: any finite packet is absorbable.
    rank=len(sol)
    assert rank==19+len(Y)+len(W)-1
    # Independent negative test, changing one row count spoils 22 moments.
    assert any(any(moment(*r)) for r in rows)
    bad=sol[:];bad[next(i for i,r in enumerate(rows) if r[0])]+=1
    assert adot(bad,[c[0] for c in cols])!=den*rhs[0]
    # exact construction after including all five marks as separate matched pairs
    extra=marks+[(1,w,y) for c,y,w in marks]
    reserve=vsum(moment(*row) for row in extra)
    K=10**12
    newden,newsol=solve(cols,[K*v-d for v,d in zip(rhs,reserve+(0,)*(len(rhs)-22))])
    return dict(m=m,rows=n,pairs=len(pairs),Y=len(Y),W=len(W),rank=rank,scale=den,
        minimum=min(sol),max_height=max(abs(i) for _,y,w in rows for i in y+w),
        row_counts=counts,pair_counts=paircounts,forced_scale=K*newden,forced_minimum=min(newsol+[newden]))
if __name__=='__main__':
    paths=sorted(home.glob('basis-*.json'))
    assert paths
    print(json.dumps(dict(input=old(),witness=[positive(p) for p in paths]),indent=2))
