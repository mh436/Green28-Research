"""R51. Local integer cross-checks. No LP packages, networking or Lean."""
from hashlib import sha256
from itertools import combinations, product, permutations
from pathlib import Path
from collections import Counter
import json
import sys

ROOT = Path(__file__).resolve().parent
assert __debug__


def sign(x, y=0, z=0):
    # Columns of multiplication by x + y*a + z*a**2, a**3 = 1-a.
    # Only one real embedding. The other two multiply to a strictly
    # positive value on every nonzero element.
    a,b,c = x,z,y
    d,e,f = y,x-z,z-y
    g,h,i = z,y,x-z
    det = a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
    return (det > 0) - (det < 0)


def compare_h(n, m):
    return sign(n, -n-m)  # n h vs m a


def coordinates():
    assert compare_h(2, 1) < 0 < compare_h(3, 1)
    assert sign(-1, 1, 1) > 0
    four = [(0,0),(1,-1),(0,1),(1,0)]
    small = [(x,y) for x,y in four if sign(x,y,-1) <= 0]
    assert small == four[:2]
    mixed = [bits for bits in product(small,repeat=3) if sum(y for x,y in bits)==0]
    assert len(mixed)==1
    # Scan every possible prior c, small-label count, new c and integer bit.
    equations=[]
    for (x,y),m,(w,v),k in product(four,range(4),four,range(2)):
        if y+v+m==0 and x+w+k in (0,1):
            equations.append([x,y,m,w,v,k])
    assert all((x,y)==(1,-1) for x,y,m,w,v,k in equations if (w,v)==(0,1))
    assert all((w,v)==(1,-1) for x,y,m,w,v,k in equations if (x,y)==(0,1))
    return dict(early_rows=len(equations),possible_low_triples=len(small)**3,
                after_quadratic_projection=len(mixed))


def formal():
    # Signed arbitrary formal inputs for polynomial division, never dice.
    count = border = high = 0
    for b in range(4,20,2):
        for d in range(1,b//2):
            for l in range(1,b):
                u = 4*b+2*d
                v = u+l
                E = [u,v,u+2*b+1,2*u+b]
                U = [0,b]+E
                m = 3*u+3*b
                def divide(P, V):
                    Y = []
                    for s in range(m):
                        Y.append(P[s]-sum(Y[s-j] for j in V if j and s>=j))
                    return Y
                def times(P, V):
                    return [sum(P[s-j] for j in V if s>=j) for s in range(m)]
                Q = [int(t in (0,d,b+d)) for t in range(m)]
                A = [0,b]
                true = divide(Q,U)
                base = divide(Q,A)
                corr = divide(times(base,E),A)
                exact = divide(times(true,E),A)
                assert all(true[j]+exact[j]==base[j] for j in range(m))
                assert corr[u+b] == -2 + int(b-l==d)
                # At u+b, removing the term -2 gives a quotient 2 too small.
                assert true[u+b]-(base[u+b]-int(b-l==d))==2
                border+=1
                diff = [true[i]+corr[i]-base[i] for i in range(m)]
                assert diff[:2*u] == [0]*(2*u) and diff[2*u]==1
                high+=1
                count+=m
    return dict(coefficients=count,border_plus_two=border,first_E_squared_at_2u=high)


def block():
    # Formal translation by t. No numerical cut-off on b,d or t.
    # Independent symbols can only enlarge the table if indices coincide.
    # A=J[t-g] forced to 1 by the first occupied row.
    # B=J[t-e], C=J[t-3d], E=J[t-2e], f=Z[t-2b-3d].
    # Z[t-g]=1+E.  J[t-b-3d]=-C.  Ignore all unneeded positive slots.
    cases=[]
    weight = {-1:(0,1),0:(0,0),1:(1,-1)}
    def cap(*reads):
        # a times the sum of the guaranteed c contributions.
        x=sum(weight[j][0] for j in reads)
        y=sum(weight[j][1] for j in reads)
        return sign(-1,x,y)<=0
    for B,C,E,f in product(range(-1,2),range(-1,2),[-1,0],[0,1]):
        if (1+E)+f>1:  # distance e
            continue
        tests = (1+B<=C, cap(-1,C,-C), cap(B,1,E), B!=-1 or 1<=-C+f)
        cases.append(((B,C,E,f),tests))
    counts=[sum(all(flags[:k]) for _,flags in cases) for k in range(5)]
    assert counts[-1]==0
    deleted={}
    for j,label in enumerate(('W_second','capacity_at_2q+t-2d',
                              'capacity_at_2q+t-e','W_third')):
        items=[list(key) for key,flags in cases if all(flags[:j]+flags[j+1:])]
        assert items
        deleted[label]=dict(count=len(items),first=items[0])
    return dict(survivors=counts,omit_one=deleted)


def index_checks():
    total = boundary = 0
    for r in range(2,17):
        b = 2*r
        for d in range(1,r):
            e,g = b+d,b+2*d
            u = 4*b+1
            q = 2*u+g
            p = q-r
            for t in range(u-2*b+1):
                modes = ((2*q+b+t,t+2*b,t+b-2*d),
                         (2*q+t-d,t+b-d,t-3*d),
                         (2*q+t-e,t-d,t-b-3*d))
                for actual,i,prior in modes:
                    assert actual-2*p==i and i-g==prior
                    assert i<u or (i==u and actual==2*p+u)
                def reads(row):
                    return [row-v-q for v in (q,q+d,q+e)]
                assert reads(2*q+t-2*d)==[t-2*d,t-3*d,t-b-3*d]
                assert reads(2*q+t-e)==[t-e,t-g,t-2*e]
                assert reads(2*q+t+b)[1:]==[t+b-d,t-d]
                if t+2*b==u:
                    boundary+=1
                else:
                    total+=1
    return dict(strict=total,first_correction=boundary)


def cycle_checks():
    # b-pairs already removed. Test the combinatorial part without assuming
    # the conclusion, limited to permutation patterns with <= 7 points.
    out={}
    for n in range(2,8):
        perms=[]
        for f in permutations(range(n)):
            if any(i==j or j>i+1 for i,j in enumerate(f)):
                continue
            if any(f[i]==i+1 and f[i+1]==i+2 and f[i+2]!=i for i in range(n-2)):
                continue
            assert all(f[f[i]]==i or f[f[f[i]]]==i for i in range(n))
            perms.append(f)
        out[str(n)]=len(perms)
    active=[p for p in permutations(range(3)) if all(i!=j for i,j in enumerate(p))]
    assert len(active)==2 and not any(p[0]==2 and p[2]==0 for p in active)
    drop_column=[p for p in product(range(3),repeat=3)
                 if p[0]==2 and p[2]==0 and p[1]!=1]
    assert len(drop_column)==2
    return dict(after_b_pairs=out,orientations=active,
                forced_mutual=0,without_column_capacity=drop_column)


def five():
    cells=list(combinations(range(5),2))
    counts=[0]*5
    witness=[]
    for code in product('0ha',repeat=len(cells)):
        A = [cells[k] for k,x in enumerate(code) if x=='a']
        H = [cells[k] for k,x in enumerate(code) if x=='h']
        if len(set(sum(A,())))!=2*len(A):
            continue
        if compare_h(len(H),3-len(A))<0:
            continue
        if any(sum(x[i]==j for x in H)>2 or
               (any(x[i]==j for x in H) and any(y[i]==j for y in A))
               for j in range(5) for i in [0,1]):
            continue
        counts[0]+=1
        rows=[j for j in range(5) if all(t!=j for s,t in A)]
        cols=[j for j in range(5) if all(s!=j for s,t in A)]
        m=len(rows)
        assert len(H)==2*m-3
        assert all((cols[k-1],rows[k]) in H for k in range(1,m))
        assert all(t==s+1 for s,t in A)
        counts[1]+=1
        # All such a-pairs are b-pairs by the span argument.
        if any(rows[i]==cols[i] for i in range(1,m-1)):
            continue
        counts[2]+=1
        witness.append(dict(a=A,h=H))
        # Check both directions of the occupied position obstruction.
        dst = [j for i,j in A]
        src = [i for i,j in A]
        if any(sum((i,j) in H for i in dst)>=2 for j in range(5)):
            continue
        counts[3]+=1
        if any(sum((i,j) in H for j in src)>=2 for i in range(5)):
            continue
        counts[4]+=1
    assert counts[2:]==[2,1,0]
    return dict(raw=3**len(cells),survivors=counts,before_collision=witness)


def interval():
    # For three free rows check all triangular submatrices.
    tests=[]
    for upper in product(range(2),repeat=3):
        if compare_h(sum(upper),1)>=0:
            tests.append(upper)
    assert tests==[(1,1,1)]
    # A pair ending at t and supplying h has a unit witness at s-d.
    # Check all pairs of possible choices of its contributing endpoint.
    collisions=0
    for b in range(4,24,2):
        for d in range(1,b//2):
            for g1,g2 in product(range(1,b+1),repeat=2):
                x,y,z=0,b+g1,2*b+g1+g2
                for k1,k2 in product([0,b],repeat=2):
                    terms=[]
                    for t,k in [(x+b,k1),(y+b,k2)]:
                        j=z-t
                        label=t-k
                        seed=j+k-d
                        assert label+seed==z-d
                        terms.append(label)
                    assert terms[0]!=terms[1]
                    collisions+=1
    return dict(local_triples=tests,collision_checks=collisions)


def translations():
    small=endpoint=0
    for r in range(2,17):
        b=2*r
        # deliberately forget all d bounds, use every pair allowed by 0<2z<=y<x<b
        for x in range(1,b):
            for y in range(1,x):
                for z in range(1,y//2+1):
                    u,v=3*b+x,4*b+y
                    w,i=u+b+z,y-z
                    assert b+i+u-w==y-2*z and b+i+w-u==2*b+y
                    assert b+i+w==5*b+x+y<2*u-b
                    small+=1
                    endpoint+=int(2*z==y)
    order = two = large = 0
    solutions=set()
    for left, right, has_w, extra_h in product([0,1],repeat=4):
        # At least one Z-bit is 0.  A missing bit forces a.
        if left+right==2 or extra_h>has_w:
            continue
        if sign(extra_h-1,2-left-right-extra_h)==0:
            solutions.add((left,right,has_w,extra_h))
    assert solutions=={(1,0,1,1),(0,1,1,1)}
    for r in range(2,21):
        b=2*r
        for u in (4*b,4*b+1,5*b,7*b+3,101*b+17):
            for l in range(1,b):
                k=b-l
                v=u+l
                n=u+v-3*b
                assert 0<=u-4*b and n<2*u-b
                for left,right,_,_ in solutions:
                    s,t=(u,v) if left==0 else (v,u)
                    assert n-t==s-3*b and s-2*b<u
                    order+=1
                for z in range(1,l):
                    w=u+b+z
                    assert n-w==v-4*b-z
                    assert b+k+v-u==2*b and b+k+u-w==k-z
                    assert b+k+w<2*u-b
                    assert w+2*b-1<u+v-b
                    assert b+v+(b-1)<2*u-b
                    two+=1
                    if z<=k:
                        assert 2*z<b and z<=r-1
                        if w>=6*b:
                            assert u>=9*r+1
                        if u==4*b and z+l<b:
                            assert b+l+z<2*b
                            assert (2*b+l+z)-(b+l+z)==b
                        large+=1
    return dict(near=small,y_equals_2z=endpoint,allowed_orderings=order,
                forced_third=sorted(solutions),
                triple_offsets=two,after_k=large)


def bounds():
    data=[]
    for r,d in [(15,8),(20,3),(23,12),(32,17)]:
        old=13*r+2*min(2*r,4*d+3)+2*d
        base=17*r+2*d
        u=9*r+1 if 2*d>=r-1 else 8*r
        q=2*u+2*r+2*d
        p=q-r
        D=2*q+r+d
        assert old<=base<=p and D==p+q+2*r+d
        data.append([r,d,old,base,u,p,q,D])
    return data


def main():
    record = dict(coordinates=coordinates(),series=formal(),
                  propagation=block(),indices=index_checks(),cycles=cycle_checks(),
                  five=five(),spacing=interval(),translations=translations(),bounds=bounds())
    raw=(json.dumps(record,indent=2,sort_keys=True)+'\n').encode()
    dest=ROOT/'r51.json'
    if dest.exists():
        if raw!=dest.read_bytes():
            raise SystemExit("Replay mismatch")
        print("Exact replay OK",sha256(raw).hexdigest())
    else:
        sys.stdout.buffer.write(raw)


if __name__=='__main__':
    main()
