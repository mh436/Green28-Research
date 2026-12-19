"""R53 reproducible arithmetic checks. Python >=3.10, standard library."""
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

def formal():
    rng=Random(530003)
    counts=Counter()
    for r,d in product(range(1,6),range(1,10)):
        b=2*r;e=b+d;S=e+d
        for eps in range(2):
            u=(1+eps)*S+1+(r+2*d)%7
            p=2*u+d+rng.randrange(-2,5)
            q=p+r;D=p+q+S
            size=3*q+S+2
            uns={0,u,u+1}|({S} if eps else set())
            uns|={D-j for j in uns}
            low=[p,p+e,p+S]
            assert len(uns & set(low))==0
            U=mask(size,uns)
            P,Q,R,F=map(lambda ids:mask(size,ids),([0,e,S],[0,d,S],[0,S,2*S],[0,b]))
            F[b]=-1
            delta=mul(R,F)
            assert sub(mul(P,P),mul(mask(size,[b]),mul(Q,Q)))==delta
            raw=mask(size,low)
            rev=mask(size,[D-i for i in low])
            N1,N2=norm(U,raw),norm(U,rev)
            counts['square_identity']+=1
            for sigma,(s,poly,n1,n2,slots) in enumerate(((p,P,N1,N2,low),(q,Q,N2,N1,[q,q+d,q+S]))):
                # Test identities on formal data, NOT a nonnegative dice factorization.
                positions={0}|{k for k in range(1,s) if rng.randrange(9)==0}
                if not sigma and d>=r:
                    positions={0,d-r}|{k for k in positions if k>S}
                Z=mask(size,positions)
                C=mul(U,Z)
                K=mul(poly,Z)
                for j in range(S):
                    C[s+j]+=K[j]
                for i in range(s+S,size):
                    C[i]=rng.randrange(2)
                B=real_div(C,uns,slots)
                H=div(mul(poly,Z),U); Y=div(mul(poly,H),U)
                for j in range(s):
                    assert B[s+j][1]==-H[j] and B[2*s+j][2]==Y[j]
                    counts['coefficient_pairs']+=1
                flip=div(mul(C,n2),n1)
                W=div(mul(delta,Z),U)
                for j in range(p):
                    assert flip[2*p+j]-C[2*p+j]==(1 if sigma else -1)*W[j]
                    counts['early_norm_rows']+=1
                if not sigma and d>=r:
                    lam=d-r;j=e+lam;A=p+j
                    delta0=flip[3*p+j]-C[3*p+j]
                    predicted=-W[A]-3-1+Z[2*lam]+get(Z,lam-b)
                    assert delta0==predicted+3*get(Z,lam-r)
                    if d==2*r:
                        # Deliberate failure of cross exclusion: Z_r=Z_0=1.
                        assert delta0==predicted+3
                        counts['cross_condition_missing_plus_three']+=1
                        continue
                    assert delta0==predicted
                    counts['shifted_cubic_row']+=1
                    assert delta0!=-W[A]
                    counts['wrong_early_rule_rejected']+=1
    return dict(counts)

def six():
    # At each position: neither 1, Z=1, EZ=1. Ignore other cross-slot
    # restrictions to overapproximate, rather than infer realizability.
    proj=lambda z:(z[0]+z[1]+z[2],z[1]+z[3]+z[4],z[2]+z[4]+z[5])
    R=lambda z:z[0]+z[2]+z[5]
    count=Counter()
    for s in product(range(3),repeat=6):
        z=[int(v==1) for v in s]; w=[int(v==2) for v in s]
        a,d=proj(z),proj(w)
        if max(a)>1 or sum(a)!=2*sum(d) or R(z)<R(w): continue
        H=tuple(sub(a,d)); L=R(z)-R(w)
        if L: assert H==(1,-1,1)
        if H[1]>0:assert H in ((1,1,-1),(-1,1,1))
        count[L,H]+=1
    sizes=[]
    for n in (1,2,3):
        bad=[]
        for c in product(count,repeat=n):
            if any(x[0] for x in c) and set(plus(*(x[1] for x in c)))<={0,1}:
                bad.append(c)
        sizes.append(len(bad))
        if n<3:assert not bad
    result={'choices':3**6,'survive':sum(count.values()),'profiles':[[l,v,c] for (l,v),c in sorted(count.items())],
            'relaxed_conflict_profiles_for_one_two_three_shifts':sizes}
    if bad:result['three_shift_example']=bad[0]
    return result

from itertools import product
def sgn(c):
    x,y=c
    if not x and not y:return 0
    l=1000*x+317*y;r=1000*x+318*y
    assert l*r>0
    return 1 if l>0 else -1
def rows():
    for P,D,A,B,I,J,T in product(range(2),repeat=7):
        if P+D>1 or T>min(B,I) or (P and (A or I)) or (D and A):continue
        f=(1-P-D,P+D-A-B) if P+D+A+B else (0,0)
        if sgn(f)<0:continue
        kh=I+J-T;ka=B-T
        y=(f[0]+P+ka,f[1]-P-ka+kh)
        g=(1-y[0],-y[1]) if y!=(0,0) else (0,0)
        if sgn(g)<0 or sgn((g[0],g[1]-1))>=0:continue
        yield P,D,A,B,I,J,T,f,kh,ka,g

def five():
    # 317/1000<h<318/1000; all comparisons here are strict or identically 0.
    assert 682**3+682*10**6<10**9<683**3+683*10**6
    assert 2*318<682 and 3*318<1000 and 3*317>683
    assert 682*(1_000+2*317)>10**6 and 682*(1_000+682)>10**6
    assert 682**2>318000 and 10**6-2*682*317<682000
    hist=Counter()
    for P,D,A,B,I,J,T,f,kh,ka,g in rows():
        if f==(0,0) and not D:
            assert (P,D,A,B,kh,ka,g)==(0,0,0,0,0,0,(0,0))
            typ='empty'
        elif f==(1,-1):
            assert (P,D,A+B,kh,ka,g)==(0,0,1,1,0,(0,0))
            typ='a'
        elif f==(0,1) and P:
            assert (D,A+B,kh,ka,g)==(0,0,0,0,(0,0))
            typ='hP'
        elif f==(0,1) and D:
            assert (P,A+B,kh,ka,g)==(0,0,2,0,(1,-3))
            typ='hD'
        else:
            assert (f,P,D,A,B,kh-ka,g)==((0,0),0,1,0,1,0,(0,0))
            typ='zeroD'
        hist[typ]+=1
    assert len(hist)==5
    # Active rows are bounded by the two distinct indicators P,D and
    # at most one non-indicator a row. F and K can use diagonal cells.
    out=[]
    for pr,dr,ar in product((0,1),(0,1,2,3),(0,1)):
        fh=pr+(dr==1)
        # a^2<=sum f<1-ah; among 0,h,2h,a,a+h,a+2h only 2h,a.
        if (ar,fh) not in [(0,2),(1,0)]:continue
        labels=['A']*ar+['P']*pr+['D'+str(dr)]*int(bool(dr))
        n=len(labels)
        # D2 = Fh and K empty; D3 = Fh and Ka,Kh.
        deg={'A':(1,1,0),'P':(0,0,0),'D1':(0,2,0),'D2':(1,0,0),'D3':(1,1,1)}
        for picks in product(range(4),repeat=n*(n+1)//2):
            # states zero, Fh, Kh, Fh with Ka
            opts=[(0,0,0),(1,0,0),(0,1,0),(1,0,1)]
            tot=[[0,0,0] for _ in range(n)]
            ix=0
            for i in range(n):
                for j in range(i,n):
                    v=opts[picks[ix]];ix+=1
                    for r in {i,j}:tot[r]=plus(tot[r],v)
            if all(tuple(tot[i])==deg[labels[i]] for i in range(n)):
                assert ar==1 and dr in (2,3)
                out.append([labels,picks])
    assert out
    return {'indicator_assignments':128,'profiles':dict(hist),'local_symmetric_before_last_rows':out}

def windows():
    c=Counter();old=None
    for r,d in product(range(1,12),range(1,18)):
        b=2*r;e=b+d;S=e+d;lam=d-r
        for u in (S+1,S+4,S+e-1,S+e,2*S,2*S+b+1,4*S):
            for eta in sorted({-d-1,-1,0,1,u-S-1,e-1,min(e,u-S),e}):
                p=2*u+d+eta;q=p+r
                if p<max(u+d,S+e):continue
                i=p+e;n=p-d;m=p-e
                if eta>=min(e,u-S):
                    if eta==min(e,u-S):
                        assert i>=3*u or p-S>=2*u
                        c['endpoint_outside_H']+=1
                    continue
                assert i<3*u and n-2*u<e and p-S<2*u
                assert i-b-2*u<min(S+d,u)
                c['H']+=1
                if i-b-2*u>=2*d:c['long_extra_2d_coordinate']+=1
                if d<r:continue
                A=i+lam;N=p-r;nu=N-2*u
                assert A-S==N and A-2*u==S+nu<2*S
                assert A-u<p and A-u<3*u and N-u<2*u and N<p
                assert A-b==q+2*lam==p+d+lam
                assert q+N-2*S==2*p-2*S and q+S+N-2*S==2*p-S
                assert q+N-S-u==2*p-S-u and q+N-u==2*p-u
                assert q+S+N-3*S==2*p-2*S
                assert p+d-u<2*u and p+d-u+u-S<p
                if N>=2*u:c['overlap']+=1
                if A-b>=2*u+S:
                    c['obsolete_bound_fails']+=1
                    if d>3*r and u>2*S+b and eta<0 and old is None:
                        old=dict(r=r,d=d,p=p,u=u,A_minus_b=A-b,old=2*u+S)
                if A-b>=3*u:c['also_at_least_3u']+=1
                if u-S<=nu:
                    assert u<2*S and u+nu-S<u
                    c['second_order_window']+=1
            if u<2*S:
                for v in range(u+1,2*u):
                    X=u+v-S
                    assert X<3*u and X-u-v<0 and X-2*u==v-u-S<S
                    c['two_unit_interval']+=1
        for u in (2*S+1,2*S+4,3*S-1,3*S,3*S+d,4*S):
            cap=min(S+d,u-S)
            for theta in {0,d-1,d,S-1,S,cap-1,cap}:
                q=2*u-2*d+theta;p=q-r
                if theta>=cap:
                    if theta==cap:
                        assert theta>=S+d or S+theta>=u
                        c['table_endpoint']+=1
                    continue
                Q=q+d
                assert 2*Q==2*p+S and S+theta<u
                assert theta-d<S and theta-2*d<e
                for t in (u,u+1,u+max(0,theta-d)):
                    nn=Q-t;j=nn-2*S
                    assert j+S<u and j+d<u and nn-e-u<d
                    assert Q+j+S==2*p-t
                    assert 2*Q+j-S-d==2*p+j-d and 2*Q+j-d==2*p+j+S-d
                    assert j-d-b==j-S+d and j+S-d-b==j+d
                    if nn>=u:
                        ell=u; z=nn-d-ell
                        assert S+nn-ell==S+z+d and S+nn-ell-d==S+z
                    c['long_table_slots']+=1
    assert old and c['also_at_least_3u'] and c['second_order_window']
    return {'counts':dict(c),'obsolete_strict_bound_counterexample':old}

def controls():
    # A literal truncated quotient showing why the cutoff at 3u matters.
    r,d,u,p=1,5,16,41
    b=2*r;e=b+d;S=e+d;D=2*p+r+S;N=3*u+1
    Z=mask(N,[0,4,8]); U=mask(N,[0,u,D-u,D])
    L=div(mul(mask(N,[0,S,2*S]),Z),U)
    assert all(x>=0 for x in L[:3*u]) and L[3*u]==-1
    assert L[p]-L[p-b]==0 and L[p+e]-L[p+e-b]==-1
    assert L[2*u]==1 and L[p-d]==0 and Z[p-d-2*S]==0
    # A genuine positive k shift in the relaxed long-end square identity:
    # k=2e+2S; Q^2 has no S+2d coefficient.
    Z0=mask(N,[0,2*e]); Q0=mask(N,[0,d,S]);R=mask(N,[0,S,2*S])
    k=2*e+2*S
    T=mul(R,Z0)
    assert T[k]-T[k-b]==1 and mul(mul(Q0,Q0),Z0)[k-b]==0
    # Dropping the cubic coefficient of R/(1+X^S) would admit x=S.
    U=mask(N,[0,S,3*S]);L0=div(R,U)
    assert L0[3*S]==-2 and L0[3*S-b]>=0
    grids=Counter()
    for r,d in product(range(1,29),repeat=2):
        b=2*r;e=b+d;S=e+d
        for eps in (0,1):
            for x in range(1,S+2):
                refuse=[r,d,e,r+d,S-r,b]
                if eps:refuse.extend([2*d,S])
                if all(z%x for z in refuse):
                    assert x>=4+eps
                    grids['arithmetic_only_'+str(eps)]+=1
    return {'gap_controls':dict(grids),
            'formal_only_not_a_factorization':{'r':1,'d':5,'u':16,'p':41,'Z':[0,4,8],
             'L_nonzero':[[i,x] for i,x in enumerate(L) if x],'W_p':0,'W_p_plus_e':-1},
            'local_long_square_only':{'Z':[0,14],'k':k,'square':0,'W':1},
            'U_S_one_cubic_correction_at_3S':L0[36]}


def strict_block():
    # Integer recurrence for the long end. J_j=Z_j-J_(j-S);
    # c_j is represented by -[a]c_j in {-1,0,1}.
    # Phase 1: the actual row at 2p+s, s=t+2S, forces J_(t-b)=1.
    # At t+2d, J= -1; hence Z_(t+3d)=0. Phase 2 tests c_(t+3d)
    # only if J=1. Do not convert J=-1 there.
    counts=Counter()
    for Jmb, Jme, J3, Jmbd, Zmb, Jm2e, ZmbdmS in product(
            (-1,0,1),(-1,0,1),(-1,0,1),(-1,0,1),(0,1),(-1,0,1),(0,1)):
        if Jmb < 1:continue
        counts['row1']+=1
        if 1+Jme>J3 or J3+Jmbd!=0:continue
        if J3==1:
            assert Jmbd==-1
            counts['overfull_at_2Q_plus_t_plus_2d']+=1
            continue
        assert J3==0 and Jme==-1 and Jmbd==0
        if Jmb+Jm2e!=Zmb:continue
        if not Zmb:
            assert Jm2e==-1
            counts['overfull_at_2Q_plus_t_minus_e']+=1
            continue
        if ZmbdmS:continue # e separation
        assert Jmbd+ZmbdmS<1
        counts['last_G_contradiction']+=1
    assert len(counts)==4
    # If Z_i=0,J_i=1 then two neighboring J add to zero.
    # The a,h pair overfills the row. G bounds close the rest.
    end=Counter()
    for A,B,C,D in product((-1,0,1),repeat=4):
        if A+B:continue
        if A:
            assert A*B==-1
            end['overfull']+=1
        elif C<=A and D<=B and C+D in (0,1):
            assert C==D==0
            end['both_zero']+=1
    return {'strict':dict(counts),'far':dict(end)}

def ap_check():
    stats=Counter()
    # Every binary prefix of width S on a short grid. Keep the restrictions
    # required by the residue argument only. Count (word,x) with that input.
    for r,d in product(range(1,4),repeat=2):
        S=2*(r+d); forbidden={d,2*r+d,r,r+d,S-r}
        for code in range(1,1<<S,2):
            if any(code & (code>>w) for w in forbidden):continue
            for x in range(1,S+1):
                if ((code<<x)&((1<<S)-1)) & ~code:continue
                stats['words_and_shifts']+=1
                occupied={i%x for i in range(S) if code>>i & 1}
                assert not occupied & {w%x for w in forbidden}
                if x==4 and 2*r%x:
                    assert occupied=={0} and (r-d)%4==0
                    stats['mod_four']=stats['mod_four']+1
    # Check the 2S+j coordinate test for the S-unit branch. Exhaust local
    # pairs of bits rather than relying on an actual candidate.
    for r,d,x in product(range(1,6),range(1,7),range(1,8)):
        b=2*r;e=b+d;S=e+d;u=2*S+x;size=4*S+1
        U=mask(size,[0,S,u,u+2])
        P=mask(size,[0,e,S]);R=mask(size,[0,S,2*S])
        for j in range(b):
            Z=mask(size,[0,j,2*S+j])
            if any(get(Z,2*S+j-w) for w in (u,u+2)):continue
            Y=div(mul(P,div(mul(P,Z),U)),U)
            L=div(mul(R,Z),U)
            assert Y[2*S+j]==Z[2*S+j]+2*Z[d+j]+Z[2*d+j]
            assert L[3*S+j]==-1-sum(get(Z,3*S+j-w) for w in (u,u+2))
            stats['S_unit_test']+=1
    return dict(stats)

def second_order():
    c=Counter()
    # Position parameters satisfying the antecedents of the shifted proof.
    for r,d in product(range(1,10),range(1,16)):
        b=2*r;e=b+d;S=e+d
        for g in range(1,S):
            u=S+g
            for eta in range(0,e):
                p=2*u+d+eta
                if eta>=g:continue
                for xi in {eta,eta+d-r}:
                    N=2*u+xi;A=N+S
                    if xi<0 or N>=p:continue
                    assert N<3*u and A-u<3*u
                    # For the case N-t-s >= g and t,s >= u,
                    # a later unit >= 2S is too late.
                    if xi>=g:
                        assert N-u-2*S<g
                        assert N-S-u==g+xi<u
                        assert N-3*S==xi+2*g-S
                        c['quadratic_correction']+=1
                        m=p-e
                        assert m-S<2*u and u+m-2*S<p
                        assert m+S-u<2*u and m<p
                    else:c['direct_window']+=1
    return dict(c)

def main():
    obj={'method':'integer arithmetic and finite local checks only',
         'formal':formal(),'six_slots':six(),
         'tables':five(),'bounds':windows(),'controls':controls()}
    obj.update(block=strict_block(),progressions=ap_check(),second_order=second_order())
    data=(json.dumps(obj,indent=2,sort_keys=True)+'\n').encode('ascii')
    ref=BASE/'r53.json'
    if ref.exists():
        assert ref.read_bytes()==data,'replay differs from stored evidence'
        print('R53 replay OK',sha256(data).hexdigest())
    else:
        print(data.decode('ascii'),end='')
if __name__=='__main__':
    main()
