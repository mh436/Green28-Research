"""R79. Integer checks of identities, sign tests and the local implication."""
from collections import Counter
from itertools import product
import json

def read(v,i):
    return v[i] if 0<=i<len(v) else 0

def mul(seq,terms):
    return [sum(read(seq,i-j) for j in terms) for i in range(len(seq))]

def div(seq,terms):
    out=[]
    for c in seq:
        out.append(c-sum(read(out,len(out)-j) for j in terms if j))
    return out

def tests():
    n=Counter()
    for r,d in product(range(1,6),range(1,9)):
        b=2*r
        e=b+d
        S=e+d
        for w in range(2,e):
            x=S+w
            u=2*S+x
            for t in sorted({1,w-1,(w+1)//2}):
                z=w-t
                v=4*S+t
                E=(u,v,5*S,5*S+1)
                U=(0,S)+E
                N=u+2*S
                P=(0,d,S)
                # arbitrary dense inputs check the exact series, independent of positivity
                Z=[int((11*j+7*w+3*d+r)%17<7) for j in range(N)]
                G=mul(Z,(0,S,2*S))
                EZ=mul(Z,E)
                J=div(Z,(0,S))
                L=div(G,U)
                Y=div(div(mul(mul(Z,P),P),U),U)
                for y in range(S):
                    m=x+y
                    i=u+y
                    a=i+S
                    assert L[i]==Z[i]+J[m]-EZ[i]
                    assert L[i]+L[a]==G[a]-EZ[a]
                    assert EZ[a]==Z[S+y]+Z[z+y]+read(Z,y+w-S)+read(Z,y+w-S-1)
                    assert m+d<3*S and m+2*d<u
                    assert Y[m+2*d]==Z[m+2*d]+2*J[m+d]+Z[m]-2*Z[m-S]+3*read(Z,m-2*S)
                    n['formal_rows']+=1
                    n['late_possible']+=int(y>=S-w)
                for k in range(e-w):
                    assert d+k+z<S and k+d+2*S<u
                    assert u+S+k+d-5*S<0
                    assert u+S+k+2*d-5*S<d
                    assert k+z-b<d
                    assert u+S+k-b-v==k-b+z
                    n['seed_indices']+=1
                seed=[int(j in (0,x,z)) for j in range(N)]
                R=div(mul(seed,(0,S,2*S)),U)
                assert R[u]==0 and R[u+S]==-1
                n['first_signed']+=1
    # Boolean implications of the two sign tests
    for a,c,f in product(range(2),repeat=3):
        if a and (c or f):continue
        assert 1+a-2*c-2*f!=0
        n['alpha']+=1
    for z0,z1,z2,j0,j1,j2,last in product(range(2),repeat=7):
        if z0-z1+z2!=1 or (z1 and (z0 or z2)):continue
        if (z0 or z2) and j1:continue
        assert last+2*(j0-j1+j2)+z0-2*z1+3*z2>0
        n['beta']+=1
    # A=L_{u+y}, B=L_{u+S+y}, old step (0,-1)
    for a0,mid,a2,h0,h1,J in product(range(2),range(2),range(2),
                                   range(2),range(2),(-1,0,1)):
        if a0+mid+h1>1:continue
        A=mid+J-h0
        B=a0+mid+a2-h1-A
        if B>-1 or (J==1 and A>0):continue
        n['inductive_models']+=1
        assert (A,B,a0+mid+a2,h1)==(0,-1,0,1)
    return n

def boundary():
    # A consistent local series, no claim that these masks yield binary products.
    b,d=4,5
    e=b+d
    S=e+d
    w,t=6,3
    x=S+w
    u,v=2*S+x,4*S+t
    Z=[int(j in (0,x,w-t)) for j in range(u+2*S+1)]
    L=div(mul(Z,(0,S,2*S)),(0,S,u,v))
    J=div(Z,(0,S))
    naive=Z[u+S]+J[x+S]-mul(Z,(u,v))[u+S]
    assert [naive,L[u+S]]==[-2,-1]
    return dict(b=b,d=d,w=w,t=t,Z=[0,x,w-t],naive=naive,exact=L[u+S])

print(json.dumps(dict(counts=tests(),control=boundary()),sort_keys=True,indent=2))
