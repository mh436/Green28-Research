"""Construct the two-sided relaxation and multiply in Z[a]. This is not a Green-28 counterexample."""
from collections import Counter, defaultdict
from pathlib import Path
import json

H=2001
g=75
# Elements are in the basis 1,a,a^2. No powers above 2 in this product.
O=(0,0,0)
I=(1,0,0)
A=(0,1,0)
L=(1,-1,0)
AH=(0,1,-1)
AA=(0,0,1)
def add(x,y):
    return tuple(i+j for i,j in zip(x,y))
def mul(x,y):
    assert x[2]==y[2]==0
    return (x[0]*y[0],x[0]*y[1]+x[1]*y[0],x[1]*y[1])
def plus(P,Q):
    return Counter(s+t for s in P for t in Q)
def one(t,z,offset):
    T=plus(t,z)
    assert max(T.values())==1 and set(T)&{s+g for s in T}=={g} | ({123} if offset==31 else set())
    J=sorted(i for i in T if i-g not in T)
    assert len(J)==len(set(J))
    R=plus(J,[0,g]); G=plus(z,[0,g])
    assert max(G.values())==max(R.values())==1 and set(T)<=set(R)
    V=plus(J,t)
    assert max(V.values())==2
    assert not set(G).intersection(i+offset for i in V)
    return dict(J=J,T=sorted(T),unfilled=sorted(set(R)-set(T)),unit_sums=sorted(G),
                small_products=sorted((i+offset,v) for i,v in V.items()))
vp=[0,24,40]
vm=[0,16,40]
zp=[0,30,35,48,83]
zm=[0,32,35]
pos=one(vp,zp,31)
neg=one(vm,zm,39)
def prefix_proof(n,U,p):
    # No B beyond its leading p entries is fixed. H = PZ / U over the integers.
    assert p>2100 and [u for u in U if u<=2100]==[0,75,2001,2076]
    pattern=plus(vp,zp)
    coeff=[]
    for i in range(2101):
        coeff.append(pattern[i]-sum(coeff[i-t] for t in U if 0<t<=i))
    assert pattern[24]==pattern[75]==1 and pattern[99]==pattern[2025]==0
    assert coeff[24]==1 and coeff[99]==-1
    assert all(coeff[j]==0 for j in range(75,1951,75))
    assert coeff[2025]==-1
    assert sum(coeff[2025-t] for t in U if t<=2025 and t not in [0,2001])==0
    assert add(add(A,A),L)==(1,1,0)
    return {'third_required':p+2025,'forcing_pair':[p+99,p+2025],'overflow':p+2100,'J':coeff[1950]}
def run(n):
    assert n%2==0 and n>=6
    D=(n-1)*H+g
    p=(D-44)//2
    q=p+4
    assert D==2*p+44 and p%H==1016 and q%H==1020
    U=sorted(i*H+y for i in range(n) for y in [0,g])
    assert sorted(D-i for i in U)==U
    W=5*D
    B={}
    for ref,x,z,f in [(False,p,zp,pos),(True,q,zm,neg)]:
        def put(i,value):
            j=W-i if ref else i
            assert j not in B and 0<=j<=W
            B[j]=value
        for j in z:put(j,I)
        for j in f['J']:
            put(x+j,L)
            put(x+H+j,A)
    Z=sorted(i for i in B if B[i]==I)
    assert len(Z)==8 and B[0]==B[W]==I
    # Both orientations must be computed from this one B.
    results=[]
    for ref,x,small,holes in [(False,p,vp,pos),(True,q,vm,neg)]:
        Y={(W-i if ref else i):v for i,v in B.items()}
        Z={i for i in Y if Y[i]==I}
        R=dict.fromkeys(U,I)
        for i in small:
            assert x+i not in R
            R[x+i]=A
        C=defaultdict(lambda:O)
        for i,v in R.items():
            for j,t in Y.items():
                C[i+j]=add(C[i+j],mul(v,t))
        # 0<a<0.7 and a>0.5. Then 2a^2<1, 2a(1-a)<1.
        vals={I,L,A,AH,AA,add(AH,AH),add(AA,AA)}
        assert set(C.values())<=vals
        assert all(C[i+z]==I for i in R for z in Z)
        assert all(C[x+j]==I for j in U)
        assert all(C[x+t]==I for t in holes['T'])
        assert all(C[x+t]==L for t in holes['unfilled'])
        assert all(Y.get(x+i-j,O)==(L if i==j else A if i-j==H else O) for i in U for j in U)
        assert all(Y.get(z,O)!=I for i in U for j in U if i!=j for z in [i-j])
        assert max(plus(U,Z).values())==1
        assert C[2*x]==AH and C[x+(91 if ref else 99)]==L
        assert min(i for i,v in C.items() if v!=I)==x+min(holes['unfilled'])
        assert all(i<j and j-i>=40 for i,j in zip(U,U[3:]))
        assert all(j-i>=150 for i,j in zip(U,U[10:]))
        assert all(j-i>=80 for i,j in zip(U,U[6:]))
        if not ref:
            # Preserve everything before p+99. Only the coefficient at p+99 can repair that row.
            assert Y.get(x+99,O)==O and add(C[x+99],A)==I
            assert Y.get(x+H+99,O)==O
            assert C[x+H+99]==I
            assert Y[x+H+24]==A and Y[x+24]==L
            assert H+75 in U and H in U and 75 in U
            assert add(C[x+H+99],A)==(1,1,0)
        results.append(dict(C))
    assert {W+D-i:v for i,v in results[0].items()}==results[1]
    return {'blocks':n,'prefix_only':prefix_proof(n,U,p),'units':len(U),'D':D,'p':p,'q':q,'span_B':W,'products':len(results[0]),
            'first_shortfall':p+99,'overfill_on_single_repair':p+H+99,'full_unit_rows':len(Z)*len(R),'matrix_cells':2*len(U)**2}
if __name__=='__main__':
    if not __debug__:raise SystemExit('Do not disable assertions')
    checks=[run(k) for k in [6,8,10,12,14,16,24,40,64,100,200]]
    txt=json.dumps(dict(plus=pos,minus=neg,checks=checks,scope='Relaxation only. Fixed prefix cannot extend to uniformity. See repair.md.'),sort_keys=True,indent=2)+'\n'
    Path(__file__).with_suffix('.json').write_bytes(txt.encode('ascii'))
    print(checks[0],checks[-1])
