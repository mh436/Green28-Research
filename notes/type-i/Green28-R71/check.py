"""Integer controls for R71. Relaxed words retain necessary, not sufficient, constraints."""
from itertools import product
from collections import Counter
import json

# Bits at the offsets 0, e, S, 2e, M, 2S. Return the three T bits and G.
def read(v):
 z,a,b,c,d,e=[(v>>i)&1 for i in range(6)]
 return (z+a+b,a+c+d,b+d+e),z+b+e
def opt(n):
 return [v for v in range(1<<n) if max(read(v)[0])<2]
def solve(tag, full):
 # node 0..3 means z,J,K,n, 4,5 mean w,u+w. tag 0: absent, 1: w>=0, 2: w<0
 a0=opt(1);a1=opt(6 if full else 5);a2=opt(6)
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
        t,g=read(v)
        h=tuple(m-sum(H[c][n] for c in kids[i]) for n,m in enumerate(t))
        l=g-sum(L[c] for c in kids[i])
        y=sum(h)-sum(Y[c] for c in kids[i])
        if l<0:continue
        if i in (2,3,5) and y:continue
        if i==3 and any(h):continue
        if i==3 and l!=0:continue
        go(w|{i:v},H|{i:h},Y|{i:y},L|{i:l})
 go({},{},{},{})
 return terms

def terminal():
    W=[(0,0,0,0,0,0),(1,0,12,0,34,1),(1,1,4,4,34,16),(1,0,34,0,12,1)]
    counts={}
    for full,tag in product([0,1],range(3)):
        words=solve(tag,full)
        target=[W[0],W[1]]+([W[2]] if tag==1 else [])+([W[3]] if full else [])
        assert sorted(words)==sorted(target)
        assert all(w==W[0] or w[0]==1 for w in words)
        assert full or not any(w[4]&8 for w in words)
        counts[f'{full}:{tag}']=[1+W.index(w) for w in words]
    return dict(words=W,allows_2S_at_J_and_tag=counts)

# Recompute linear-coordinate bounds, adapting R67 to a possible new height 7.
# All comparisons use integer isolation, including the two strict quadratic endpoints.
D=1<<48
lo,hi=0,D
while hi-lo>1:
    m=(lo+hi)//2
    if m**3+m*D*D<D**3:lo=m
    else:hi=m
assert lo**3+lo*D*D<D**3<hi**3+hi*D*D
def sgn(i,j,k=0):
    if i==j==k==0:return 0
    a=i*D*D+min(j*lo,j*hi)*D+min(k*lo**2,k*hi**2)
    b=i*D*D+max(j*lo,j*hi)*D+max(k*lo**2,k*hi**2)
    assert a>0 or b<0
    return 1 if a>0 else -1

def add(*V):return tuple(map(sum,zip(*V)))
O=(0,0)
A=(0,1)
H=(1,-1)
def close(weights):
    q=[O]
    for a in q:
        for b in weights:
            i,j=add(a,b)
            if sgn(i-1,j)<=0 and (i,j) not in q:q.append((i,j))
    return q
def step(X,Y,extra=(O,)):
    ret={}
    for z in product(X,Y,close(extra),(O,A)):
        i,j=add(*z)
        if sgn(i-1,j)>0:continue
        val=O if i==j==0 else (1-i,-j)
        ret.setdefault(val,[]).append(z)
    return ret
def possible(c,t):
    R=[]
    for w in product(c[1],c[2],close(t[0])):
        i,j=add(*w)
        if sgn(-i,-2-j,4)<0 and sgn(1-i,-2-j,2)>0:
            R.append(tuple(a[1] for a in w))
    return sorted(R)

def rows():
    tail={i:[O] for i in range(9)}
    for i in (2,1,0):tail[i]=step(tail[i+1],tail[i+2])
    def calculate(cut6,cut5):
        core={i:[O] for i in (8,9)}
        for i in range(7,0,-1):
            v=step(core[i+1],core[i+2],tail[i])
            if i==6 and cut6:v={p:z for p,z in v.items() if p!=A}
            if i==5 and cut5:v={p:z for p,z in v.items() if p!=(-1,2)}
            core[i]=v
        return core
    c=calculate(True,True)
    roots=possible(c,tail)
    assert roots==[(-4,-4,0),(6,3,2)]
    assert sorted(c[7])==[O,H]
    endpoints=[]
    for w in product(c[1],c[2],close(tail[0])):
        if tuple(p[1] for p in w) not in roots:continue
        i,j=add(*w)
        if not (sgn(-i,-2-j,4)<0 and sgn(1-i,-2-j,2)>0):
            endpoints.append(w)
            continue
        # second-row residue (i,j+2,-4) must be positive but below every nonzero H1
        assert sgn(i,j+2,-4)>0
        assert all(sgn(a-i,b-j-2,4)>0 for a,b in c[1] if (a,b)!=O)
    # A tail mass of one has coordinate zero too but falls outside the open window.
    assert endpoints==[((3,-4),(3,-4),(1,0))]
    assert not any(add((3,-4),*z)==(1,0)
                   for z in product(c[3],close(tail[1]),(O,A)))
    def routes(g,n):
        return sorted(tuple(v[1] for v in row) for k,opts in c[g].items()
                      if k[1]==n for row in opts)
    big=routes(1,6)
    assert big==[(-4,-2,0,0),(-4,-1,-1,0),(-4,0,-2,0)]
    assert routes(2,-4)==[(2,2,0,0)] and routes(4,2)==[(-1,-1,0,0)]
    z12={n[1] for n,opts in c[5].items() if any(z[0]==H for z in opts)}
    z11={n[1] for n,opts in c[3].items() if any(
          z[0]==(-1,2) and z[1][1] in z12 for z in opts)}
    assert z12=={0,1} and z11=={-2}
    assert tail[0][-1,2]==[(H,H,O,O)]
    assert add((-4,6),(3,-4),(2,-2),H)==(2,-1) and sgn(1,-1)>0
    omit5=calculate(True,False)
    assert any(row[0]==H and row[1]==H for row in omit5[5][-1,2])
    assert (-1,2) not in c[5]
    return dict(dyadic=[lo,hi,D],heights=[sorted(w[1] for w in c[i]) for i in range(1,8)],
           roots=roots,remaining=0,exclude_same_linear_part=endpoints,six=big,n12=sorted(z12),n11=sorted(z11),
           drop_omega_roots=possible(omit5,tail),drop_both_roots=possible(calculate(False,False),tail))

def indices(B):
    a=Counter()
    for r,d in product(range(1,B+1),repeat=2):
        b=2*r;e=b+d;S=e+d;M=S+e
        pmin=6*S+1 if d<=r+1 else 5*S+d+2
        assert min(11*S//2+2*r+2,11*S+1,6*(S+1)+1,6*S+3)>=pmin
        assert 4*(pmin-3)>=21*S
        assert 4*(2*pmin+r+S-5)>=47*S
        a['global_pairs']+=1
        for t in range(1,d+1):
            for theta in range(0,d+1-t):
                u=2*S+t; p=2*u+S+theta; j=t+theta
                assert p<3*u and theta<d
                N=p-r; k=S+d+j
                assert k==p-e-u-S and N-u-S-k==r+d
                assert 2*p-S-2*u==p+theta
                assert 2*p-S-u-p-e==k
                if j==d:
                    assert k-S-(d-r)==r+d
                    a['end_eq']+=1
                if theta>=r and d>=r+2:
                    idx=2*p-2*u+S
                    assert idx-p-e==2*e+(theta-r)+(d-r)==S+d+theta
                    assert idx-u==p+theta-t
                    assert idx-(u+2*S)<p
                    assert u+theta-t-2*S==theta
                    a['shifted_endpoint']+=1
        for x in range(1,S):
            u=S+x;k=min(b,x)
            assert S<u<2*S and 6*u+1>5*u+b+1
            for l in range(k):
                J=u+l;t=4*u+l
                assert t-b<4*u and 0<J-b<u and J-x==S+l<u
                assert l<e and S+J<2*u and u+S+J<3*u
                assert J-2*x<S and 2*u+l-2*e==x+J-b
                a['terminal']+=1
                if J>=2*S:a['J_at_or_above_2S']+=1
            if x<=S//2:continue
            assert min(r,S-x)+x-e==min(x-S//2,d)
            m=max(x-e,min(x-S//2,d,b))
            assert m>=1
            for y in range(min(r,S-x)):
                R=7*u+y;p=R-M
                assert p==6*u+x-e+y and p>5*u+b
                assert p<6*u+min(x-S//2,d)
                if p>=6*u+min(x-S//2,d,b):continue
                assert y<k and x+y<S and 2*u+x+y<3*u
                assert R-(4*u+y)==3*u and R-2*u<p
                a['high']+=1
                if p==6*u:a['at_6u']+=1
                if x+y>e:a['crossed_e']+=1
    return dict(a)

if __name__=='__main__':
    print(json.dumps(dict(terminal=terminal(),rows=rows(),limit=25,indices=indices(25)),
                     sort_keys=True,indent=2))
