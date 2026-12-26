"""Cross-checks separate from the sign proof and counterexamples to weaker premises."""
from pathlib import Path
import sys,json
from itertools import product
from hashlib import sha256
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parent/'Green28-R102'))
import check as c
if not __debug__:raise RuntimeError("Assertions required")

# Direct real-mask formula, without the gram coefficient collector.
def vec(m,n,r):
    P=m*(n+r)+n*n+n*r+r*r
    def dual(v):return m*m+v*v,-m*v,v*v
    return [(m**3+m*n*n+n**3,0,0),(m**3+m*r*r+r**3,0,0),(m*P,0,0),(n*P,0,0),
            c.sc(dual(n),n),c.sc(dual(n),r),c.sc(dual(r),r),c.sc(dual(r),n)]

def gram_grid(H):
    # Bidegrees <= 6. Each rational input is in the integral cubic order.
    for u,v in product(range(-3,4),repeat=2):
        x,y=vec(1,u,v),vec(1,v,u)
        val=c.dot([c.dot(row[1:],x) for row in H[1:]],y)
        assert val==c.N
def checked_inputs():
    source=json.loads((home/'inputs/history.json').read_text())
    for key,info in source['sources'].items():
        p=home/'inputs'/(key+'.txt')
        assert sha256(p.read_bytes()).hexdigest()==info['utf8_lf']
        assert len(p.read_text('utf8').splitlines())==info['lines'][1]
    return source['verified']
def controls():
    old=json.loads((home.parent/'Green28-R102/score.json').read_text())
    new=json.loads((home/'extra.json').read_text())
    cross=json.loads((home/'inputs/certificates.json').read_text())
    assert [(d['lo'],d['hi']) for d in cross]==[(2,2),(3,3),(4,5),(6,8),(9,0)]
    assert [d['score'] for d in cross]==[d['score'] for d in new[:2]+old]
    matrices=[c.read(d['score']) for d in cross+new[2:]]
    for H in matrices:gram_grid(H)
    # The first row must be impossible over the actual integer coordinates.
    H=matrices[2]
    gap=c.integral(H,[1,0,0,1,-1,0,0,-1,-1])
    assert c.sign(gap)<0
    # Here the row is integral but w=1+b lies outside the three-position bound.
    weak=[1,1,2,1,0,1]; x=[c.add(*(c.sc(a,i) for a,i in zip(r,weak,strict=True))) for r in c.fixed(0,0)]
    assert x[6]==c.add(c.I,c.b) and c.sign(c.sub(c.sc(x[6],2),c.sc(c.b,3)))>0
    assert c.sign(c.sub(c.sc(c.b,2),x[6]))>0
    score=c.form(H,x);assert c.sign(score)<0
    out_of_range=c.sc(c.dot(matrices[-1][0][1:],vec(6,3,3)),2)
    assert c.sign(out_of_range)>0
    # A signed auxiliary factor example, not a binary product.
    # G=1+x, L=1+x^5, T=x^2, T*=x^3, W/V=x. C=G*N0, H=1/G^2.
    def conv(f,g):
        z=[0]*(len(f)+len(g)-1)
        for i,a in enumerate(f):
            for j,b in enumerate(g):z[i+j]+=a*b
        return z
    def times(*f):
        z=[1]
        for g in f:z=conv(z,g)
        return z
    def add(*f):return [sum(r[i] for r in f if i<len(r)) for i in range(max(map(len,f)))]
    def norm(u,v):return add(times(u,u,u),times(u,v,v),times(v,v,v))
    G=[1,1];L=[1,0,0,0,0,1];T=[0,0,1];R=[0,0,0,1]
    U=times(L,G);V=times(T,G);W=times(R,G);C=times(G,norm(L,T))
    assert U==U[::-1] and W+[0,0]==(V+[0,0,0])[::-1]
    assert norm(U,V)==times(C,G,G) and max(C)>1
    for i in range(4):
        for j in range(4-i):
            f=times(G,*([T]*i+[R]*j+[L]*(3-i-j)))
            assert times(G,G,f)==times(*([V]*i+[W]*j+[U]*(3-i-j)))
    return dict(archive_hashed_files=checked_inputs(),compared_audit_scores=len(cross),
                gram_grid_points=len(matrices)*49,relaxed_hole=gap,oversize_w=score,
                outside_tail=out_of_range,denominator_example=dict(C=C,denominator=times(G,G),columns=10))
if __name__=='__main__': print(json.dumps(controls(),indent=2))
