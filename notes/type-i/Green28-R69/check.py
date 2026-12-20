"""Integer controls for R69. Relaxed words retain necessary, not sufficient, constraints."""
from itertools import product, combinations
from collections import Counter
import json

# Bits at the offsets 0, e, S, 2e, M, 2S. Return the three T bits and G.
def read(v):
 z,a,b,c,d,e=[(v>>i)&1 for i in range(6)]
 return (z+a+b,a+c+d,b+d+e),z+b+e
def opt(n):
 return [v for v in range(1<<n) if max(read(v)[0])<2]
def solve(tag, use_empty=True):
 # node 0..3 means z,J,K,mu, 4,5 mean w,u+w. tag 0: absent, 1: w>=0, 2: w<0
 a0=opt(2);a1=opt(6);a2=opt(6)
 kids=[[],[0],[1,4],[2,5],[],[4]]
 paths=[0,4,1,5,2,3]
 terms=[]
 def go(w,H,Y,L):
    if len(L)==6:
        terms.append(tuple(w[i] for i in paths))
        return
    i=paths[len(L)]
    choices=[a0,a1,a2,a2,a0 if tag==1 else [0],a1 if tag else [0]][i]
    for v in choices:
        if any(v&w[t] for t in kids[i]):continue
        if i==1 and v&w[4]:continue # i1-i4 = u+g = v-u
        if i==2 and v&w[5]:continue # also v-u
        t,g=read(v)
        h=tuple(m-sum(H[c][n] for c in kids[i]) for n,m in enumerate(t))
        l=g-sum(L[c] for c in kids[i])
        y=sum(h)-sum(Y[c] for c in kids[i])
        if (l<0)!=(i==3):continue
        if use_empty and i in (2,3,5) and y:continue
        if use_empty and i==3 and any(h):continue
        if i==3 and l!=-1:continue
        go(w|{i:v},H|{i:h},Y|{i:y},L|{i:l})
 go({},{},{},{})
 return terms

def critical(limit):
    tally=Counter()
    boundary={}
    for r,d in product(range(1,limit+1),repeat=2):
        b=2*r; e=b+d; S=e+d
        for x in range(1,S):
            u=S+x
            p=5*u+b+1
            tally['indices']+=1
            assert x!=1 or (r+d)%x==0
            assert [t for t in range(3*u,3*u+4) if p+u-t>=t+b+1]==[3*u]
            assert p+u-3*u==3*u+b+1
            assert 2*u+b<3*u and 2*u+b==3*u+b-u
            if 2*x<=S:continue
            M=S+e;R=p+M
            assert p>2*u+S and R<7*u
            assert M+u<=R-3*u==3*u+b+e-x+1<p
            for z in range(e-x+2):
                assert z<=r and x+z<=S
                if x+z==S:
                    tally['J_at_2S']+=1
                    continue
                if not z or z==r:continue
                for k,sigma in [(z,0),(x+z,1)]:
                    assert 2*e+k<2*u and k-2*d<b and k-x-r<0
                    assert x+2*z-k+sigma>1
                    if k>e:
                        tally['nonnegative_3e']+=1
                        assert k-e==1
                        boundary.setdefault('cannot_drop_3e',[r,d,x,z,k])
                tally['positive_inner_z']+=1
    assert tally['J_at_2S']>0 and boundary
    return [dict(tally),boundary]


def cap(require_u_difference):
    # L_K=1 is fixed. The lower row gives L_I>=1 and Y_I>0.
    rows=[]
    for left,mid,right,LI,LKb in product(range(2),range(2),range(2),(1,2),(1,2)):
        if left and require_u_difference:continue
        if left*mid or right*mid:continue
        if LI+LKb<=left+mid+right:rows.append([left,mid,right,LI,LKb])
    return rows


if __name__=='__main__':
    table=[solve(tag) for tag in range(3)]
    assert table==[[(1,0,4,0,32,0)]]*3
    assert not cap(True) and cap(False)==[[1,0,1,1,1]]
    params,control=critical(32)
    print(json.dumps(dict(limit=32,indices=params,boundary=control,
                          relaxed_terminal_words=table,without_unit_difference=cap(False),
                          with_unit_difference=cap(True)),indent=2))
