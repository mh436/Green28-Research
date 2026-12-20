"""Independent checks of the unbounded control family and the extra supply test."""
from collections import Counter
from itertools import product,combinations
from pathlib import Path
import json
def control(limit=120):
    counts=Counter()
    for n in range(2,limit+1):
        r,d=3*n,2*n
        e=2*r+d
        S=e+d
        x=2*S
        p=10*S
        D=2*p+r+S
        u=4*S
        v=u+S-1
        w=u+S+n-1
        left=[0,S,u,v,w]
        U=sorted(left+[D-t for t in left])
        shifts=[t for t in U if t>u]
        assert [t for t in shifts if t<=v+S+d]==[v,w]
        assert all(t-s>=S+e for s,t in zip(U,U[3:]))
        assert not set(U).intersection((p,p+e,p+S))
        bans={S,d,e,r,r+d,S-r,S+r}|{j-i for i,j in combinations(U,2)}
        Z=set(range(n))|set(range(S+2*d,S+2*d+n))
        assert not any(k+a in Z for a in bans for k in Z)
        G=Counter(i+j for i in (0,S,2*S) for j in Z)
        L=[]
        J=[]
        for k in range(u+2*S):
            J.append(int(k in Z)-(J[k-S] if k>=S else 0))
            L.append(G[k]-sum(L[k-j] for j in U if 0<j<=k))
        table={}
        for k in sorted(i for i in Z if i<min(S,e+v-u)):
            args=[S+k+u-t for t in shifts]
            assert J[x+k]==1
            assert not any(t+d in Z or t-e in Z for t in args)
            mark=[t for t in args if t in Z]
            assert len(mark)==1
            assert L[u+k]==0 and L[u+S+k]==-1
            table[k]=mark[0]
            counts['checked_starts']+=1
        path=[]
        k=0
        while k not in path:
            path.append(k)
            k=table[k]
        assert k==0 and path==list(range(n))
        straight=sum(int((b-a)*(c-b)>0) for a,b,c in zip([path[-1]]+path[:-1],path,path[1:]+[0]))
        assert straight==n-2
        l=v+S-w
        assert l==9*n and l not in Z and l+d not in Z
        counts['impossible_at_v']+=1
        counts['forced_external_rows']+=straight
    return counts

def patterns():
    # Exact basis (1,h). h belongs to (3/10,1/3).
    h=(0,1);a=(1,-1);zero=(0,0);one=(1,0)
    def values(small,prev):
        x,y=prev
        s=(x+small,y-small)
        if s==zero:return (zero,one)
        if s in (h,a,one):return ((1-s[0],-s[1]),)
        return ()
    C=Counter()
    # Delta >= S+e but <2S+d. Read Delta-2S, Delta-S and Delta.
    # i,j,k,l denote marks at Delta-2S, Delta-S-e, Delta-S, Delta-e.
    for i,j,k,l in product((0,1),repeat=4):
        if i+j+k>1 or k+l>1:continue
        for prev in ((h,) if i else (zero,one)):
            for first in values(i+j+k,prev):
                for last in values(k+l,first):
                    if last==one: continue
                    if last==a:assert j and first==h
                    if last==h:assert l
                    C['short_ordinary']+=1
    # A long row c_l=h with -d<=l<S, full contribution from previous ordinary slot permitted.
    for i,j,k in product((0,1),repeat=3):
        if i+j+k>1:continue
        for prev in ((h,) if i else (zero,one)):
            if h in values(i+j+k,prev):
                assert j+k==1
                C['long_h']+=1
    assert C['short_ordinary'] and C['long_h']
    return C
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    out=json.dumps(dict(family=control(),patterns=patterns()),sort_keys=True,indent=2)
    Path(__file__).with_suffix('.json').write_bytes((out+'\n').encode())
    print(out)
