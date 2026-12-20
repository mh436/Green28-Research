"""Audit the index equalities, inequalities, permutations and light-row capacities in short.md.
Independent of the research-side inequality solver. This is not a proof assistant.
"""
from itertools import permutations,product
from pathlib import Path
from fractions import Fraction as Q
import json

class Index(tuple):
    # independent coordinates b,d,B0,t,K-t; first three positive, last two nonnegative
    def __add__(self,other): return Index(x+y for x,y in zip(self,other))
    def __sub__(self,other): return Index(x-y for x,y in zip(self,other))
    def __rmul__(self,k): return Index(k*x for x in self)

b,d,B,t,k=[Index(int(i==j) for i in range(5)) for j in range(5)]
K=t+k
S=b+2*d
e=b+d
D=K+3*S
g=D+B
v=g+D
A,V,C,alpha=g+t,v+t,D+t,t-B
omega,nu=g+V-S,g+V-e
R=2*v-2*S

def ranges():
    # Every gap must be a sum with nonnegative coefficients and a positive summand.
    margins={"g-(t+2S)":g-(t+2*S), "v-A":v-A,"v-C":v-C,
       "3g-V":3*g-V, "3g-(2g+t)":3*g-2*g-t, "2g-C":2*g-C,
       "nu-omega":nu-omega, "R-nu":R-nu, "p_lower-R":4*g-S-d-R,
       "p_lower-3g":4*g-S-d-3*g,"t-alpha":t-alpha}
    for name,y in margins.items():assert min(y)>=0 and max(y[:3])>0,name
    assert alpha==C-g and V==g+C and nu-S==omega-e
    for x in S,e:
        assert A-x+v==g+V-x and 2*g+t-x-v==t+B-x and 2*g+t-x-v!=alpha-x
    assert (t-3*S)+(g+2*S)==A-S
    assert (t-e-S)+(g-S)==A-e-2*S
    assert (t-e-2*S)+(v+S)==V-e-S
    assert V-v==t and V-g==C and C-g==alpha
    assert C-e-(C-S-e)==S and alpha-e-S==alpha-S-e
    assert omega-(V-S)==g and omega-S-(A-2*S)==v
    assert nu-2*S-(omega-2*S)==d and A-e-(A-S)==d
    assert alpha+g-S==C-S and C-S-e==C-e-S
    assert alpha-2*e==alpha-b-S and V-2*e==V-b-S
    assert V-e-(V-S)==d and V-S-(V-e-S)==e
    assert A-b-(A-e)==d
    return margins

def directions():
    perm=list(permutations(range(3)))
    # Column 0 is the leftmost in the displayed table. Rows base, +g and +v.
    seq=[]
    for x,y,z in product(perm,repeat=3):
        if x!=(0,1,2):continue
        if all(u[i]==2 or u[i]+1==w[i] for u,w in ((x,y),(y,z)) for i in range(3)):
            seq.append([x,y,z])
    assert seq==[[(0,1,2),(1,2,0),(2,0,1)]]
    a=[s for s in perm if s[0]==1 and s[2]!=0]
    c=[s for s in perm if s[0]==0 and s[2]!=2]
    end=[s for s in perm if s[2]==1 and s[1]!=0]
    assert a==[(1,0,2)] and c==[(0,2,1)] and end==[(0,2,1)]
    return dict(earlier=seq[0],at_A_minus_S=a[0],at_A_minus_e=c[0],at_t_minus_b=end[0])

def capacities():
    # Every tested inequality is affine in a, so it suffices to certify both
    # ends of a rational bracket. Test the cubic exactly at its endpoints.
    lo,hi=Q(17,25),Q(69,100)
    assert lo**3+lo<1<hi**3+hi
    for a in lo,hi:
        h=1-a
        assert 0<h and 3*h<1 and 2*h<a
        # In both capped rows a known h is present. Other positive ordinary
        # terms can only be h. A strictly positive sum has total 1.
        for extras in (0,1):
            sol=[(light,m) for light in (0,1) for m in range(1,2+extras)
                 if 0<=1-m*h-light*a<=h]
            assert sol==[(1,1)]
        assert a+h==1
        # c_C=0, T_C=0 imply c_alpha is integral, since C<v.
        assert not any(h+q in (0,1) for q in range(2))
        # At C-S the self-weight h is given, g contributes 0 or h.
        assert [(light,m) for light,m in product(range(2),repeat=2)
                if h+m*h+light*a==1]==[(1,0)]
    return dict(bracket=[str(lo),str(hi)],max_ordinary_without_light="3(1-a)<1",
        forced_capped_rows=["A","V-e"],at_C_minus_S=[1,0])
if __name__=='__main__':
    if not __debug__:raise SystemExit("Enable assertions")
    result=dict(rejected_index="2g+t-x-v is t+B0-x, not t-B0-x",bounds=ranges(),columns=directions(),rows=capacities())
    raw=json.dumps(result,sort_keys=True,indent=2)
    Path(__file__).with_suffix('.json').write_bytes((raw+'\n').encode())
    print(raw)
