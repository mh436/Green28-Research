"""Index bounds, signed truncated convolution and linear-coordinate checks."""
from collections import Counter
from itertools import product
import json

def ranges():
    c=Counter()
    for r,d in product(range(1,12),repeat=2):
        if r==d: continue
        b=2*r
        e=b+d
        S=e+d
        for x in (2*S,2*S+1,4*S+d):
            u=2*S+x
            for off in range(d):
                s=u+off
                t=s-2*S
                z=s-e
                assert z==t+S+d and z+d==s-b and z<u
                assert t+3*d<u and t-b+d+S==z-b<u and t+2*d+S==s-b
                assert t+d==S+t-e and t+d-b==t-b+d
                assert t-b+2*S==s-b and t-b+S+d==t+3*d
                assert t-b+d-S==t-2*e+d
                assert z-b==t+3*d
                c['blocker_boundary']+=1
                if s-b>=u:c['second_correction']+=1
            for j in range(1,S):
                upper=min(S,e+j)
                if j<d:
                    assert upper-e-j==0
                    c['slot_at_q']+=1
                for k in range(e,upper):
                    m=x+k
                    n=u+S+k
                    assert 0<=k-e<d and k-e-j<0
                    assert k-b<2*d and k-b-j<d and k-b-d==k-e
                    assert u+k-e==m-e+2*S and m-e+S+d==m+2*d
                    assert m+2*d<u and k+2*S+d<u
                    assert 2*S+k-b==S+2*d+k
                    assert S+m+2*d-u==k-b
                    assert n-b-(u+j)==2*d+k-j
                    assert n-b-2*S==m+2*d
                    assert S+m+d==u+k-b-d
                    assert u+2*S+2*d<2*u+e
                    # Largest arguments occur at the first possible successor.
                    assert S+d+k-j<2*S and d+k-j<S
                    assert 2*d+k-j<S+d and S+k-j<2*S
                    c['new_offsets']+=1
                    if k-b>=e:c['previous_also_new']+=1
                    if k>e:c['not_forbidden_e']+=1
                    if k>e and k-b>=d:c['u_slot_beyond_d']+=1
    return c

def maps():
    c=Counter()
    for r,d in product(range(1,8),repeat=2):
        if r==d:continue
        b=2*r
        S=b+2*d
        for x in (2*S,3*S+1):
            u=2*S+x
            for j in (1,d,S-1):
                end=u+2*S
                E=sorted(set([u,u+j,u+d+1,u+S+1]))
                # No admissibility assumption on test masks.
                Z=[int((n*7+r*d+j)%17<6) for n in range(end)]
                def at(a,i): return a[i] if i>=0 else 0
                L=[];J=[];G=[]
                for i in range(end):
                    J.append(Z[i]-at(J,i-S))
                    G.append(Z[i]+at(Z,i-S)+at(Z,i-2*S))
                    L.append(G[i]-at(L,i-S)-sum(at(L,i-w) for w in E))
                    ez=sum(at(Z,i-w) for w in E)
                    if i<u+S:
                        assert L[i]==Z[i]+at(J,i-2*S)-ez
                        if u<=i<u+d:c['signed_boundary']+=1
                    else:
                        assert L[i]+L[i-S]==G[i]-ez
                        c['paired_equations']+=1
    return c

def weights():
    # Rational coordinates in (1,h). The possible S slot is relaxed to include 1-2h.
    four=[(0,0),(1,0),(0,1),(1,-1)]
    zeroA=[(i,l,n) for i,(a,b) in enumerate(four) for l,n in product(range(2),range(4))
           if (a+l,b-l+n)==(1,-1)]
    assert zeroA==[(0,1,0),(3,0,0)]
    table=four+[(1,-2)]
    final=[(i,l,n,N) for i,(a,b) in enumerate(table) for l,n,N in product(range(2),range(2),(2,3))
           if (a+l,b-l+n)==(0,N)]
    assert final==[(2,0,1,2)]
    return dict(ordinary=zeroA,final=final)

def control():
    # Once k=e+j, the v correction can equal one even when k-e has no mark.
    r,d,j=2,7,2
    e=2*r+d
    S=e+d
    k=e+j
    assert k<S and k-e-j==0 and k-e!=0
    # A second correction may appear at s-b even though E Z at s is zero.
    u=4*S
    s=u+2*r+1
    marks={1}
    assert s<u+d and s-u not in marks and s-2*r-u in marks
    return dict(first_omitted=[r,d,j,k],separate_slot=[u,s,s-2*r])
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    print(json.dumps(dict(indices=ranges(),formal=maps(),linear=weights(),controls=control()),sort_keys=True,indent=2))
