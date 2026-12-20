"""Integer controls for R70. Relaxed words retain necessary, not sufficient, constraints."""
from itertools import product, combinations
from collections import Counter
import json

# Bits at the offsets 0, e, S, 2e, M, 2S. Return the three T bits and G.
def read(v):
 z,a,b,c,d,e=[(v>>i)&1 for i in range(6)]
 return (z+a+b,a+c+d,b+d+e),z+b+e
def opt(n):
 return [v for v in range(1<<n) if max(read(v)[0])<2]
def solve(tag, check_early=True):
 # node 0..3 means z,J,K,mu, 4,5 mean w,u+w. tag 0: absent, 1: w>=0, 2: w<0
 a0=opt(6);a1=opt(6);a2=opt(6)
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
        if check_early and i in (0,4) and sum(t)==1 and not v&1:continue
        h=tuple(m-sum(H[c][n] for c in kids[i]) for n,m in enumerate(t))
        l=g-sum(L[c] for c in kids[i])
        y=sum(h)-sum(Y[c] for c in kids[i])
        if (l<0)!=(i==3):continue
        if i in (2,3,5) and y:continue
        if i==3 and any(h):continue
        if i==3 and l!=-1:continue
        go(w|{i:v},H|{i:h},Y|{i:y},L|{i:l})
 go({},{},{},{})
 return terms

def transfer(keep):
    # An empty row at 2u+t; other positive units beyond u read zero F.
    # Array indices below are t, u+t, 2u+t. Take F_t>=1 since Z_t=1.
    fail=[]
    opts=opt(6)
    for a in opts:
        if not a&1:continue
        ta,ga=read(a)
        for c in opts:
            if a&c:continue
            tc,gc=read(c)
            if gc!=ga or sum(tc)!=2*sum(ta):continue
            for k in opts:
                if k&c:continue
                tk,gk=read(k)
                if gk:continue
                if keep and any(x-y+z for x,y,z in zip(tk,tc,ta)):continue
                fail.append([a,c,k])
    return fail


def ranges(n):
    counts=Counter()
    controls={}
    for r,d in product(range(1,n+1),repeat=2):
        S=2*r+2*d; b=2*r; e=b+d
        for x in range(1,S):
            u=S+x
            for j in range(u-b):
                t=j+b
                assert t<u and j<S+x-b
                assert u+t-2*e==x+j and u+S+t<3*u
                assert S+t<2*u and t-x<S
                assert x+j<2*u and x+j-u==j-S<x
                assert u+j-2*d-b==x+j
                assert u+S+t-S==u+t and u+S+t-2*S==x+t
                assert 2*u+t<3*u
                counts['steps']+=1
                if t>=S:counts['t_reaches_S']+=1
                if j>=S:counts['j_reaches_S']+=1
                if t>=e+S:
                    counts['t_reaches_e_plus_S']+=1
                    if not controls and x>=6:
                        controls['possible_extra_bit']=[r,d,x,j,t,t-e-S]
                if j>=2*e:counts['j_reaches_2e']+=1
    assert all(v>0 for v in counts.values()) and len(counts)==5
    return dict(counts=counts,controls=controls)


if __name__=='__main__':
    result=[solve(t) for t in range(3)]
    relaxed=[solve(t,False) for t in range(3)]
    assert result==[[(1,0,4,0,32,0)]]*3
    assert [len(x) for x in relaxed]==[4]*3
    assert not transfer(True) and transfer(False)
    assert read(17)==((1,1,1),1)
    print(json.dumps(dict(words=result,drop_early_nonempty=relaxed[0],
                          step_failures=transfer(True),drop_h_vector=transfer(False),
                          extra_bit=read(17),range_limit=15,ranges=ranges(15)),indent=2))
