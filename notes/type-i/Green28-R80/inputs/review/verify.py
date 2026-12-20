"""Independent finite checks for the three papers. Standard library, no project imports."""
from collections import Counter
from itertools import product,combinations
from pathlib import Path
import json

def words():
    # Work only with integer coefficients of T/(1+X^g).
    c=Counter()
    for g in (1,2,3):
        for a in range(g):
            for v in range(2*g+a+1,min(11,3*g+5)):
                for bits in range(1<<v):
                    def T(j):return int(j>=0 and (bits>>j)&1)
                    if not T(a) or T(a+g):continue
                    H=[sum(T(j-i*g)*(-1)**i for i in range(j//g+1)) for j in range(v)]
                    if max(H)>1 or min(H)<-1:continue
                    c['valid_prefix']+=1
                    assert [H[a+i*g] for i in range(3)]==[1,-1,1]
                    z=1+H[v+a-g]
                    if z>1:continue
                    # Free lags at the first equation, then count subsets by size of their marked part.
                    lags=[t for t in range(1,g+a+1) if not T(a-t)]
                    c['first_row']+=2**len(lags)
                    def ways(seq):
                        n=Counter(H[g+a-t] for t in seq)
                        assert n[-1]==0
                        return n[1]*(2**n[0])
                    k=ways(lags)
                    c['mark' if z else 'unmarked']+=k
                    c['second_row']+=k
                    c['not_g']+=ways(t for t in lags if t!=g)
    assert sum(c[k] for k in ('mark','unmarked'))==c['second_row']
    return c

def fill():
    # Assign a distinct identifier to each positive unit. Zero denotes no hit.
    out={}
    for capacity in (1,2,3):
        results=set()
        for xy in product(range(capacity+1),repeat=3):
            if any(i and i==j for i,j in combinations(xy,2)):continue
            X,Y,Z=map(lambda x:int(x>0),xy)
            for m,s in [(0,0),(1,0),(0,1)]:
                for front in (0,1):
                    if front+Y+m>=3 and X+Z+s>=2:results.add((m,s,front,X,Y,Z))
        out[str(capacity)]=sorted(results)
    assert not out['1'] and not out['2'] and out['3']==[(1,0,1,1,1,1)]
    return out

def basis():
    # An independent coefficient comparison. Instead of fixing Z, compare the full linear forms.
    checks=Counter()
    for r,d in product(range(1,7),repeat=2):
        b=2*r
        e,S=b+d,b+2*d
        for rho in range(1-e,d):
            if rho==0:continue
            x=S-rho
            u=2*S+x
            width=min(S,x)
            lim=4*S+width
            def expand(terms,n):
                c=Counter()
                for j,a in terms:
                    if j>=0:c[n-j]+=a
                return {k:v for k,v in c.items() if v}
            def coeff(h,n):
                return {j:v for j,v in enumerate(h[:n+1]) if v}
            for t in sorted({0,d-rho-1,(d-rho)//2}):
                v=4*S+t
                assert 0<=t<width and 2*u>=lim and u+2*S>=lim
                # Adjoin every additional unit at once, too. Below the cut all effects of
                # these units are linear. The displayed formula keeps E'Z explicitly.
                for late in [[v],list(range(v,lim))]:
                    mask=[S,u]+late
                    def div(num):
                        h=[]
                        for j in range(lim):
                            h.append(num[j]-sum(h[j-s] for s in mask if s<=j))
                        return h
                    L=div(Counter([0,S,2*S]))
                    Y=div(div(Counter(i+j for i,j in product([0,e,S],repeat=2))))
                    for y in range(width):
                        gam=rho+y
                        i=3*S+y
                        assert coeff(L,i)==expand([(i,1),(S+y,1),(y,-1),(gam,-1)],i)
                        i=4*S+y
                        assert coeff(L,i)==expand([(i,1),(2*S+y,1),(S+y,-1),(y,1),(S+gam,-1),(gam,1)]+[(i-w,-1) for w in late],i)
                        i=2*S+y
                        assert coeff(Y,i)==expand([(i,1),(S+d+y,2),(S+y-b,1),(d+y,-2),(y-b,-2),(y-e,2)],i)
                        i=S+gam
                        assert coeff(Y,i)==expand([(i,1),(d+gam,2),(gam-b,1),(gam-e,-2)],i)
                        if y<b:
                            i=3*S+y-b
                            assert coeff(L,i)==expand([(i,1),(S+y-b,1),(gam-b,-1)],i)
                            checks['lower_edge']+=1
                        checks['indices']+=1
                        checks['x_lt_S' if x<S else 'x_gt_S']+=1
                    checks['masks']+=1
    return checks


def global_bound():
    c=Counter()
    for r,d in product(range(1,85),repeat=2):
        if r==d:continue
        S=2*(r+d)
        b,e=2*r,2*r+d
        goal=11*S//2+12
        assert 2*goal+r+S>=12*S+25
        assert 6*(S+6)+1>=goal and 11*S+1>=goal
        for g in (2*S+1,2*S+2,7*S):
            far=4*g-S-d
            if d-r==r:far+=2*S
            assert far>=goal
        c['r_d']+=1
        # Test x>S with the three holes from combined.md.
        for w in range(1,7):
            if w not in (b,d,r):
                assert 4*S+2*(S+w)+S//2>=goal
                c['beyond']+=1
        # Any contact with r+m>=6 is enough. Enumerate all smaller m, and some larger ones.
        for m in range(1,min(d,12)):
            x=e+m
            rho=d-m
            for t in range(1,m):
                A=m-t
                assert t<x-d and x-(t+A)==e
                if t%A==0 or r in (A,t):continue
                assert r+m>=6 and 4*S+2*x+S//2>=goal
                c['below']+=1
    return c

def long_indices():
    c=Counter()
    for r,d in product(range(1,8),repeat=2):
        for rho in range(1,d-1):
            for t in range(1,d-rho):
                S=2*(r+d)
                e=S-d
                x=S-rho
                u,v=2*S+x,4*S+t
                A=d-rho-t
                K=x-d
                assert v-u==S+t+rho
                q=4*S+2*x+r+d+r
                assert u+S+x+d<q
                for k in range(x):
                    assert d+2*S+k-u==k-K<d and d+u-S+k-u==k-e<d
                    assert d+u+k-v<d and d+u+k+S-v==k+A<S+d
                    assert x+k+d<u
                    if k>=K:assert (k-K)+x==k+d
                    if k+A>=S:assert 0<=k+A-S<d
                    c['k']+=1
                    c['past_K']+=int(k>=K)
                    for lag in range(e,x+1):
                        s=u+S+d+lag
                        assert s>=u+2*S and d+u+k+S-s==k-lag<d
                        if k==lag:c['seam']+=1
                        if k>=lag:assert k>=e
                        c['later_slots']+=1
    return c


def small_test(r,t,A,rho):
    d=rho+t+A
    b=2*r
    S=b+2*d
    x=S-rho
    e=S-d
    I=set(range(0,d,A))
    Q=I|{x+k for k in I}|{S+2*d}
    P={0,t,b+t,x}
    forbidden={d,r,S,e,S-r,r+d}
    return not (S+b in Q or any(i+z in R for R in (P,Q) for i in R for z in forbidden))

def small_global():
    # Contact below S: all small triples. To bound rho, use a single progression
    # member that collides with 0 or x, without choosing a bound on d in advance.
    c=Counter()
    for r,t,A in product(range(1,8),repeat=3):
        R=r+t+A
        if R>=8: continue
        c['triples']+=1
        if t==r or 2*r==A or t%A==0:continue
        c['triples_filtered']+=1
        k=min(i for i in (r,R,R+r) if i%A==0)
        # For rho>=k-t-A+1, the first progression contains k. Its gap to 0 or x is forbidden.
        assert k==r or (2*r+t+A-k) in (0,r)
        for rho in range(1,k-t-A+1):
            c['rho_cases']+=1
            assert not small_test(r,t,A,rho)
    # Contact above S. Check all first and second masks as unordered sets of positions.
    for r,d,w in product(range(1,8),repeat=3):
        if r==d:continue
        S=2*(r+d)
        b,e=2*r,2*r+d
        if S+2*w>=16:continue
        c['beyond_raw']+=1
        x=S+w
        ban={d,e,S,r,r+d,S-r,S+r}
        if w==b or x in ban or abs(w-2*d) in ban:continue
        c['beyond_remaining']+=1
        if w<e:
            for t in range(1,d+w):
                assert t==w or t in ban or abs(x-t) in ban
        else:
            assert (r,d,w)==(1,2,4) and b in ban and 2*S+b-x==e
            c['outside_open_interval']+=1
    # Distant branch, exceptional small pairs if the coarse bound is insufficient.
    for r,d in product(range(1,8),repeat=2):
        if r==d:continue
        S=2*(r+d)
        if S+r>=12:continue
        assert 4*(2*S+1)+S-d>=11*S//2+16
        if d>r:
            c['far_compensated']+=1
            e=S-d
            ban={r,r+d,S-r,d,e,S}
            assert d-r in ban or 2*e-(d-r) in ban
    return c



def third_column():
    # Check every triple of size 8 or 9, with a provable cutoff for the unbounded rho.
    tables=[]
    remainder=[]
    n=0
    for R in (8,9):
        for r,t,A in product(range(1,R),repeat=3):
            if r+t+A!=R or t==r or 2*r==A or not t%A:continue
            m=t+A
            steps=(r,R,R+r,2*R,2*R-r,2*R+r)
            bound=min(i for i in steps if i%A==0)
            assert (bound==r or (m+2*r-bound) in (0,r) or abs(2*R-bound) in (0,r))
            rows=[]
            for rho in range(1,bound-m+1):
                n+=1
                d=rho+m
                b=2*r
                e,S=b+d,b+2*d
                x=S-rho
                I=set(range(0,d,A))
                assert all(i+A in I for i in I if i<rho)
                short={0,x,t,b+t,S+e+t}
                long=I|{x+i for i in I}|{S+2*d}|{2*x+i for i in I if i<rho}
                assert max(short|long)<2*S
                ban={d,r,S,e,S-r,r+d,S+r}
                witness=next(((sgn,i,j,i-j) for sgn,group in (('+',short),('-',long))
                          for i in sorted(group) for j in sorted(group) if i-j in ban),None)
                if not witness and S+b in long:witness=('hole',S+b)
                if not witness:
                    remainder.append((r,t,A,rho))
                    if (r,rho)==(2,5):
                        assert 6 in I and S+6+d==46 and 46 in long
                        witness=('block',6,46)
                    elif r==2:
                        assert 12 in I and 12<e
                        j=12-rho-t
                        assert j in (2,4) and 18 in ban and (j in ban or 6-j in ban)
                        witness=('choice',12,18,j)
                    else:
                        assert 5 in I and 5<b and S+2*d+5==51 and x==22 and 51-x==S+r
                        witness=('W',5,51,22)
                rows.append([rho,*witness])
            tables.append(dict(r=r,t=t,A=A,threshold=bound,pairs=rows))
    assert remainder==[(2,1,6,5),(2,1,6,7),(2,1,6,9),(3,1,5,4)]
    assert len(tables)==21
    # Independent checks for the two fixed low supports, and for the common row shared terms.
    control=[]
    for r,d,rho,t in [(1,21,14,2),(1,36,24,2)]:
        S=2*r+2*d
        x=S-rho
        A=d-rho-t
        I=set(range(0,d,A))
        forced={2*x+i for i in I if i<rho}
        selected=set(range(0,2*x,A))|{S+2*d+k for k in range(0,x,A)}
        assert (I|{x+k for k in I})<=selected
        assert 2*x not in selected
        control.append([x,A,sorted(forced-selected)])
    positions=0
    for r,d in product(range(1,10),range(3,13)):
        for rho in range(1,d-1):
            for t in range(1,d-rho):
                S=2*r+2*d
                e=S-d
                u=3*S-rho
                v=4*S+t
                x=S-rho
                A=d-rho-t
                for X in range(x,S):
                    assert S+X+d<u and x+X+d<u
                    assert S+X+d-(X+A)==v-u
                    assert u+X+d-(X+A)==v-S
                    assert d+u+X-v==X+A-S<d
                    assert d+u+X-(u+2*S)<0
                    assert d+u-S+X-v<0 and d+X-S==X-e<d
                    assert d+u+X<4*S+2*x+r+d
                    positions+=1
    return dict(count=n,triples=len(tables),last=remainder,controls=control,checked_indices=positions),tables


def final_margin():
    # Test every unaccounted case for margins 16 and 18 above R77's x>S cutoff.
    before=[]
    after=[]
    outside=[]
    counts=Counter()
    for r,d,w in product(range(1,10),repeat=3):
        S=2*(r+d)
        b,e=2*r,S-d
        if r==d or S+2*w not in (16,18):continue
        counts['parameters']+=1
        x=S+w
        u=2*S+x
        ban={d,r,S,e,S-r,r+d,S+r}
        if w>=e:
            outside.append([r,d,w])
            assert (x<2*S and abs(w-2*d) in ban) or (x==2*S and S==6)
            continue
        if w==b:continue
        assert S<x<2*S
        for t in range(1,d+w):
            if t==w:continue
            v=4*S+t
            F=ban|{u,v,u-S,v-S,v-u}
            def ok(mask):
                assert min(mask)>=0 and max(mask)<2*S
                return not any(i+z in mask for i in mask for z in F)
            short={0,x,t}
            long={0,x,S+2*d}
            if not ok(short) or not ok(long):continue
            before.append([r,d,w,t])
            if any(j>=0 and ok(long|{j}) for j in (d+w-t,w-t)):
                after.append([r,d,w,t])
    assert sorted(outside)==[[1,2,5],[1,2,6],[1,3,5],[2,1,5],[2,1,6]]
    assert before==[[1,3,4,2],[1,3,4,6],[2,6,1,4],[2,6,1,5],[3,1,4,2],[3,4,2,1]]
    assert after==[[1,3,4,2],[3,4,2,1]]
    # (1,3,4,2) requires a mark at 4 or 20. (3,4,2,1) forces 35.
    assert 4==1+3 and 20-12==8
    assert 7==3+4 and 2*14+7==35
    assert 35-25==10 and 15-1==14 and 11-1==10
    assert 44+14+11<70 and 14+11-(57-44)==12 and 16-12==4 and 16-2==14
    # Verify exactly the two long-side signs at x=2S by direct series division.
    def small(S,r,d):
        u=4*S
        ban={r,d,S-d,S,r+d,S-r,S+r,u-S}
        def subsets(mask,lo):
            yield mask
            for i in range(lo,u):
                if all(abs(i-j) not in ban for j in mask):yield from subsets(mask|{i},i+1)
        def div(h):
            ans=Counter()
            for i in range(u):ans[i]=h[i]-ans[i-S]
            return ans
        out=Counter()
        for mask in subsets({0,S+2*d},1):
            L=div(Counter(z+t for z in mask for t in (0,S,2*S)))
            Y=div(div(Counter(z+t+k for z in mask for t,k in product((0,d,S),repeat=2))))
            n,j=(10,0) if r==1 else (20,S)
            assert L[n]>L[n-2*r] and Y[n-2*r-j]==(-2 if r==1 else 1)
            out['masks']+=1
        return out['masks']
    counts['small_r1']=small(6,1,2)
    counts['small_r2']=small(6,2,1)
    comp=[]
    for r,d,h in product(range(1,10),repeat=3):
        S=2*(r+d)
        if d<=r or S+r+4*h>=20:continue
        b,e=2*r,S-d
        ban={r,d,e,S,r+d,S-r,S+r}
        J=2*e
        g=2*S+h
        comp.append([r,d,h])
        if d-r in ban or J-(d-r) in ban:continue
        assert g-e==J or all(any(abs(i-j) in ban for j in (0,J,d-r)) for i in (g-S,g-2*S))
    return dict(counts=counts,far=comp,simple=before,remaining=after,outside=outside)

if __name__=='__main__':
    assert __debug__
    result,witnesses=third_column()
    checks={'margin':final_margin(),'third_column':result,'witnesses':witnesses,'final':small_global(),'three':fill(),'counts':words(),'series':basis(),'bounds':global_bound(),'long':long_indices()}
    data=json.dumps(checks,sort_keys=True,indent=2)
    print(json.dumps({k:v for k,v in checks.items() if k!="witnesses"},sort_keys=True))
    Path(__file__).resolve().with_name('verify.json').write_bytes((data+'\n').encode())
