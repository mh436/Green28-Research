"""Independent finite control by splitting the two border cells of a full row.
Only the old R34 second contact before 2p is used, not the new gap/units."""
from collections import defaultdict
from rows import require

def replay(p,rows):
    nil=(0,)*8
    moves=defaultdict(list)
    for m in [nil,*map(tuple,rows)]:
        for u in (-1,0,1):
            for v in (-1,0,1,2,3):
                z=list(m)
                if u>=0:z[4*u]-=1
                if v>=0:z[v]-=1
                if min(z)>=0:moves[tuple(z)].append((u,v))
    stop=4*p+1
    bins=[[0]*8 for _ in range(2*stop+1)]
    counts=[0]*(stop+1)
    L=[];R=[]
    def visit(n,joint):
        counts[n]+=1
        if n>=stop:return
        for u,v in moves.get(tuple(bins[n]),()):
            if (n<p and u==1) or (n==p and u!=1):continue
            new=joint or (p<n<2*p and u==1 and v==1)
            if n==2*p-1 and not new:continue
            if u>=0:
                L.append((n,u*4))
                for j,k in R: bins[j+n][4*u+k]+=1
            if v>=0:
                R.append((n,v))
                for j,k in L: bins[j+n][k+v]+=1
            visit(n+1,new)
            if v>=0:
                for j,k in L: bins[j+n][k+v]-=1
                R.pop()
            if u>=0:
                for j,k in R: bins[j+n][4*u+k]-=1
                L.pop()
    visit(1,False)
    require(not counts[stop],'old-only search cutoff reached')
    return dict(p=p,counts=counts,last=max(j for j,z in enumerate(counts) if z))
