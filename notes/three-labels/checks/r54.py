"""R54 reproducible arithmetic checks. Python >=3.10, standard library."""
from pathlib import Path
from itertools import product
from collections import Counter
from hashlib import sha256
from random import Random
import json

if not __debug__:
    raise RuntimeError("replay requires assertions")
BASE = Path(__file__).resolve().parent

def get(L,i):
    return L[i] if 0<=i<len(L) else 0

def mask(N,idx):
    points=set(idx)
    return [int(i in points) for i in range(N)]

def mul(a,b):
    out=[0]*len(a)
    for j,v in enumerate(a):
        if v:
            for k,w in enumerate(b[:len(a)-j]):
                out[j+k]+=v*w
    return out

def plus(*args):
    return list(map(sum,zip(*args)))

def sub(a,b):
    return [x-y for x,y in zip(a,b)]

def div(a,b):
    assert b[0]==1
    out=list(a)
    shifts=[(j,v) for j,v in enumerate(b) if j and v]
    for i in range(len(out)):
        out[i]-=sum(v*out[i-j] for j,v in shifts if j<=i)
    return out

def norm(U,V):
    return plus(mul(U,mul(U,U)),mul(U,mul(V,V)),mul(V,mul(V,V)))

# Literal division by the real factor. In Z[a], a*(r+s*a+t*a^2)=(t,r-t,s).
def real_div(C,un,low):
    out=[]
    for i,v in enumerate(C):
        p=[v,0,0]
        for j in un:
            if 0<j<=i:
                x,y,z=out[i-j]
                p[0]-=x;p[1]-=y;p[2]-=z
        for j in low:
            if j<=i:
                x,y,z=out[i-j]
                p[0]-=z;p[1]-=x-z;p[2]-=y
        out.append(p)
    return out

def local():
    """Short-end projected prefix tests. No claim of extendibility."""
    cases=Counter()
    witnesses={}
    for r,d in product(range(1,9),range(1,14)):
        if d==r:continue
        b=2*r;e=b+d;S=b+2*d;lam=d-r
        banned={r,r+d,S-r,r+S,d,e,S}
        for x in (4,5,6,7,11,17,S+1):
            u=S+x
            if any(y%x==0 for y in banned if y<S):continue
            def closed(points):
                z={i for i in points if i>=0}
                for j in range(S-x):
                    if j in z:z.add(j+x)
                return z
            for k in range(2*d):
                J=2*e+k;M=S+e+k
                for low,opt in product((0,1),range(6)):
                    optpos=[-1,k+lam,k+lam-x,k+2*d,k+r+3*d,k-b-x][opt]
                    z=closed([0,k,(b+k if low else J),optpos])
                    if k-x in z or b+k-x in z:continue
                    if any(i-t in z for t in banned|{u} for i in z):continue
                    if k<d and not low and S+d+k in z:continue
                    N=2*S
                    U=mask(N,[0,u])
                    P=mask(N,[0,e,S]);Q=mask(N,[0,d,S])
                    Z=mask(N,z);pz=mul(P,Z)
                    assert max(pz)==1
                    # Literal row fill in Z+Za with empty voluntary slots.
                    lin=[];K=[]
                    for j in range(N):
                        c0,c1=lin[j-u] if j>=u else (0,0)
                        c1+=pz[j]
                        fill=int(bool(c0 or c1))
                        lin.append((fill-c0,-c1))
                        K.append(fill)
                    assert set(lin)<={(0,0),(1,-1),(0,1)}
                    assert all(lin[t]==(1,-1) for t in (k,k+e,k+S,J))
                    assert lin[k+b]==(low,-low)
                    def triple(a):return mul(a,mul(a,a))
                    H=sub(mul(P,P),mul(mask(N,[b]),mul(Q,Q)))
                    P3=triple(P);Q3=mul(mask(N,[3*r]),triple(Q))
                    val=div(plus(mul(H,K),mul(sub(P3,Q3),Z)),U)
                    bit=lambda i:int(i in z)
                    assert val[J]==3+3*low-bit(k-lam),(r,d,x,k,low,opt,z,val[J])
                    cases['J']+=1
                    cases['J_low' if low else 'J_high']+=1
                    if k>=d:cases['J_ge_d']+=1
                    if low:assert val[J]==6
                    if low or k>=d:continue
                    g=bit(k-b-x)
                    row=tuple(get(K,i) for i in (M,e+k,S+d+k,d+k,M-u,S+d+k-u))
                    assert row==(0,1,bit(k+2*d)+g,bit(k-b),0,g),(r,d,x,k,z,row)
                    ev=7-bit(k+2*d)-bit(k+r+3*d)-3*bit(k+lam)+bit(k+lam-x)
                    assert val[M]==ev,(r,d,x,k,z,ev,val[M])
                    cases['M']+=1
                    cases['M_'+str(ev)]+=1
                    assert ev in (4,5,6,7)
                    if bit(k+lam-x):
                        witnesses.setdefault('omit_denominator',dict(r=r,d=d,x=x,k=k,Z=sorted(z),actual=ev,naive=ev-1))
                    if bit(k-b):
                        witnesses.setdefault('omit_3e',dict(r=r,d=d,x=x,k=k,Z=sorted(z),actual=ev,naive=ev-1))
    assert len(witnesses)==2
    return dict(counts=dict(cases),projections=witnesses)


def norms():
    rng=Random(54125)
    ct=Counter()
    for r,d in product(range(1,6),range(1,8)):
        b=2*r;e=b+d;S=e+d
        for eps in [0,1]:
            u=(1+eps)*S+5
            p=2*u+d+3;q=p+r;D0=p+q+S;N=4*p
            pts={0,u,u+2}
            if eps:pts.add(S)
            pts|={D0-i for i in pts}
            V=[p,p+e,p+S];Vr=[D0-i for i in V]
            assert set(Vr)=={q,q+d,q+S}
            U=mask(N,pts)
            P,Q,R,b0=[mask(N,L) for L in [[0,e,S],[0,d,S],[0,S,2*S],[b]]]
            squares=sub(mul(P,P),mul(b0,mul(Q,Q)))
            assert squares==sub(R,mul(b0,R))
            cubes=sub(mul(P,mul(P,P)),mul(mask(N,[3*r]),mul(Q,mul(Q,Q))))
            n=norm(U,mask(N,V));nr=norm(U,mask(N,Vr))
            Z=mask(N,[0]+[i for i in range(1,p) if rng.randrange(7)==0])
            C=mul(U,Z)
            for i in range(p,N):
                C[i]=rng.randrange(2)
            K=sub(C,mul(U,Z))
            B=real_div(C,pts,V)
            swap=div(mul(C,nr),n)
            D=sub(C,swap)[2*p:]+[0]*(2*p)
            lhs=mul(U,D)
            HZ=mul(squares,Z)
            alpha=div(mul(P,Z),U)
            beta=div(mul(P,alpha),U)
            A1=div(mul(squares,K),U)
            A2=div(mul(cubes,Z),U)
            A3=div(div(mul(P,K),U),U)
            W=div(HZ,U)
            for i in range(p):
                assert B[p+i][1]==-alpha[i] and B[2*p+i][2]==beta[i]
                assert D[i]==W[i]
                assert B[2*p+i][1]==-alpha[p+i]-A3[p+i]
                assert lhs[p+i]==HZ[p+i]+A1[p+i]+A2[i]
                ct['cubic_and_linear']+=1
            for i in range(d):
                assert D[p+i]==W[p+i]+K[p+i]-get(K,p+i-b)+Z[i]-get(Z,i-3*r)
                ct['short_tail']+=1
            if eps:
                for k in range(2*d):
                    j=2*e+k
                    assert beta[j]==Z[j]+2*Z[e+k]-2*get(Z,k-d)+Z[k]
                    ct['second_branch_Y']+=1
            ct['formal_samples']+=1
    return dict(ct)

def six():
    def vec(zz):
        A,B,C,D,E,F=zz
        return (A+B+C,B+D+E,C+E+F)
    def R(z):return z[0]+z[2]+z[5]
    c=Counter()
    for pair in product(range(3),repeat=6):
        Z=[int(i==1) for i in pair]
        EZ=[int(i==2) for i in pair]
        a,h=vec(Z),vec(EZ)
        c['disjoint']+=1
        if max(a+h)>1 or sum(a)!=2*sum(h):continue
        c['square_zero']+=1
        if R(Z)<=R(EZ):continue
        c['positive_L']+=1
        assert tuple(sub(a,h))==(1,-1,1)
    # A next-depth formal obstruction. u is the only positive shift here.
    # Three previous masks in increasing degree order, then empty root.
    patterns=[[1,0,0,0,0,0],[0,0,1,0,0,0],[0,0,0,0,0,1],[0]*6]
    H=[0]*3;L=Y=0;trace=[]
    for z in patterns:
        H=sub(vec(z),H)
        L=R(z)-L
        Y=sum(H)-Y
        trace.append([H,L,Y])
    assert trace[-2:]==[[[0,0,0],1,0],[[0,0,0],-1,0]]
    return dict(counts=dict(c),next_depth_local_only=trace)

def bounds():
    c=Counter()
    for r,d,x in product(range(1,23),range(1,47),range(1,32)):
        b=2*r;e=b+d;S=e+d;u=S+x
        if d<=r or x>=e:continue
        for eta in range(x,e):
            p=2*u+d+eta;n=p-d;m=p-e;A=p+e+S
            assert 2*u<=n<p<3*u
            assert u+eta<p and m-u==S+x+eta-b<2*S
            assert eta+d-r+x-(eta+x-b)==r+d
            assert p+d-x==A-u-b
            c['windows']+=1
            if eta>=min(b+2*x,3*b):continue
            assert p+d-x<3*u
            c['under_bound']+=1
            for i in range(d-x,-1,-b):
                j=p+i
                assert j<3*u and j-u<p and i<d
                if i<d-x:
                    assert j-b-2*S-u<=eta-3*b<0
                    c['predecessor']+=1
    # Equality in the four-term count also requires all positive sources to
    # be outside the two free slots, with no duplicated D coefficient.
    table=[]
    for g,m,n,v in product([0,1],repeat=4):
        if m+n<=1 and 4+g-m-n-v<=2:
            table.append([g,m,n,v])
    assert table==[[0,0,1,1],[0,1,0,1]]
    return dict(counts=dict(c),equality_masks=table)

def residues():
    out={}
    for x in range(4,12):
        ok=[];base=[];epsone=[]
        for r,d in product(range(x),repeat=2):
            b=2*r;e=b+d;S=e+d;lam=d-r
            emb={t%x for t in [d,e,r,r+d,S-r,S+r]}
            if 0 in emb or b%x==0:continue
            base.append([r,d])
            if (2*d)%x and S%x and ((S+b)%x or b%x not in emb):
                epsone.append([r,d])
            if any(t%x==0 for t in (2*d,lam,3*r+d,4*r)):continue
            if set([0,lam%x,(2*lam)%x])&emb:continue
            ok.append([r,d])
        if x<=6:assert not epsone
        if x<=10:assert not ok
        out[str(x)]=dict(base=len(base),narrow=ok,with_S=len(epsone))
    assert out['11']['narrow']
    return out

def endpoints():
    # Keep only the displayed positions. These are local masks, not products.
    r,d=3,1
    b=2*r;e=b+d;S=e+d;N=5*S
    R=mask(N,[0,S,2*S]);P=mask(N,[0,e,S])
    out=[]
    for eps,k,ids in ((0,2*d,[0,2*d,2*e]),(1,0,[0,b,2*S+b])):
        u=(1+eps)*S+2*S+1
        U=mask(N,([0,u] if not eps else [0,S,u]))
        Z=mask(N,ids)
        assert max(mul(U,Z))==1
        assert all(abs(i-j) not in {d,e,S,r,r+d,S-r,S+r} for i in ids for j in ids if i!=j)
        L=div(mul(R,Z),U);Y=div(mul(P,mul(P,Z)),mul(U,U))
        J=(1+eps)*S+b+k
        assert Y[J-eps*S]>0 and L[J]-L[J-b]==eps and Z[k]==1
        hits=Z[k+b]+Z[J]
        assert hits==2*eps
        out.append(dict(eps=eps,k=k,Z=ids,J=J,L_J=L[J],W_J=L[J]-L[J-b],hits=hits))
    return out

def main():
    obj={'method':'integer identities, projected short prefixes and local controls only',
         'norms':norms(),'prefixes':local(),
         'six':six(),'endpoints':endpoints(),'bounds':bounds(),'residues':residues()}
    data=(json.dumps(obj,indent=2,sort_keys=True)+'\n').encode('ascii')
    ref=BASE/'r54.json'
    if ref.exists():
        assert ref.read_bytes()==data,'replay differs from stored evidence'
        print('R54 replay OK',sha256(data).hexdigest())
    else:
        print(data.decode('ascii'),end='')
if __name__=='__main__':
    main()
