"""R60. Check boundary arithmetic and the extended head identity by integer division."""
import json
from collections import Counter
from itertools import product
def coeff(a,i):
    return a[i] if 0<=i<len(a) else 0
def mask(n,pts):
    s=set(pts)
    return [int(i in s) for i in range(n)]
def mul(a,b):
    out=[0]*len(a)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:len(a)-i]):
                out[i+j]+=x*y
    return out
def plus(a,b): return [x+y for x,y in zip(a,b)]
def sub(a,b): return [x-y for x,y in zip(a,b)]
def div(a,b):
    assert b[0]==1
    out=list(a)
    t=[(j,x) for j,x in enumerate(b) if j and x]
    for i in range(len(a)):
        out[i]-=sum(out[i-j]*x for j,x in t if i>=j)
    return out

def main():
    counts=Counter(); missing={}
    for r in range(1,12):
        for d in range(r+1,20):
            b=2*r;e=b+d;S=e+d
            for x in range(1,S//2):
                u=S+x
                for t in range(x):
                    p=3*u+S+t;m=p-e
                    assert p<4*u and max(p-d,p-r)-3*u<u
                    assert m-S-2*u==d+x+t and p+d-3*u==S+d+t
                    assert p+d-u<p and e+t<u and S+e+t<p
                    assert x+t<S and t<2*d and t<e
                    for a,c,j in product((0,u,2*u),(0,u,2*u),(1,2)):
                        if a+c not in (0,u,2*u) and a+c<=p-j*S:
                            assert a+c==3*u and j==1 and 2*p-j*S-a-c==p+t
                    counts['endpoint' if t==0 else 'positive_offset']+=1
                    if t>=r:counts['second_row_passes_S']+=1
                    if t>=d:counts['beyond_head_M']+=1
                for j in range(x,2*x):
                    z=j-x;J=2*e+j
                    assert J<2*u and J-u==b+z<S and J+u<3*u
                    assert j-2*d<x and z<2*d and J-2*S==j-2*d
                    assert J-3*r-2*S<0 and J-e-2*S<0
                    assert b+j+x-(j-2*d+x)==S
                    if j>=2*d:counts['head_requiring_extra_term']+=1
                for y in range(u):
                    j=y+x-S
                    assert j<2*x and y+2*u<3*u
                    assert y+2*u-S==2*S+j+x and y+2*u-2*S==S+j+x
    # Test cubic coefficient in the formal crossing range. These masks only
    # impose the local zero readings in the expansion, not an actual factorization.
    for r,d in product(range(2,7),range(3,12)):
        if r>=d:continue
        b=2*r;e=b+d;S=e+d
        for x in range(d+1,r+d):
            u=S+x;n=2*u
            P=mask(n,[0,e,S]);Q=mask(n,[0,d,S]);U=mask(n,[0,u])
            H=sub(mul(P,P),mul(mask(n,[b]),mul(Q,Q)))
            C=sub(mul(P,mul(P,P)),mul(mask(n,[3*r]),mul(Q,mul(Q,Q))))
            for j in range(2*d,2*x):
                J=2*e+j
                if j==2*d or j in (e,S-r):continue
                Z=mask(n,[0,j,b+j])
                if any(i-k in [d,e,S,r,r+d,S-r] for i in (j,b+j) for k in (0,j)):continue
                if coeff(Z,J-u) or coeff(Z,j-x):continue
                K=mask(n,[j,b+j,S+j,J])
                Hq=div(mul(H,K),U);Cq=div(mul(C,Z),U)
                if j-x in (r,d):
                    assert (Hq[J],Cq[J])==(0,3 if j-x==d else 7)
                    missing.setdefault(str(Cq[J]),[r,d,x,j])
                    counts['missing_prefix_control']+=1
                    continue
                assert (Hq[J],Cq[J])==(0,6)
                counts['local_cubic_crossings']+=1
    assert counts['local_cubic_crossings']
    assert len(missing)==2
    return dict(counts=counts,without_forced_Zx=missing,control={'B_p_is_one_minus_a':True,
          'sum_3u_read_at_t_zero':'a + (1-a) = 1', 'unchanged_cutoff_at_t_x':False})
if __name__=='__main__':print(json.dumps(main(),indent=2,sort_keys=True))
