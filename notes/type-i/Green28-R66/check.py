"""Exact integer interval checks. The only algebraic number used is the real a in (0,1)."""
import json
from itertools import product

D = 10**12
A = 682327803828
assert A**3+A*D**2 < D**3 < (A+1)**3+(A+1)*D**2


def sign(i, j=0, k=0):
    # Sign of i + j a + k a^2 using a rational enclosure and exact zero.
    if not (i or j or k):
        return 0
    lo = i*D*D + min(j*A, j*(A+1))*D + min(k*A*A, k*(A+1)**2)
    hi = i*D*D + max(j*A, j*(A+1))*D + max(k*A*A, k*(A+1)**2)
    assert lo > 0 or hi < 0, (i, j, k)
    return 1 if lo > 0 else -1


def const(n):
    r = -(n*A//D)
    assert sign(r,n)>=0 and sign(r-1,n)<0
    return r


def mass(indices):
    return sum(map(const,indices)),sum(indices)


def fits(indices):
    i, j = mass(indices)
    return sign(i-1,j)<=0


def sums(alphabet):
    # Unbounded nonnegative sums below one, normalized modulo the integers.
    # Exact mass one may be dropped in a relaxation.
    old = set()
    now = {0}
    while old!=now:
        old = now
        now = old | {x+y for x in old for y in alphabet if fits([x,y])}
    return now


def parent(left,right,far):
    return {-sum(t) for t in product(left,right,sums(far),(0,1)) if fits(t)}


def window(v):
    i,j=mass(v)
    return sign(1-i,-2-j,2)>0 and sign(-i,-2-j,4)<0


def layers():
    tails = {j:{0} for j in range(9)}
    core = {j:{0} for j in range(9)}
    for j in range(3,-1,-1):
        tails[j]=parent(tails[j+1],tails[j+2],{0})
    for j in range(6,0,-1):
        core[j]=parent(core[j+1],core[j+2],tails[j])
    return tails,core


def main():
    f,c=layers()
    assert all(c[j]<=c[1] for j in range(1,7))
    small=[]
    for j in range(-12,28):
        for i in range(-35,36):
            if sign(i,j,2)>0 and sign(i-1,j,4)<0:
                small.append((i,j))
    assert small==[(-5,6)]
    roots=sorted(w for w in product(c[1],c[2],sums(f[0])) if window(w))
    options=sorted(set((1-mass(w)[0],-2-sum(w),2) for w in roots))
    assert len(roots)==8 and options==[(-5,6,2),(8,-13,2)]
    for n in c[1]-{0}:
        assert sign(const(n)+2,n-3)>=0
    # 1-2a^2-B_{2p+M}<3a-2
    for i,j,k in options:
        assert sign(3-i,-j-3,-2-k)<0
    # Source witness. Every high layer is retained until all its parents are processed.
    cells=[(h-2*k,k) for h in range(6,0,-1) for k in range(h//2+1)]
    trial=dict(zip(cells,[-1,-1,0,-1,0,0,-1,0,-1,2,-1,2,2,-4,-4]))
    hits=[]
    for (i,j),v in trial.items():
        t=(v,trial.get((i+1,j),0),trial.get((i,j+1),0))
        hit=-sum(t)
        assert hit in (0,1) and mass(t+(hit,)) in ((0,0),(1,0))
        hits.append(hit)
    assert (trial[1,0],trial[0,1],0) in roots
    return dict(isolating_interval=[A,A+1,D],first=small,
                tail=[sorted(f[j]) for j in range(4)],core=[sorted(c[j]) for j in range(1,7)],
                root_candidates=roots,values=options,witness=list(trial.values()),hits=hits)


if __name__=='__main__':
    print(json.dumps(main(),indent=1))
