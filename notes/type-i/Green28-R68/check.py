"""Integer controls for R68. Relaxed words retain necessary, not sufficient, constraints."""
from itertools import product, combinations
from collections import Counter
import json

# Bits at the offsets 0, e, S, 2e, M, 2S. Return the three T bits and G.
def read(v):
 z,a,b,c,d,e=[(v>>i)&1 for i in range(6)]
 return (z+a+b,a+c+d,b+d+e),z+b+e
def opt(n):
 return [v for v in range(1<<n) if max(read(v)[0])<2]
def solve(tag, use_empty=True):
 # node 0..3 means z,J,K,mu, 4,5 mean w,u+w. tag 0: absent, 1: w>=0, 2: w<0
 a0=opt(1);a1=opt(5);a2=opt(6)
 kids=[[],[0],[1,4],[2,5],[],[4]]
 paths=[0,4,1,5,2,3]
 terms=[]
 def go(w,H,Y,L):
    if len(L)==6:
        terms.append(tuple(w[i] for i in paths))
        return
    i=paths[len(L)]
    choices=[a0,a1,a2,a2,a0 if tag==1 else [0],a1 if tag else [0]][i]
    for v in choices:
        if any(v&w[t] for t in kids[i]):continue
        if i==1 and v&w[4]:continue # i1-i4 = u+g = v-u
        if i==2 and v&w[5]:continue # also v-u
        if i==1 and w[0] and not v&4:continue
        if i==5 and w[4] and not v&4:continue
        t,g=read(v)
        h=tuple(m-sum(H[c][n] for c in kids[i]) for n,m in enumerate(t))
        l=g-sum(L[c] for c in kids[i])
        y=sum(h)-sum(Y[c] for c in kids[i])
        if (l<0)!=(i==3):continue
        if use_empty and i in (2,3,5) and y:continue
        if use_empty and i==3 and any(h):continue
        if i==3 and l!=-1:continue
        go(w|{i:v},H|{i:h},Y|{i:y},L|{i:l})
 go({},{},{},{})
 return terms

def cube(p):
    return Counter(map(sum,product(p,repeat=3)))


def narrow(limit):
    count=Counter()
    witnesses={}
    for r,d in product(range(1,limit+1), repeat=2):
        b,e,S=2*r,2*r+d,2*r+2*d
        P,Q=(0,e,S),(0,d,S)
        pos,neg=cube(P),cube(Q)
        for x in range(r+d+1,e+1):
            u=S+x
            for z in range(e-x+1):
                count['indices']+=1
                assert 2*x+z<u and z<r and z<x and S+z<u
                if not z or x+z==e:
                    count['edge_exclusions']+=1
                    continue
                assert u+2*e+z < 3*u+z and u+b+z<2*u and 2*u+b+z<3*u
                if z>=2*d:
                    count['z_at_least_2d']+=1
                for sig,k in enumerate((z,x+z)):
                    I=2*e+k
                    assert I-u==b+k-x and I<2*u and I-u-3*r<0
                    assert 2*(3*u+z)+b-S-k+sig-(5*u+b)==(x+z if sig==0 else z+1)
                    hit={0,x,z,x+z,2*x+z,b+k}
                    off={z-2*d,x+z-2*d,b+z-x,2*x,b,b+x}
                    if sig:off.update([b+z,z-d])
                    gaps={d,e,S,r,r+d,S-r,u}
                    if hit&off or any(abs(i-j) in gaps for i,j in combinations(hit,2)):
                        count['prior_clash']+=1
                        continue
                    def mark(i):
                        if i in hit:return 1
                        assert i<0 or i in off or any(abs(t-i) in gaps for t in hit),(r,d,x,z,k,i)
                        return 0
                    def tri(poly,i):
                        return sum(n*mark(i-t) for t,n in poly.items())
                    p3=[tri(pos,I-t) for t in (0,u)]
                    q3=[tri(neg,I-3*r-t) for t in (0,u)]
                    assert p3==[6,0] and q3==[0,0]
                    def occ(i):
                        if i<0:return 0
                        if i in {I,b+k,S+k,k}:
                            assert any(i-t in hit for t in P)
                            return 1
                        assert i<u,(i,u)
                        return sum(mark(i-t) for t in P)
                    hk=[sum(occ(I-t-j*S)-occ(I-t-j*S-b) for j in range(3)) for t in (0,u)]
                    assert hk==[0,-sig]
                    delta=hk[0]-hk[1]+p3[0]-p3[1]-q3[0]+q3[1]
                    assert delta==6+sig
                    count['delta_'+str(delta)]+=1
                    if k>=2*d:
                        count['cross_2d']+=1
                        witnesses.setdefault('nonnegative_last_index',[r,d,x,z,k,I-2*S])
                    if sig:
                        witnesses.setdefault('true_vs_omit_u',[r,d,x,z,delta,delta+hk[1]])
    assert count['cross_2d'] and count['delta_6'] and count['delta_7']
    return dict(counts=dict(sorted(count.items())),controls=witnesses)


def hand_table():
    # Independent coarse interval proof of the two paper bounds.
    D,lo=100000,68232
    assert lo**3+D*D*lo<D**3<(lo+1)**3+D*D*(lo+1)
    def val(n):
        c=-(lo*n//D)
        return (c*D+min(n*lo,n*(lo+1)),c*D+max(n*lo,n*(lo+1)))
    def limits(a):
        return (4*a*a-2*D*a,D*D-2*D*a+2*a*a)
    l0,r0=limits(lo)
    l1,r1=limits(lo+1)
    good=[]
    for t in product(range(-6,7),range(-4,4),(0,-1,2)):
        col=list(map(val,t))
        assert all(0<=l<=r<D for l,r in col)
        l,h=[sum(row)*D for row in zip(*col)]
        if h<l0 or l>r1:continue
        assert l1<l<=h<r0
        good.append(t)
    assert good==[(-4,-4,0),(6,3,2)]
    return good


def large(limit):
    count=Counter()
    witness={}
    for r in range(1,limit+1):
        for d in range(r+1,limit+3):
            b,e,S=2*r,2*r+d,2*r+2*d
            lam=d-r
            if lam==1:
                force={0}
                for k in range(d):
                    if k in force:force.add(k+lam)
                assert d in force
                count['lambda_one']+=1
                continue
            P,Q=(0,e,S),(0,d,S)
            for t in range(d):
                u=2*S+t
                for theta in range(d-t):
                    if t and theta>=r:continue
                    p=2*u+S+theta
                    n,m,N=p-d,p-e,p-r
                    k=m-u-S
                    a0=S-r
                    assert p<3*u and u>=2*S and 2*S+u<=p
                    assert e+theta==n-2*u<S and m-u-S==S+d+t+theta<2*S
                    assert n-u<2*u and n-u<u+2*S
                    assert n-(u+2*S)<S and m-(u+2*S)<S
                    assert k-S<2*d and 2*e+k-S==n-u-S and N-u-S-k==r+d
                    assert a0-b==d+lam and a0-3*r==2*lam
                    assert N-(u+2*S)<u and (not t or N-2*u<S)
                    assert 2*p-S-u-p-e==k and p-S-u-(u+2*S)<0
                    assert u+theta-2*S==t+theta<d and S+e+t+theta-b==k
                    assert u+theta-S==k-d and p-S-2*u==theta
                    if t==0 and theta>=r:
                        count['endpoint_needs_separate_argument']+=1
                        witness.setdefault('nu_not_below_S',[r,d,t,theta,N-2*u,S])
                    count['wider_range']+=1
                    if 2*t+theta<=r+1:count['global_contradiction_range']+=1
                    marks={0,lam,2*lam}
                    banned={d,e,S,r,r+d,S-r}
                    if any(abs(i-j) in banned for i,j in combinations(marks,2)):continue
                    def mark(i):
                        if i in marks:return 1
                        assert i<0 or any(abs(i-j) in banned for j in marks)
                        return 0
                    corr=[sum(mark(a0-t0) for t0 in P),sum(mark(a0-b-t0) for t0 in P),
                          sum(mark(a0-sum(v)) for v in product(P,repeat=3)),
                          sum(mark(a0-3*r-sum(v)) for v in product(Q,repeat=3))]
                    assert corr==[1,0,3,1]
                    count['entrance_replayed']+=1
            assert all(t==0 or theta<r for t in range(r+2) for theta in range(r+2)
                       if 2*t+theta<=r+1)
    assert witness and count['entrance_replayed']
    return dict(counts=dict(sorted(count.items())),controls=witness)


if __name__=='__main__':
    words=[solve(t) for t in range(3)]
    assert words==[[(1,0,4,0,32,0)]]*3
    relaxed=[len(solve(t,False)) for t in range(3)]
    assert all(n>1 for n in relaxed)
    print(json.dumps(dict(abstract_grid=hand_table(),six_words=words,drop_empty_row=relaxed,
                          limit=18,narrow=narrow(18),large=large(18)),indent=2))
