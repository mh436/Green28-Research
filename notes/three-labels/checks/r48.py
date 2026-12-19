from pathlib import Path
import json,sys,hashlib,itertools,random
from collections import Counter
if not __debug__:
    raise RuntimeError("Use an interpreter with assertions enabled")
root=Path(__file__).resolve().parent
Z=(0,0,0)
I=(1,0,0)
A=(0,1,0)
H=(1,-1,0)
A2=(0,0,1)
def add(*vs):return tuple(map(sum,zip(*vs))) if vs else Z
def times(n,x):return tuple(n*i for i in x)
def sub(x,y):return add(x,times(-1,y))
def a(x):
    i,j,k=x
    return k,i-k,j
def sign(x):
    i,j,k=x
    det=i*((i-k)**2+j*(j-k))-k*(j*(i-k)+k*(j-k))+j*(j*j-k*(i-k))
    return (det>0)-(det<0)
def between(x,lower,upper):
    return sign(sub(x,lower))>=0 and sign(sub(x,upper))<0
def read(B,i):return B[i] if 0<=i<len(B) else Z
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def report(obj):
    data=(json.dumps(obj,sort_keys=True,indent=2)+'\n').encode()
    path=root/'r48.json'
    if path.exists():
        assert path.read_bytes()==data
        print("Exact replay OK",digest(path))
    else:sys.stdout.buffer.write(data)

def translated(U,V,B):
    t=V[0];m=len(U)-1
    mat=[[read(B,t+i-j) for j in U] for i in U]
    assert all(mat[i][j]==mat[m-j][m-i] for i in range(m+1) for j in range(m+1))
    assert all(mat[i][j]==Z for i in range(m) for j in range(i+1,m+1))
    row=[add(*r[:i]) for i,r in enumerate(mat)]
    E=[add(*[read(B,t+u-v) for v in V[1:]]) for u in U]
    # Exact full convolution in every selected row, even on signed inputs.
    C={}
    for v in U+V:
        for j,b in enumerate(B):
            C[j+v]=add(C.get(j+v,Z),b if v in U else a(b))
    for i in range(1,m+1):
        assert read(B,U[i])==Z and B[t]==H
        assert C[t+U[i]]==add(row[i],H,a(E[i]))
    gaps=[]
    for k in range(1,m+1):
        gap=sub(add(*row[m+1-k:]),add(*row[1:k+1]))
        block=add(*[mat[i][j] for i in range(k+1,m+1) for j in range(k)])
        assert gap==block
        if all(C[t+u]==I for u in U):
            assert gap==a(sub(add(*E[1:k+1]),add(*E[m+1-k:])))
        gaps.append(gap)
    return row,E,gaps,[C[t+u] for u in U]

def reflection():
    rng=random.Random(48)
    count=Counter()
    for mode in [1,2]:
        for r in range(2,8):
            for d in range(1,r):
                b=2*r;p=20*b;q=p+r;S=b+(2*d if mode==1 else d);D=p+q+S
                V=[p,p+S-d,p+S]
                low=[0]+([b] if mode==2 else [])+[4*b+1,5*b-1]
                U=sorted(set(low+[D-u for u in low]))
                n=4*D
                B=[Z]*(n+1)
                for i in range(q+1,n-q):
                    B[i]=(rng.randint(-2,2),rng.randint(-2,2),rng.randint(-2,2))
                B[0]=B[n]=I
                B[p]=B[n-q]=H
                for i in U[1:]:
                    B[i]=B[n-i]=Z
                for L,R in [(V,B),([D-v for v in reversed(V)],B[::-1])]:
                    _,_,g,_=translated(U,L,R)
                    count['orientation_'+str(mode)]+=1
                    count['cuts']+=len(g)
                assert B!=B[::-1]
    B=[Z]*30
    B[0]=I;B[10]=H;B[25]=A
    rr,ee,gg,C=translated([0,2,15,17],[10,12,13],B)
    assert C==[I]*4 and gg==[A,A,Z] and rr==[Z,Z,A,A]
    return dict(count=count,cut_example=dict(row=rr,E=ee,gaps=gg,C=C))

def row_catalog():
    out={}
    for F,G,J,K,P1,P2 in itertools.product(range(2),repeat=6):
        if P1+P2>1:continue
        for b1,b2 in itertools.product([Z,I],repeat=2):
            P=sub(b1,add(times(F+G,H),times(P1+P2,A)))
            if not between(P,Z,I) or (F and P!=Z) or (G and P1+P2):continue
            L=sub(b2,add(P,times(F+P1,A),times(J+K,H)))
            if not between(L,Z,H):continue
            out[F,G,P1,P2,J+K]=(P,L)
    assert len(out)==5
    return out

def global_patterns(rows):
    # Empty vertices have no edges. Each of A,R,G occurs on at most one
    # vertex, so at most three nonempty vertices need be represented.
    pool=[k for k in rows if any(k)]
    W=add(H,A2)
    sols=[];attempts=0
    for n in range(4):
        for labels in itertools.product(pool,repeat=n):
            if any(sum(i[k] for i in labels)>1 for k in (1,2,3)):continue
            if not between(add(*[rows[i][0] for i in labels]),A2,W):continue
            pairs=[(i,j) for i in range(n) for j in range(i,n)]
            for states in itertools.product(range(3),repeat=len(pairs)):
                attempts+=1
                deg=[[0,0] for i in range(n)]
                for (i,j),s in zip(pairs,states):
                    if s:
                        if i==j and any(labels[i][:2]):break
                        for v in {i,j}:deg[v][s-1]+=1
                else:
                    if all(max(d)<=1 and sum(d)==lab[-1] for d,lab in zip(deg,labels)):
                        sols.append((labels,states))
    assert len(sols)==4
    assert all(len(ls)==2 and s[1] and ls[0][0]+ls[1][0]==ls[0][1]+ls[1][1]==1 for ls,s in sols)
    return dict(attempts=attempts,solutions=sols)

def small_indices():
    # Local reads from the two actual unit columns 0,b. Other columns can
    # contribute an integer only. Exclude patterns violating Z gaps.
    c=Counter()
    for b in range(4,37,2):
        for d in range(1,b//2):
            for i in range(2*b):
                targets={i,i-d,i-b,i-b-d,i-2*b-d,i-b-2*d}
                pts=sorted(t for t in targets if t>=0)
                for mask in range(1<<len(pts)):
                    J={j for k,j in enumerate(pts) if mask>>k&1}|{0}
                    if any(j+t in J for j in J for t in (d,b,b+d)):continue
                    if any(j+b-2*d+d in J for j in J if j<b):continue
                    Q=lambda n:sum(n-t in J for t in (0,d,b+d))
                    for old in ([H] if Q(i-b) else [Z,I]):
                        x=add(old,times(Q(i),A))
                        if sign(sub(x,I))>0:continue
                        for val in ([sub(I,x)] if x!=Z else [Z,I]):
                            assert (val==A)==(i-b in J)
                            assert (val==H)==(i in J or i-d in J)
                            c['four_cell_checks']+=1
            for delta in range(b):
                for l in range(1,b):
                    rho=delta-l
                    if rho<l:continue
                    for eta in [delta,delta-2*l]:
                        z=2*rho-eta-d
                        if z<0:continue
                        assert 0<=z<b-d and 0<=eta<b
                        c['ordered_diagonals']+=1
                        if rho>=3*d:continue
                        i=b+rho
                        assert i-d<b+2*d and i-2*d<b+2*d and rho-2*d<d
                        assert delta-d<b-d and eta-d<b
                        c['index_windows']+=1
    assert all(add(times(2+n,H),times(m,A))!=I for n in range(4) for m in range(3))
    # If an unrestricted extra letter is inserted, the two-h contradiction fails.
    residue=sub(I,times(2,H))
    assert sign(residue)>0 and add(residue,H,H)==I and residue not in [Z,H,A,I]
    return dict(c,unrestricted_residue=residue)

def main():
    catalog=row_catalog()
    report(dict(cuts=reflection(),rows=sorted(catalog.items()),symmetry=global_patterns(catalog),checks=small_indices()))

if __name__=='__main__':main()
