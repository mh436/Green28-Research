"""A second, independent enumeration. Pairs (i,j) are exact i+j*a."""
from itertools import product
import json

# Use the real root of X^3+X-1. Its rational isolation is independent of R66.
DEN=10**9
L=682327803
assert L**3+L*DEN**2<DEN**3<(L+1)**3+(L+1)*DEN**2
def sign(i,j,k=0):
    if i==j==k==0: return 0
    f=lambda m,q: min(m*L**q,m*(L+1)**q)
    lo=i*DEN**2+f(j,1)*DEN+f(k,2)
    hi=i*DEN**2-f(-j,1)*DEN-f(-k,2)
    assert lo>0 or hi<0
    return 1 if lo>0 else -1

zero=(0,0)
one=(1,0)
light=(0,1)
def add(*xs):
    return tuple(map(sum,zip(*xs)))
def valid(x):
    return sign(x[0]-1,x[1])<=0
def close(xs):
    # Keep the exact endpoint 1 until completing each real row.
    q=[zero]
    for x in q:
        for y in xs:
            w=add(x,y)
            if valid(w) and w not in q:q.append(w)
    return sorted(q)
def children(d1,d2,tail):
    vals={}
    for c in product(d1,d2,close(tail),[zero,light]):
        w=add(*c)
        if not valid(w):continue
        out=zero if w==zero else (1-w[0],-w[1])
        vals.setdefault(out,[]).append(c)
    return vals

def run():
    tail={j:{zero} for j in range(9)}
    core={j:{zero} for j in range(9)}
    for i in range(2,-1,-1):tail[i]=children(tail[i+1],tail[i+2],[zero])
    for i in range(6,0,-1):core[i]=children(core[i+1],core[i+2],tail[i])
    roots=[]
    for triple in product(core[1],core[2],close(tail[0])):
        i,j=add(*triple)
        if sign(1-i,-2-j,2)>0 and sign(-i,-2-j,4)<0:
            roots.append([v[1] for v in triple])
    assert sorted(roots)==[[-4,-4,0],[6,3,2]]
    wrong=next(k for k in core[2] if k[1]==-4)
    assert not any(add(wrong,*extra)==one for extra in product(
                    core[3],close(tail[1]),(zero,light)))
    # A spurious complement if H3 still has a third h available.
    assert add(wrong,(-2,3),light)==one
    def opt(h,n):
        return sorted([list(y[1] for y in x) for z,options in core[h].items()
                       if z[1]==n for x in options])
    big=opt(1,6)
    assert big==[[-4,-2,0,0],[-4,-1,-1,0],[-4,0,-2,0]]
    assert opt(2,-4)==[[2,2,0,0]]
    assert opt(4,2)==[[-1,-1,0,0]]
    z12={n[1] for n,options in core[5].items() if any(c[0][1]==-1 for c in options)}
    z11={n[1] for n,options in core[3].items()
         if any(c[0][1]==2 and c[1][1] in z12 for c in options)}
    assert z12=={0,1} and z11=={-2}
    assert not [t for t in big if t[2] and t[1] in z11]
    assert [tuple(y[1] for y in x) for n,options in tail[0].items()
            if n[1]==2 for x in options]==[(-1,-1,0,0)]
    # Enumerate the high common cells as a separate control. Only project at the end.
    order=[(h-2*k,k) for h in (6,5,4) for k in range(h//2+1)]
    highs=[{}]
    early=[{}]
    for i,j in order:
        def extend(rows):
            for row in rows:
                for a in (zero,light):
                    w=add(row.get((i+1,j),zero),row.get((i,j+1),zero),a)
                    if valid(w):
                        yield row|{(i,j):zero if w==zero else (1-w[0],-w[1])}
        highs=list(extend(highs))
        early=list({tuple(v for k,v in row.items() if k[0]+2*k[1]<6):row
                    for row in extend(early)}.values())
    front=lambda seq:{tuple(row[k] for k in [(0,2),(1,2),(2,1),(3,1),(4,0)]) for row in seq}
    sizes=[len(highs),len(front(highs)),len(front(early))]
    assert sizes==[556,160,18]
    return dict(heights=[sorted(v[1] for v in core[h]) for h in range(1,7)],
                roots=sorted(roots),surviving_v_complements=0,six=big,
                z12=sorted(z12),z11=sorted(z11),surviving_common_cells=0,
                high_tables_frontier_premature=sizes)

if __name__=='__main__':
    print(json.dumps(run(),indent=1))
