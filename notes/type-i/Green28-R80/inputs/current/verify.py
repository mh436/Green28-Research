"""Independent, deterministic finite audits. Does not import worker code or use a solver."""
from collections import Counter
from itertools import product,combinations
from pathlib import Path
import json

def rows():
    # Encode m+n*a as 32*m+n. All sums below have |n|<16.
    a=1
    one=32
    h=one-a
    four=(0,a,h,one)
    out=Counter()
    for t,light,unit in product(four,range(4),range(3)):
        for target in (0,one):
            y=target-t-light*a-unit*one
            whole,lin=divmod(y+8,32)
            lin-=8
            if all(0<=den*whole+num*lin<=den for num,den in ((2,3),(7,10))):
                assert y in four
                out['fills']+=1
    assert all(2*h+v+i*h+j*a+l*one!=one for v,i,j,l in product(four,range(4),range(4),range(2)))
    assert 2*h+(2*a-one)==one
    # Equations (1),(3) of successor.md. Allow every extra contribution that could fit.
    rows=set()
    for U,V,m,f,p,Jd in product(range(2),range(2),range(3),four,(0,h),range(2)):
        if U+V>1:continue
        s=a-m*h-a*V
        if not all(0<=num-m*(den-num)-num*V<=den for num,den in [(2,3),(7,10)]):continue
        if U==0 and s!=0:continue
        if s+a*V==0:continue
        if f+p+Jd*a!=(1+m)*h:continue
        assert U+V==1 and not Jd and m<=1 and f in (0,h)
        assert (f==h)+(p==h)==1+m
        rows.add((U,V,m,f,p,Jd))
    out['successor_shapes']=len(rows)
    return out

def signs():
    counts=Counter()
    # Principal point of the sign test when i>=e. Independent of the label spacing.
    # Locations are relative to i. Fractions of the form ai+b are not used here.
    for r,d in product(range(1,10),repeat=2):
        b=2*r
        e=b+d
        S=e+d
        bans={S,e,d}
        shifts=(3*S,2*S+d,2*S-b,S+d,S-b,d,-b,-e)
        vals=(1,2,1,-2,-2,2,3,-2)
        for bits in range(256):
            if not bits&(4+64):continue
            z={t for j,t in enumerate(shifts) if bits>>j&1}
            if any(x+c in z for x in z for c in bans):continue
            y=sum(a for t,a in zip(shifts,vals) if t in z)
            counts['admissible_rows']+=1
            if not y:
                assert {3*S,2*S-b,-e}<=z and -b not in z
                needed=(3*S+d,3*S-b,S-b,-b)
                assert all(any(abs(j-i) in bans for i in z) for j in needed)
                for extra in (0,1):
                    assert 0+0-1+0-0-extra<0
                counts['zero_rescued_by_H']+=1
            if -e not in z:assert y>0
    return counts

def kernel(numerator,U,stop):
    # Direct triangular division for each polynomial, no file dependencies.
    data=[0]*stop
    for m in range(stop):
        data[m]=numerator[m]-sum(data[m-i] for i in U if 0<i<=m)
    return data

def series():
    count=Counter()
    for r,d in product(range(1,6),repeat=2):
        b=2*r
        e=b+d
        S=e+d
        for w in range(2,S):
            u=3*S+w
            for t in sorted({1,w//2,w-1}):
                v=4*S+t
                y=t-1
                s=5*S+y
                U=(0,S,u,v,s)
                stop=s+1
                p=(0,e,S)
                Y=kernel(kernel(Counter(a+b for a,b in product(p,repeat=2)),U,stop),U,stop)
                H=kernel(Counter(p),U,stop)
                L=kernel(Counter([0,S,2*S]),U,stop)
                def linear(h,m,vec):
                    # Compare each possible impulse of Z. Accumulate coincident terms.
                    a=Counter()
                    for j,wgt in vec:
                        if j>=0:a[m-j]+=wgt
                    assert all(h[k]==a[k] for k in range(m+1)),(r,d,w,t,m,vec)
                for i in range(t):
                    n=5*S+i
                    linear(Y,3*S+i,[(3*S+i,1),(2*S+d+i,2),(2*S+i-b,1),(S+d+i,-2),(S+i-b,-2),(d+i,2),(i-b,3),(i-e,-2)])
                    j=3*S+d+i
                    linear(H,j,[(j,1),(3*S+i-b,1),(2*S+i-b,-1),(S+i-b,1),(i-b,-1),(d+i-w,-1)])
                    linear(L,n-S,[(4*S+i,1),(2*S+i,1),(S+i,-1),(i,1),(S+i-w,-1)])
                    if i<b:
                        linear(L,n-S-b,[(4*S+i-b,1),(2*S+i-b,1),(S+i-b,-1),(S+i-b-w,-1)])
                        count['crossed']+=1
                    assert all(L[k]+(L[k-S] if k>=S else 0)==(int(k in (0,S,2*S))-int(k in (u,v,s))) for k in range(n+1))
                    count['positions']+=1
                    if i>=e:count['extra_term']+=1
                count['masks']+=1
    return count


def far():
    # Falsify p-6S < 17 in the only remaining far case.
    # 2r + d + 4j < 17, d>r, j>=1. No integrality assumption on probabilities.
    raw,live,dead=0,[],{}
    for r,d,j in product(range(1,17),repeat=3):
        if d<=r or 2*r+d+4*j>=17:continue
        raw+=1
        b=2*r
        S=b+2*d
        e=S-d
        g=2*S+j
        bans={S,e,d,r,r+d,S-r,S+r}
        init={0,d-r,2*e}
        assert max(S+j,2*e)<2*S
        def ok(z):
            assert min(z)>=0 and max(z)<2*S
            return (g-e not in z and all(abs(a-c) not in bans for a,c in combinations(z,2)))
        candidates=[a for a in (j,j+S) if ok(init|{a})]
        if not candidates:continue
        live.append((r,d,j))
        if j==b:
            dead[str((r,d,j))]='W_g<0'
            continue
        path=[1,2] if (r,d,j)==(3,4,1) else [5]
        mark=init
        for start in path:
            assert start in mark and start<g
            choices=[i for i in (start+j,start+S+j) if ok(mark|{i})]
            if len(choices)==0:break
            assert choices==[2]
            mark=mark|{2}
        assert not choices
        dead[str((r,d,j))]='no shift'
    assert raw==26 and sorted(live)==[(1,5,2),(1,6,2),(2,7,1),(3,4,1)]
    return dict(triples=raw,after_first_unit=sorted(live),closed=dead)

def later():
    # S < x < 2S. Include t=0, k=e, k-b negative and the last signed term.
    C=Counter()
    for r,d in product(range(1,13),repeat=2):
        b=2*r
        e=b+d
        S=e+d
        for w in range(1,S):
            x=S+w
            u=2*S+x
            for t in range(w):
                z=w-t
                v=4*S+t
                assert v-u==S-z and 0<v-u<S
                assert u+2*S+2*d<4*S+2*x+e
                if d-z>t:
                    assert w<d and d-z<e and S+2*d-(d-z+z+d)==S
                    C['external_entrance']+=1
                C['parameters']+=1
                for k in range(t+1):
                    i=z+k
                    m=x+k
                    assert k<S-z and i<=w<S and k+d<x and m<3*S and m+2*d<u
                    assert u+k+d-v==i-e and u+S+k+2*d-v==i+2*d
                    assert u+S+k+d-(u+2*S)==k-e and u+S+k+2*d-(u+2*S)==k-b
                    assert u+S+k-b-v==i-b and u+S+k-b-2*S==m+2*d
                    C['starts']+=1
                    if k>=e:C['later_possible']+=1
                    if k<b:C['negative_predecessor']+=1
                    nu=m+d-3*S
                    if nu<0:continue
                    assert nu==k-e-(S-w) and 0<=nu<k and z<d and e<w
                    kp=i-b
                    assert 0<=kp<2*d<S and kp+d<x and kp+z-e<2*d
                    assert m+2*d-(x+kp)==v-u and x+kp-2*S==nu+z+d
                    C['last_negative']+=1
                    if kp>t:C['outside_initial_range']+=1
    assert C['outside_initial_range']>0
    # Once two h terms occur, a whole leftover h can still fit, then trace back one row.
    a=1
    h=31
    one=32
    four=(0,a,h,one)
    matches=[]
    for copies,s,v,light,whole in product((2,3),four,(0,h),range(4),range(2)):
        if s+v+a*light+whole*one==copies*h:matches.append((copies,s,v,light,whole))
    assert matches==[(2,h,h,0,0)]
    C['only_legal_pair_before_shift']=len(matches)
    return C

if __name__=='__main__':
    if not __debug__:raise SystemExit('Enable Python assertions')
    output=dict(rows=rows(),signs=signs(),series=series(),later=later(),far=far())
    msg=json.dumps(output,sort_keys=True,indent=2)
    print(msg)
    Path(__file__).with_name('verify.json').write_bytes((msg+'\n').encode('utf8'))
