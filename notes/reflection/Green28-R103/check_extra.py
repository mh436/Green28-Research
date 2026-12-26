"""Exact additional ranges, unrestricted second real coordinate on the tail."""
from pathlib import Path
import json,sys
from collections import Counter
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parent/'Green28-R102'))
sys.path.insert(0,str(home))
import check as c
import rounding
if not __debug__:raise RuntimeError("Assertions required")

def projective(H,A,P,stats):
    # H in 1,A,P,y,w. Substitute y=a^-1*s, w=v/(1-v), clear by (1-v)^2.
    e=c.eye(3)
    T=c.congruence(H,[e[0],[c.sc(j,A) for j in e[0]],[c.sc(j,P) for j in e[0]],
                       [c.N,c.b,c.N],e[2]])
    def layer(i):
        return (c.add(c.sc(T[0][0],2),c.sc(T[0][1],2*i),c.sc(T[1][1],2*(i==2))),
                c.add(c.sc(T[0][2],2),c.sc(T[1][2],i)),c.sc(T[2][2],2))
    def visit(B,n):
        if min(c.sign(i) for row in B for i in row)>=0:
            stats['patches']+=1
            stats['depth']=max(stats['depth'],n)
            return
        assert n<50,(A,P,n)
        parts=[[],[]]
        for x,y,z in B:
            j=c.add(x,c.sc(y,2),z)
            parts[0].append((c.sc(x,4),c.sc(c.add(x,y),2),j))
            parts[1].append((j,c.sc(c.add(y,z),2),c.sc(z,4)))
        for p in parts:visit(list(zip(*p)),n+1)
    visit([layer(i) for i in range(3)],0)

def unbounded(H,scale,C,D):
    # No w upper constraint, no w penalty.
    B=[r[:] for r in H]
    B[5][5]=c.add(B[5][5],c.sc(c.I,5000000*scale))
    B[0][5]=B[5][0]=c.sub(B[0][5],c.sc(c.b,2500000*scale))
    F=c.fixed(C,D)
    P=c.congruence(B,F)
    R=c.congruence(H,F)
    if C:
        P=c.reduce_to(P,2)
        R=c.reduce_to(R,4)
    st=Counter(candidates=0,prefixes=0,max_cut=0,patches=0,depth=0,holes=0)
    for x in c.lattice(P,st):
        st['candidates']+=1
        if C:
            projective(R,x[1],x[2],st)
        else:
            w=c.add(*(c.sc(z,l) for z,l in zip(F[6],x,strict=True)))
            if c.sign(w)>=0:
                st['holes']+=1
                assert c.sign(c.integral(R,x))>=0,x
    return dict(st)
def run():
    extra=json.loads((home/'extra.json').read_text())
    assert json.loads(json.dumps(rounding.correct()))==extra
    assert [p['m'] for p in extra]==[2,3,7]
    masks=c.projection()
    out=[]
    for it in extra:
        M=it['m'];H=c.read(it['score']);k=it['scale']
        assert type(k)==int and k>0
        c.gramtest(H,masks)
        neg=c.target(H,masks,M,M if M<7 else 0)
        if M==7:
            assert neg['ascending'][3]==c.N
            # For any real r >= 7, the quadratic is decreasing and negative.
            gr={str(i)+str(j):unbounded(H,k,i,j) for i,j in c.product((0,1),repeat=2)}
        else:
            gr={str(i)+str(j):c.rowtest(H,i,j,k) for i,j in c.product((0,1),repeat=2)}
        H[0][3]=H[3][0]=c.add(H[0][3],c.sc(c.I,10**12))
        try:c.target(H,masks,M,M if M<7 else 0)
        except AssertionError:pass
        else: raise AssertionError("linear mutation survived")
        out.append(dict(parameter=M,linear=neg,cases=gr,mutation='caught'))
    old=json.loads((home.parent/'Green28-R102/score.json').read_text())
    # Ratios 3m/K<7 with K=1,2,3. Check by evaluating all masks at U=m,V=W=K.
    tests=[]
    for K in (1,2,3):
        for m in range(2,7):
            if 3*m>=7*K:continue
            block=extra[m-2] if K==3 and m<=3 else (
                extra[1] if 3*m==3*K else (old[0] if 3*m<6*K else old[1]))
            H=c.read(block['score'])
            z=[c.add(*(c.sc(coef,m**(3-i-j)*K**(i+j)) for (i,j),coef in f.items())) for f in masks]
            val=c.sc(c.dot(z,H[0][1:]),2)
            assert c.sign(val)<0,(m,K,val)
            tests.append([K,m,val])
    print(json.dumps(dict(extra=out,small=tests),indent=2))
if __name__=='__main__':run()
