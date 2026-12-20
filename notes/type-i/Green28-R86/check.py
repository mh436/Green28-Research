from itertools import product
from collections import Counter
import json

# A formal index (c_g,c_S,c_d). g=2S+j, S=2r+2d with j>=0 and r,d>0.
def plus(*terms):return tuple(map(sum,zip(*terms)))
def neg(x):return tuple(-i for i in x)
def sub(i,k):return plus(i,neg(k))
def mul(n,i):return tuple(n*x for x in i)
O,g,S,d=(0,0,0),(1,0,0),(0,1,0),(0,0,1)
b,e=sub(S,mul(2,d)),sub(S,d)
def parts(i):
    x,y,z=i
    return (x,4*x+2*y,4*x+2*y+z)
def nonneg(i):return min(parts(i))>=0
def pos(i):return nonneg(i) and sum(parts(i)[1:])>0
def G(i):return (i,sub(i,S),sub(i,mul(2,S)))
def T(i):return (i,sub(i,e),sub(i,S))
def symbolic(relax=''):
    # lhs >= rhs + c, with the same formal variable counted on both sides
    # cancelled. Aliasing of distinct tuples can only constrain the relaxation.
    rows=[]
    def rule(lhs,rhs=(),c=0):
        co=Counter(lhs)
        co.subtract(rhs)
        rows.append(({x:n for x,n in co.items() if n},c))
    rule([O],c=1)
    for t in (g,mul(2,g)):
        rule((),G(sub(t,b)))
        rule(G(plus(t,mul(2,d))),G(mul(2,d)))
        if relax!='W':rule(G(mul(2,d)),G(plus(t,mul(2,d))))
    starts=[O,S,sub(g,e),plus(g,d),plus(g,S,d),plus(mul(2,S),d),
            sub(plus(mul(3,S),d),g),plus(mul(2,S),mul(2,d)),plus(g,S,mul(2,d))]
    # S+(2S+d-g) can be negative. If it is negative, its G and T vanish.
    for i in starts:
        assert pos(sub(mul(2,g),i))
        if nonneg(i):rule(G(i),G(sub(i,g)))
        for a in (1,2):
            rule(G(plus(i,mul(a,g)))+G(sub(i,g)),G(i))
        for a in (-1,0,1,2):
            rule((),T(plus(i,mul(a,g))),-1)
        if relax!='light':
            rule(T(sub(i,g))+T(plus(i,g)),T(i)+T(plus(i,mul(2,g))),-1)
    variables=sorted({x for row,c in rows for x in row})
    for x in variables:
        if pos(neg(x)):rule((),[x])
        for step in (d,e,S,g,mul(2,g)):
            y=plus(x,step)
            if y in variables:rule((),[x,y],-1)
    stats=Counter()
    def search(vals):
        stats['nodes']+=1
        while True:
            before=len(vals)
            best=None
            for row,c in rows:
                known=sum(w*vals[x] for x,w in row.items() if x in vals)
                unk=[(x,w) for x,w in row.items() if x not in vals]
                slack=known+sum(max(0,w) for x,w in unk)-c
                if slack<0:
                    stats['cuts']+=1
                    return None
                for x,w in unk:
                    if abs(w)>slack:vals[x]=int(w>0)
                if known<c and unk and (not best or len(unk)<len(best)):best=unk
            if len(vals)==before:break
        if not best:
            for row,c in rows:assert sum(n*vals.get(x,0) for x,n in row.items())>=c
            return sorted(x for x in vals if vals[x])
        i=best[0][0]
        for value in (0,1):
            found=search({**vals,i:value})
            if found is not None:return found
        return None
    ex=search({})
    return dict(variables=len(variables),constraints=len(rows),witness=ex,**stats)

def carry_check():
    # c_{n-g} is integer. Consistency of four consecutive 1,u,2u rows.
    # With unit input, remaining mass is h. With no input, the row
    # can be either 0 or 1. Compare the possible overlaps exactly.
    A=(1,-1)
    H=(0,1)
    zero=(0,0)
    one=(1,0)
    def add(*x):return tuple(map(sum,zip(*x)))
    def vals(s):
        return [H] if s else [zero,one]
    # Only the binary implication (-1,1,?,1) with first bit 0 is needed.
    # First row forces c_n=h, last forces c_{n+g}=0.
    assert add(H,A)==one
    assert add(H,zero) not in vals(0)
    assert add(H,one) not in vals(0)
    for c in [zero,one]:
        assert (add(H,c) in vals(1))==(c==zero)
    assert all(add(H,i,j)!=H or i==j==zero for i,j in
               product((zero,one,H,A), repeat=2))
    return [0,1,1,1]

def local_shift():
    # Column numbers 0,1,2. t has row pattern (0,s,3-s).
    # i=Delta+t-S has its first row determined by the active step.
    modes=[]
    for s,forward,delta_col in product((1,2),(0,1),(1,2)):
        # i+g is v+t-S, with column index of (v+t) decreased by 1.
        col=2-s
        if not forward:
            # g+(t-B0)=i+S
            if delta_col-1==col:continue
            assert delta_col==s
        else:
            # l=t+K. G_{l+g+S}=1. First and last mark come
            # respectively from the v row of t and g row of l.
            if int(s==1)+int(delta_col==1)!=1:continue
            assert delta_col==3-s
        modes.append((s,'K' if forward else '-B0',delta_col))
    assert len(modes)==4
    return modes

def samples():
    cnt=Counter()
    for r,d,j in product(range(1,10),range(1,11),range(0,45)):
        e=2*r+d
        S=e+d
        g=2*S+j
        # Check the four occasions for the forward transfer.
        for k in (0,g+d,S+d,2*S+d-g):
            if k<0:continue
            n=k+S
            assert n+2*g<4*g and n-g<g
            assert n+g-e==k+g+d
            assert n+g-2*S==k+g-S
            cnt['forward']+=1
        for l in (0,1,2,4,17,3*S+1):
            for v in {g+3*S+l,2*g-1,2*g-4}:
                K=v-g-3*S
                if v>=2*g or K<0:continue
                B0=2*g-v
                for t in {0,1,S-1,S//2}:
                    om=g+v-S+t
                    i=v-g+t-S
                    assert 0<=i<g and i==om-2*g and om<3*g and om<g+v
                    assert om-2*S==t+K+2*g and om-2*S-v==t+K+B0
                    assert i-2*S==t+K and i+S-g==t-B0
                    assert 0<=t+K<g and t+K+S<g
                    assert t+K+g==v+t-3*S
                    assert t+K+2*g<3*g
                    cnt['shift']+=1
                    if K==0:cnt['forbidden_equal']+=1
                    if t>=B0:cnt['negative_step_enabled']+=1
    return dict(cnt)

def projected_cycle():
    # Only the low incoming and outgoing choices, directions, and
    # low forbidden distances. Deliberately not a full support.
    r,d,K,B0=4,7,1,2
    S=2*r+2*d
    g=3*S+K+B0
    v=2*g-B0
    short={0:1,1:2,2:1}
    assert v-g==3*S+K and g<v<2*g
    order=[]
    for k in short:
        dest,=[x for x in (k+K,k-B0) if x in short]
        assert (short[k]!=short[dest])==(dest>k)
        assert k+K+B0 not in short
        assert all(abs(k-x) not in (d,2*r+d,S,r,r+d,S-r,g,v,v-g) for x in short)
        order.append((k,dest))
    assert order==[(0,1),(1,2),(2,0)]
    # The projection omits the two simultaneously forced distant marks.
    # Recover them for each of the two possible global direction choices.
    collisions=[]
    for t in (0,1):
        s=t+1
        high1=v+S+t
        high2=2*g+K+s
        assert high1-high2==S-r==18
        assert high1+S+r<4*g-S-d
        collisions.append([high1,high2])
    return dict(r=r,d=d,g=g,v=v,orbit=order,forbidden_with_distant_marks=collisions)

if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    proofs={mode or 'all':symbolic(mode) for mode in ('','W','light')}
    assert proofs['all']['witness'] is None
    assert proofs['light']['witness'] and proofs['W']['witness']
    print(json.dumps(dict(symbolic=proofs,orientations=local_shift(),
                          carry=carry_check(),samples=samples(),
                          relaxed_cycle=projected_cycle()),sort_keys=True,indent=2))
