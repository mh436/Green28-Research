"""R80. Exact finite controls for symbolic expansions and implications."""
from collections import Counter
from itertools import product
from random import Random
import json

def get(a,k):
    return a[k] if 0<=k<len(a) else 0

def prod(a,terms):
    return [sum(get(a,k-i) for i in terms) for k in range(len(a))]

def divide(a,terms):
    result=[]
    for n,c in enumerate(a):
        result.append(c-sum(get(result,n-i) for i in terms if i))
    return result

def series():
    # Formal identities include inputs not satisfying positivity.
    rand=Random(78080)
    n=Counter()
    for r,d in product(range(1,6),range(1,10)):
        b=2*r
        e=b+d
        S=e+d
        for w in range(1,S):
            for t in sorted({0,w//2,w-1}):
                u,v=3*S+w,4*S+t
                terms=[0,S,u,v]
                # deliberately add a forbidden fifth unit at the last tested spot
                terms.append(5*S+w-1)
                Z=[rand.getrandbits(1) for _ in range(5*S+w+1)]
                for l in (0,w-1):Z[l]=1
                G=prod(Z,(0,S,2*S))
                L=divide(G,terms)
                P=(0,e,S)
                Y=divide(divide(prod(prod(Z,P),P),terms),terms)
                W=prod(Z,terms[2:])
                for i in range(w):
                    j=5*S+i
                    assert L[j]+L[j-S]==G[j]-W[j]
                    assert L[j-S]==(Z[4*S+i]+Z[2*S+i]-Z[S+i]+Z[i]
                                      -Z[S+i-w]-get(Z,i-t))
                    assert Y[3*S+i]==(Z[3*S+i]+2*Z[2*S+d+i]+Z[2*S+i-b]
                                        -2*Z[S+d+i]-2*Z[S+i-b]+2*Z[d+i]
                                        +3*get(Z,i-b)-2*get(Z,i-e))
                    n['short_positions']+=1
                    n['v_enters']+=int(i>=t)
                    n['third_shift']+=int(i>=e)
                assert L[5*S+w]+L[4*S+w]==G[5*S+w]-W[5*S+w]-1
                n['extra_at_equal']+=1
    # Independent check of the conditional cancellation test.
    for X,H,J,N,P,F,I,T in product(range(2),repeat=8):
        if not (J or I):continue
        if J and (N or P):continue
        if I and (P or T):continue
        y=X+2*H+J-2*N-2*P+2*F+3*I-2*T
        n['short_patterns']+=1
        if y==0:
            assert X==J==T==1
            n['cancellation']+=1
            # Z_(4S+i), Z_(2S+i), Z_i vanish, so L_(n-S)<=0.
            for B,C,D,hit in product(range(2),repeat=4):
                prev=-B-C-D
                assert X-hit-prev>=0
    return n

def sumv(*vs):
    return tuple(map(sum,zip(*vs)))

def weights():
    # basis 1,h. Every number below is exact, not a decimal grid.
    zero,one,h,a=(0,0),(1,0),(0,1),(1,-1)
    basic=(zero,one,h,a)
    assert 2**3+2*3**2<3**3 and 7**3+7*10**2>10**3
    def inside(v):
        i,j=v
        # h in (3/10,1/3). All queried comparisons decided by this bracket.
        if j==0:return 0<=i<=1
        lo,hi=sorted([30*i+9*j,30*i+10*j])
        if lo>=0 and hi<=30:return True
        assert hi<=0 or lo>=30,(i,j)
        return False
    def fill(with_extra):
        out=set()
        for prev,z,hits,small in product(basic,range(2),range(with_extra+1),range(2)):
            i,j=sumv(prev,(z,hits),(small,-small))
            if not i and not j:out.add(zero)
            c=1-i,-j
            if inside(c):out.add(c)
        return out
    assert fill(0)==set(basic)
    assert fill(1)==set(basic)|{(1,-2)}
    ok=[]
    for N,C,late,small in product((2,3),sorted(fill(1)),basic,(zero,a)):
        if sumv(C,late,small)==(0,N):ok.append([N,C,late,small])
    assert ok==[[2,h,h,zero]]
    for C,count,hot in product(basic,range(4),(zero,a)):
        if sumv(C,(0,count),hot)==a:assert count==0
    # Check the two doors on v-S even if -z=-d.
    doors=[]
    for count,c,C,trigger in product(range(2),basic,(zero,h),(zero,a)):
        if sumv(c,C,trigger)==(0,1+count):
            assert trigger==zero and (c==h or C==h)
            doors.append([count,c,C])
    assert len(doors)==3
    return dict(extra=sorted(fill(1)),simultaneous=ok,doors=doors)

def boundaries():
    n=Counter()
    witness=None
    for r,d in product(range(1,9),range(1,14)):
        b=2*r
        e=b+d
        S=e+d
        for w in range(1,S):
            x=S+w
            u=2*S+x
            p=4*S+2*x+S//2
            q=p+r
            assert u+2*S+2*d<q
            for t in range(w):
                z=w-t
                v=4*S+t
                assert v-u==S-z and 0<=t<w
                n['parameters']+=1
                for k in range(t+1):
                    i=z+k
                    m=x+k
                    j=u+S+k
                    assert i<S and k+d<x and k<v-u
                    assert j+d-v==i+d and j+d-(u+2*S)==k-e
                    assert j+2*d-(u+2*S)==k-b<2*d
                    assert u+k+2*d-v==i-b<2*d
                    assert u+k+d-v==i-e<d
                    assert m+2*d<u and m<3*S
                    assert j-b-2*S==m+2*d
                    assert j-b-v==i-b and j-b-u<2*S
                    assert m+2*d-(i-b)==v-2*S
                    assert 2*p+u+k-(q)==q+d+S+m+d
                    n['k_rows']+=1
                    if k>=e:n['tail_at_or_after']+=1
                    nu=m+d-3*S
                    if nu<0:continue
                    l=i-b
                    assert 0<=nu<k and e<w and z<d
                    assert 0<=l<2*d and l+z-e<2*d
                    assert x+l<3*S and (m+2*d)-(x+l)==v-u
                    assert x+l-2*S==nu+z+d
                    n['signed_third']+=1
                    if l>t:
                        n['beyond_t']+=1
                        if witness is None and r!=d and k<t:
                            witness=dict(r=r,d=d,w=w,t=t,k=k,other=l,nu=nu)
    assert witness is not None
    return dict(counts=n,index_only=witness)

def remote():
    n=Counter()
    for r,d in product(range(1,6),range(1,8)):
        b=2*r
        e=b+d
        S=e+d
        for x in [2*S,2*S+1,7*S+2,127*S+9]:
            u=2*S+x
            for k in range(e):
                m=x+k
                assert m-e+2*S==u+k-e<u
                assert m-e+S+d==m+2*d
                for tau in range(1,S+d+k+2):
                    l=S+d+k-tau
                    assert l<2*S
                    assert d+k-tau<S and 2*d+k-tau<S+d
                    assert k-b-tau<d
                    if l>=0:assert l+2*S<u
                    n['supplier_slots']+=1
            assert x+e-e+2*S==u
            n['non_strict_next']+=1
    return n

def controls():
    # A signed tail is possible in a local mask. The coefficient is not truncated.
    b,d=4,7
    e=b+d
    S=e+d
    w,t,k=17,16,15
    x=S+w
    m=x+k
    nu=m+d-3*S
    assert nu>=0
    Z={nu,m,m+2*d}
    assert all(abs(i-j) not in {d,e,S} for i in Z for j in Z)
    J=lambda j,N:sum((-1)**a for a in range(N) if j-a*S in Z)
    assert J(m,3)==1 and J(m+d,4)==-1 and J(m+d,3)==0
    # Local (8) can loop. It doesn't imply that the first successor serves.
    r,d=4,9
    e=2*r+d
    S=e+d
    x=2*S
    u=2*S+x
    tau=[S-5,S]
    Z={0,S+2*d}
    units=[0,S,u]+[u+l for l in tau]
    assert not any(abs(i-j)==abs(s-t) for i in Z for j in Z if i!=j
                   for s in units for t in units)
    assert [k for k in range(e) if k in Z]==[0]
    assert J(x,3)==1
    assert [S-l in Z for l in tau]==[False,True]
    assert not any(a-l in Z for l in tau for a in (S+d,d))
    return dict(fold=dict(b=b,d=7,w=w,t=t,k=k,nu=nu,marks=sorted({nu,m,m+14})),
                relaxed_only=dict(r=r,d=d,x=x,units=units,marks=sorted(Z),loop=0))

def global_bound():
    # Enumerate the 26 size triples, then branch independently over both shifts.
    triples=0
    stage={}
    for r,d,j in product(range(1,17),repeat=3):
        if d<=r or 2*r+d+4*j>=17:continue
        triples+=1
        S=2*(r+d)
        e=2*r+d
        g=2*S+j
        banned={r,d,e,S,r+d,S-r,S+r}
        def good(z):
            assert all(0<=i<2*S for i in z)
            return (g-e not in z and
                    all(abs(i-k) not in banned for i in z for k in z))
        def move(z,k):
            assert k<g and k in z
            for i in (k+j,k+S+j):
                if good(z|{i}):yield z|{i}
        seq=list(move({0,d-r,2*e},0))
        if not seq:continue
        stage[f'{r},{d},{j}']=[sorted(s) for s in seq]
        if j==2*r:continue
        seq=[v for z in seq for v in move(z,d-r)]
        if seq:seq=[v for z in seq for v in move(z,d-r+j)]
        assert not seq
    assert triples==26 and len(stage)==4
    return dict(triples=triples,passed_first=stage,remaining=0)

if __name__=='__main__':
    print(json.dumps(dict(short=series(),weights=weights(),cross=boundaries(),
                          far=remote(),controls=controls(),overall=global_bound()),sort_keys=True,indent=2))
