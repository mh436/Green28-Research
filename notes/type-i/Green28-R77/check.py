"""R77. Integer coefficient and finite-obstruction checks, Python standard library."""
import json
from collections import Counter
from itertools import product

def par(r,d):
    return 2*r,2*r+d,2*r+2*d

def banned(r,d):
    b,e,S=par(r,d)
    return {d,e,S,r,r+d,S-r}

def small():
    # m=t+A, R0=r+m. rho has no a priori bound.
    unbounded=[]
    residual=[]
    counts=Counter()
    for r,t,A in product(range(1,6),repeat=3):
        R=r+t+A
        if R>=8 or t==r or t%A==0 or A==2*r:continue
        witnesses=[v for v in (r,R,R+r) if v%A==0]
        assert witnesses
        unbounded.append([r,t,A,witnesses[0]])
        for rho in range(1,2*r+1):
            d=rho+t+A
            b,e,S=par(r,d)
            x=S-rho
            assert e<x<S
            I=set(range(0,d,A))
            counts['rho_le_2r']+=1
            if rho in I or rho-r in I or any(v in I for v in (r,R,R+r)):continue
            plus={0,x,t,t+b,S+e+t}
            minus=I|{x+j for j in I}|{S+2*d}
            ban=banned(r,d)
            # No mixing the two directions.
            collisions=[(label,z,j,z-j) for label,s in (('+',plus),('-',minus))
                        for z in sorted(s) for j in sorted(s) if z-j in ban]
            assert collisions or r==d
            residual.append([r,t,A,rho,collisions])
    assert len(unbounded)==8
    assert sorted(a[:4] for a in residual)==[[1,2,4,2],[2,1,3,1],[3,1,2,1],[4,1,2,1]]
    return dict(big_rho=sorted(unbounded),small_rho=counts,after_divisibility=residual)

def large():
    out=[]
    for r,d in product(range(1,7),repeat=2):
        b,e,S=par(r,d)
        if r==d or S>12:continue
        for w in range(1,(15-S)//2+1):
            x=S+w
            assert x<2*S and S+2*w<16
            ban=banned(r,d)
            if w in (r,b) or abs(2*d-w) in ban:continue
            if w>=e:
                assert (r,d,w)==(1,2,4)
                assert b==d and 2*S+b-x==e
                out.append([r,d,w,'short choice at 0'])
            else:
                # t>0, Z_t=1, Z_{t-w}=0, Z_x=1.
                possible=[t for t in range(1,d+w)
                          if t!=w and t not in ban and x-t not in ban]
                assert not possible
                out.append([r,d,w,'contact'])
    assert len(out)==5
    far=[]
    for r,d in product(range(1,6),repeat=2):
        b,e,S=par(r,d)
        if not (d>r and S+r<12):continue
        assert d-r in banned(r,d) or 2*e-(d-r) in banned(r,d)
        far.append([r,d])
    return dict(x_large=out,g_large_compensation=far)

def convolution(a,b,stop):
    c=Counter()
    for i,f in a.items():
        for j,g in b.items():
            if i+j<stop:c[i+j]+=f*g
    return c

def divide(a,U,stop):
    q=Counter()
    for k in range(stop):
        q[k]=a[k]-sum(q[k-t] for t in U if t)
    return q

def expansions():
    # Verify the linear operators on independent formal Z coefficients.
    n=Counter()
    for r,d in product(range(1,6),repeat=2):
        b,e,S=par(r,d)
        for x in range(e+1,S+e):
            if x==S:continue
            rho=S-x
            u=2*S+x
            for tail in ([4*S],[4*S+1,4*S+3]):
                U=[0,S,u]+tail
                stop=4*S+min(S,x)
                P=Counter([0,e,S])
                f=divide(divide(convolution(P,P,stop),U,stop),U,stop)
                l=divide(Counter([0,S,2*S]),U,stop)
                for y in range(min(S,x)):
                    ga=rho+y
                    i=3*S+y
                    j=4*S+y
                    def identity(poly,k,terms):
                        other=Counter()
                        for index,val in terms:
                            if index>=0:other[k-index]+=val
                        assert all(poly[m]==other[m] for m in range(k+1))
                    identity(l,i,[(i,1),(S+y,1),(y,-1),(ga,-1)])
                    identity(l,j,[(j,1),(2*S+y,1),(S+y,-1),(y,1),
                                  (S+ga,-1),(ga,1)]+[(j-t,-1) for t in tail])
                    identity(f,2*S+y,[(2*S+y,1),(S+d+y,2),(S+y-b,1),
                                      (d+y,-2),(y-b,-2),(y-e,2)])
                    n['rho_positive' if rho>0 else 'rho_negative']+=1
                    if ga<0:n['gamma_negative']+=1
                    if y<b:n['cross_4S']+=1
    return n

ZERO=(0,0)
ONE=(1,0)
H=(1,-1)
A=(0,1)
def add(*pairs):
    return tuple(map(sum,zip(*pairs)))

def exact_rows():
    # c_{x+k}, c_{S+x+k}, one common marker, two other markers,
    # integer residuals, and the number of late h at Q+u+k.
    good=[]
    for c1,c2 in product((ZERO,ONE,H,A),repeat=2):
        for z,y1,y2,b1,b2 in product(range(2),repeat=5):
            for nh in range(4):
                row1=add(c1,c2,(b1,z+y1+y2))
                row2=add(H,c2,(b2,z),(nh,-nh))
                if row1 not in (ZERO,ONE) or row2!=ONE:continue
                assert c1==H and not (y1 or y2 or b1 or b2 or nh)
                good.append((z,c2))
    assert len(good)==2
    # Test the cutoffs for the third and the last row, not the theorem itself.
    cnt=Counter()
    for r,d in product(range(1,9),range(3,14)):
        b,e,S=par(r,d)
        for rho in range(1,d-1):
            for t in range(1,d-rho):
                x=S-rho
                u=2*S+x
                v=4*S+t
                K=x-d
                for k in range(x):
                    assert k-K==2*S+k+d-u<d
                    assert k-e==k+d-S<d
                    assert x+k+d<u and u+S+k+d<4*S+2*x+r+d
                    assert k+d+u-v<d
                    assert k+d+u+S-v==k+d-rho-t<S+d
                    assert k+d+u+S-(u+2*S)==k-e<d
                    cnt['total']+=1
                    if k>=K:cnt['third_reads_q_or_later']+=1
                    if k>=e:cnt['last_may_have_extra']+=1
                    if k+d-rho-t>=S:cnt['v_read_ge_S']+=1
    return dict(allowed=good,cutoffs=cnt)

def control(old):
    # Selected necessary conditions are insufficient. Force all other entries
    # up to q-1 to zero. Complete each possible empty row with zero, not one.
    r,d,rho,t=(1,21,14,2) if old else (1,36,24,2)
    b,e,S=par(r,d)
    x=S-rho
    u,v=2*S+x,4*S+t
    step=d-rho-t
    Z=set(range(0,2*x,step))|{S+2*d+k for k in range(0,x,step)}
    plus={0,t,t+b,x,S+e+t}
    U={0,S,u,v}
    ban=banned(r,d)|{i-j for i in U for j in U if i>j}
    for mask in [Z,plus]:
        assert not {i-j for i in mask for j in mask}&ban
    hits=[i for i in sorted(Z) if i-(S+r) in Z]
    assert bool(hits)==old and not any(i-(S+r) in plus for i in plus)
    marks=sorted(k for k in Z if k<x)
    for k in marks:
        assert k+x in Z and not {k-rho,k-(x-d),k+x+d}&Z
        assert (k+d-rho-t in Z)+(k-rho-t in Z)==1
    # Every light slot in the computed range reads below q.
    q=500 if old else 700
    bad=213 if old else 358
    assert bad<q
    D=2*q-r+S
    U=U|{D-i for i in U}
    assert min(i for i in U if i>v)>q+bad
    B={i:ONE for i in Z}
    for i in range(q):
        assert sum(i-j in B for j in U)<=1
    data=[]
    for i in range(bad+1):
        pieces=[(w,B[q+i-w]) for w in sorted(U) if q+i-w in B and B[q+i-w]!=ZERO]
        light=sum(i-j in Z for j in (0,d,S))
        total=add((0,light),*(value for _,value in pieces))
        if i==bad:
            assert pieces==[(S,A),(u,A),(v,H)] and total==(1,1)
            break
        # Outside the two-predecessor segment, 2h and 2a-1 can occur.
        # For any affine entry, bound both ends of 2/3 < a < 7/10.
        assert all(0<=den*total[0]+num*total[1]<=den for num,den in [(2,3),(7,10)])
        if old and i==153:assert total==(2,-2)
        B[q+i]=ZERO if total==ZERO else (1-total[0],-total[1])
    for k in marks:
        sample=[B[q+d+k+j] for j in (0,S,2*S,u,u+S,x)]
        assert sample==[H,A,H,ZERO,ZERO,H]
        data.append(k)
    return dict(S_plus_r_hits=hits,short_selected=sorted(plus),long_prefix=sorted(Z),anchors=data,
                q=q,first_failure=q+i,row_terms=pieces,mass=total)

if __name__=='__main__':
    print(json.dumps(dict(small=small(),large=large(),formal=expansions(),
                          rows=exact_rows(),first_control=control(True),relaxation=control(False)),sort_keys=True,indent=2))
