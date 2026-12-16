"""Independent interface check of all 16 kinds of geometric/weight clauses.
Use literal meanings instead of discovery's clause IDs or SAT assignments.
"""
from itertools import product
from check import require

def checker(data):
    r,c,K=[data[k] for k in ("r","c","K")]
    names=data['names']
    ids={tuple(t):i for i,t in enumerate(names) if t}
    require(len(ids)+1==len(names) and names[0] is None,"unique symbols")
    A=[ids['a',i] for i in range(r)];B=[ids['b',j] for j in range(c)]
    allcells=list(product(range(r),range(c)))
    def kept(i,j):
        return (i,j) not in ((0,c-1),(r-1,0)) and 0<=i<r and 0<=j<c
    for tag,*v in names[1:]:
        if tag in ('a','b'):
            require(len(v)==1 and 0<=v[0]<(r if tag=='a' else c),'axis token')
        elif tag=='e':
            i,j,k,l=v;require(0<=i<k<r and 0<=l<j<c,'sum token')
        elif tag=='ge':
            i,j,h=v;require(kept(i,j) and i+j<h<=K-1-r-c+i+j,'level token')
        else:raise ValueError('unknown predicate')
    def eq(i,j,k,l):
        z,w=sorted(((i,j),(k,l)))
        return ids['e',*z,*w]
    def peers(i,j,exclude=-1):
        return [eq(i,j,k,l) for k,l in allcells if k!=exclude and (k-i)*(l-j)<0]
    def exact(i,j,k,l):
        return [-eq(i,j,k,l),*peers(i,j,k)]
    def real_rows(cells,flip):
        def orient(i,j):
            return (r-1-i,c-1-j) if flip else (i,j)
        lits=[]
        for a,b,k,l in cells:lits+=exact(*orient(a,b),*orient(k,l))
        return lits
    def level(z,h,sign):
        i,j=z
        require(kept(i,j),'corner level')
        if h<=i+j:
            require(sign==-1,'true literal');return []
        if h>K-1+i+j-r-c:
            require(sign==1,'true negative literal');return []
        return [sign*ids['ge',i,j,h]]
    def expect(rule):
        tag,*v=rule
        if tag=='unit':
            require(v[0] in (A[0],A[-1],B[0],B[-1]),'endpoint')
            return v
        if tag=='frac':
            require(v[0] in ('a','b'),'side')
            return [-w for w in (A if v[0]=='a' else B)[1:-1]]
        if tag in ('unitneq','capdist'):
            (i,j),(k,l)=v;e=eq(i,j,k,l)
            if tag=='unitneq':return [-A[i],-B[j],-e]
            require(abs(i+j-k-l)>K+1-r-c,'not outside full window')
            return [-e]
        if tag in ('mateA','mateB'):
            i,j=v;return [A[i] if tag=='mateA' else B[j],*peers(i,j)]
        if tag in ('first','last'):
            i,j=v
            require(0<i<r-1 and 0<j<c-1,'interior contact')
            if tag=='first':before,e=A[:i][1:]+B[:j][1:],eq(0,j,i,0)
            else:before,e=A[i+1:-1]+B[j+1:-1],eq(i,c-1,r-1,j)
            return [A[i],B[j],*[-x for x in before],e]
        if tag=='advance':
            z,w,h=v
            require((w[0]-z[0],w[1]-z[1]) in [(0,1),(1,0)],'edge')
            return level(z,h,-1)+level(w,h+1,1)
        if tag=='nest':
            z,h=v;return level(z,h+1,-1)+level(z,h,1)
        if tag in ('eqge','same'):
            e,z,w,h=v
            require(e==eq(*z,*w),'level with wrong equality')
            if tag=='eqge':return [-e]+level(z,h,-1)+level(w,h,1)
            return [e]+level(z,h,-1)+level(z,h+1,1)+level(w,h,-1)+level(w,h+1,1)
        if tag=='weight':
            i,j,k,l,u,w=v
            require(i!=k and i!=u,'two distinct rows')
            # Here the antecedent excludes every other mate of each cell.
            a,b=eq(i,l,k,j),eq(i,w,u,j)
            return [-A[k],-B[l],A[u],B[w],-a,-b]+[t for t in peers(i,l) if t!=a]+[t for t in peers(i,w) if t!=b]
        if tag=='square':
            require(r==4 and c in (9,10) and v[0] in (0,1),'four pairs')
            return real_rows([(0,1,1,0),(0,2,2,0),(2,2,3,1),(1,5,3,2)],v[0])+[B[c-6 if v[0] else 5]]
        if tag=='parallel':
            f,i=v
            require((r,c)==(4,9) and f in (0,1) and i==5081+f,'R27 parallel')
            eqs=real_rows([(0,5,2,3),(3,5,2,7),(2,8,3,7)],f)
            i,j,k,l,m,n=(1,8,3,5,2,6) if f else (2,0,0,3,1,2)
            return eqs+[-eq(i,j,k,l),-eq(i,j,m,n)]
        if tag=='lin':return v[0]  # the integer combination is checked in controls.py
        raise ValueError('unknown rule')
    def row(rule,clause):
        require(set(expect(rule))==set(clause) and len(set(clause))==len(clause),'literal set differs: '+rule[0])
    return row
