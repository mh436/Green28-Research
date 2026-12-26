"""Create exact nullspace coefficients from rounded suggestions for two auxiliary ranges.
Only independent of external libraries; not used by the verification of the scores."""
from pathlib import Path
import sys,json
from fractions import Fraction as F
from math import lcm
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parent/'Green28-R102'))
import check as c
def inverse(x):
    p,q,r=x
    v=((p-r)**2+q*q-q*r,r*r-p*q,q*q-p*r+r*r)
    d=c.mul(x,v)
    assert d[1:]==(0,0) and d[0]
    return tuple(F(y,d[0]) for y in v)
def correct():
    masks=c.projection()
    ij=[(i,j) for i in range(8) for j in range(i,8)]
    columns=[]
    for i,j in ij:
        terms=c.prod(masks[i],c.star(masks[j]))
        if i!=j:terms=c.plus(terms,c.star(terms))
        columns.append(terms)
    keys=sorted({e for col in columns for e in col if e[0]>=e[1]})
    A=[[col.get(e,c.N) for col in columns] for e in keys]
    piv=[]
    for j in range(len(ij)):
        i=len(piv)
        k=next((k for k in range(i,len(A)) if A[k][j]!=c.N),None)
        if k is None:continue
        A[k],A[i]=A[i],A[k]
        d=inverse(A[i][j])
        A[i]=[c.mul(d,x) for x in A[i]]
        for k in range(len(A)):
            if k!=i:
                d=A[k][j]
                A[k]=[c.sub(x,c.mul(d,y)) for x,y in zip(A[k],A[i])]
        piv.append(j)
    free=[k for k in range(len(ij)) if k not in piv]
    assert len(piv)==13
    result=[]
    for it in json.loads((home/'free.json').read_text('utf8')):
        values=it['quadratic']
        f={k:(values[k],0,0) for k in free}
        for i,j in enumerate(piv):
            f[j]=c.sc(c.add(*(c.sc(A[i][k],values[k]) for k in free)),-1)
        scale=lcm(*(F(v).denominator for y in f.values() for v in y))
        tri=[[(0,0,0)]+[(v*scale,0,0) for v in it['linear']]]
        for i in range(8):
            tri.append([tuple(int(h*scale) for h in f[ij.index((i,j))]) for j in range(i,8)])
        if it['m']==7:
            for k in (7,8):
                tri[0][k]=c.sc(c.add(tri[1][k-1],tri[2][k-2]),-1)
        result.append(dict(m=it['m'],scale=scale,score=tri))
    return result
if __name__=='__main__': print(json.dumps(correct(),separators=(',',':')))
