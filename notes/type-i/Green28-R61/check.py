"""Integer checks for the shifted row argument. Standard Python only."""
from itertools import product
from pathlib import Path
from collections import Counter
import hashlib,json,subprocess,sys

def add(*terms):
    return tuple(map(sum,zip(*terms)))
def sub(x,y):return tuple(i-j for i,j in zip(x,y))
def mul(x,y):
    z=[0]*5
    for i,a in enumerate(x):
        for j,b in enumerate(y):z[i+j]+=a*b
    for i in (4,3):
        z[i-3]+=z[i]; z[i-2]-=z[i]
    return tuple(z[:3])
def sign(v):
    if not any(v):return 0
    lo,hi=682,683
    assert lo**3+lo*10**6<10**9<hi**3+hi*10**6
    a,b,c=v
    t=[a*10**6+b*i*1000+c*j*j for i in (lo,hi) for j in (lo,hi)]
    if min(t)>0:return 1
    if max(t)<0:return -1
    raise ValueError(v)
one=(1,0,0);a=(0,1,0);zero=(0,0,0);h=sub(one,a)
ah=mul(a,h);aa=mul(a,a);delta=sub(aa,ah)
def rows():
    # Coefficients of 1,a,a^2. The three U shifts are always retained.
    B={-2:zero,-1:h,0:aa,1:zero,2:sub(h,delta),3:delta}
    for v in B.values():assert sign(v)>=0 and sign(sub(one,v))>=0
    small=[ah,ah,aa,a]
    for i,v in enumerate(small):
        assert add(v,*(B[i-t] for t in range(3)))==one
    assert add(ah,B[0])==a and sign(delta)>0
    assert sign(sub(sub(a,h),h))>0
    return dict(relaxed_B=[B[i] for i in range(-2,4)],omitted_first_sum=a,
                overflow=add(sub(one,ah),aa))
def main():
    root=Path('inputs')
    result=subprocess.check_output([sys.executable,'-I','-S','-B','column.py'],cwd=root)
    assert json.loads(result)==json.loads((root/'column.json').read_bytes())
    trace=json.loads(result)['two']['relaxed_word']
    # Follow the diagnostic word using the defining linear recurrences.
    logs=[]
    for i,m in enumerate(trace):
        pos=[(m>>j)&1 for j in range(8)]
        w,e,S,ee,eS,SS,b,bSS=pos
        f=[w+e+S,e+ee+eS,S+eS+SS]
        def prev(j):return sum(t[j] for t in logs[-2:])
        H=[v-prev(j) for j,v in enumerate(f)]
        Y=sum(H)-prev(3)
        L=w+S+SS-prev(4);v=b+ee+bSS-prev(5)
        if L<v:assert H==[0]*3 and not Y and not any(t[3] for t in logs[-2:])
        assert v>=0 and abs(L-v)<=1 and (L<0)==(i==8)
        logs.append(H+[Y,L,v])
    counts=Counter()
    for r in range(1,13):
        for d in range(1,18):
            if d==r:continue
            b=2*r;e=b+d;S=e+d
            for x in range(1,S//2):
                u=S+x
                for gap in range(b+min(r,d+2*x)):
                    mu=8*u;p=mu+gap;A=p+S-r
                    assert gap<mu+1-S-2*d and gap<b+d+2*x
                    if d<r:continue
                    lam=d-r
                    assert gap<b+d+2*x-lam
                    assert A-b-u<mu and A-3*u<mu
                    assert lam+x<S and lam+2*x<2*u-e
                    assert p+r+lam+x==p+d+x
                    assert p+r+S+lam+2*x==p+2*u-e
                    assert p+r+S+lam+3*x==p+3*u-S-e
                    assert A-b==p+r+2*lam
                    assert p-e+u==p+d+x and p-S+u==p+x
                    for j in (0,1):assert A-S-u-S*j+p+r+S*j==2*p-u
                    s=mu+b
                    assert A-s<S and p-s<r
                    counts['shift_tests']+=1
                # At equality a non-Z L slot survives.
                p=8*u+b+r
                assert p+S-r-(8*u+b)==S
                counts['boundary_L_S']+=1
    return dict(rows=rows(),indices=counts,external=json.loads(result),
                trace_H_Y_L_Lprev=logs)
if __name__=='__main__':print(json.dumps(main(),sort_keys=True,indent=2))
