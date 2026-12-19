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
def sign(x):
    i,j,k=x
    det=i*((i-k)**2+j*(j-k))-k*(j*(i-k)+k*(j-k))+j*(j*j-k*(i-k))
    return (det>0)-(det<0)
def between(x,lower,upper):
    return sign(sub(x,lower))>=0 and sign(sub(x,upper))<0
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def report(obj):
    data=(json.dumps(obj,sort_keys=True,indent=2)+'\n').encode()
    path=root/'r49.json'
    if path.exists():
        assert path.read_bytes()==data
        print("Exact replay OK",digest(path))
    else:sys.stdout.buffer.write(data)


def rows():
    # J,F,G,H,K,A,R in the note. A and H in Python denote the weights.
    answers=[]
    for J0,F,G,H0,K,A0,R in itertools.product(range(2),repeat=7):
        if A0+R>1:continue
        for r,s in itertools.product((I,Z), repeat=2):
            P=sub(r,add(times(F+G,H),times(J0+A0+R,A)))
            L=sub(s,add(P,times(H0+K+J0,H),times(F+A0,A)))
            if not between(P,Z,add(H,A2)) or not between(L,Z,H):continue
            if (J0 or F) and P!=Z or G and (A0 or R):continue
            answers.append((''.join(str(j) for j in [J0,F,G,H0,K,A0,R]),P,L))
    return answers

def graphs(catalog,limit=True):
    rowsByKey={k:p for k,p,L in catalog}
    counter=Counter()
    keep=[]
    def matching(pool):
        if not pool:
            yield ()
            return
        i=pool[0]
        for j in pool:
            rest=tuple(k for k in pool if k not in (i,j))
            for m in matching(rest):yield ((i,j),)+m
    active=sorted(k for k in rowsByKey if '1' in k[:5])
    for n in range(4 if limit else 5):
      for S in itertools.combinations_with_replacement(active,n):
        if sum(int(k[0]) for k in S)>2:continue
        if sum(int(k[-1]) for k in S)>1:continue
        for alpha in range(2):
            total=add(times(alpha,H),*(rowsByKey[i] for i in S))
            if not between(total,A2,add(H,A2)):continue
            counter["row_multisets_with_mass"]+=1
            for mats in itertools.product(*(matching(tuple(i for i,k in enumerate(S)
                                             if k[col]=='1')) for col in range(5))):
                counter["symmetric_matchings"]+=1
                used=[e for m in mats for e in m]
                if len(used)!=len(set(used)):continue
                keep.append(dict(labels=S,alpha=alpha,edges=mats))
    return dict(counter),keep

def geometry():
    stats=Counter()
    for b in range(4,43,2):
     for d in range(1,b//2):
      for l in range(1,b):
       # Minimal u obeying the two lower bounds on u and v.
       u=min(4*b,max(3*b+4*d+3,4*b+4*d+2-l))
       for t in range(2*d):
           J=2*b+t-l-d
           assert J-d<min(2*b,u-2*b)
           if t<l+d: assert J<min(2*b,u-2*b)
           assert 2*b+t<u and u+b+t-d-b<u+d
           stats["bounds"]+=1
           if t>=l+d:
               s=t-l-d
               assert J==2*b+s and u>=4*b and 0<=s<d-l
               stats["high_read_overrun"]+=1
    return stats

def cells():
    stats=Counter()
    for b in range(4,23,2):
        for d in range(1,b//2):
            g=b+2*d
            for j in range(-b,g):
                pool=sorted({i-sh for i in [j-b,j,j+b] if i>=0
                             for sh in (0,d,b+d) if i>=sh})
                for m in range(1<<len(pool)):
                    S={pos for k,pos in enumerate(pool) if m>>k&1}|{0}
                    if any(i+h in S for i in S for h in (d,b,b+d)):continue
                    if any(i+b-d in S for i in S if i<g):continue
                    jfghk=tuple(int(i in S) for i in (j-b,j,j-d,j+b,j+b-d))
                    J0,F,G,H0,K=jfghk
                    # For a predecessor of zero the row may be empty, or
                    # its entire mass may come from the leading coefficient.
                    states=[[]]
                    for i in (j-b,j,j+b):
                        more=[]
                        for st in states:
                            if i<0: vals=[Z,I]
                            else:
                                mass=add(st[-1] if st else Z,
                                         times(sum(i-sh in S for sh in (0,d,b+d)),A))
                                vals=[] if sign(sub(mass,I))>0 else [sub(I,mass)]
                                if mass==Z:vals.append(Z)
                            for v0 in vals:more.append(st+[v0])
                        states=more
                    for _,c0,c1 in states:
                        stats["admissible_local_reads"]+=1
                        stats["with_j_at_least_b"]+=int(j>=b)
                        assert sum(jfghk)<=1
                        assert (c0 if c0!=I else Z)==add(times(J0,A),times(F+G,H))
                        assert (c1 if c1!=I else Z)==add(times(F,A),times(J0+H0+K,H))
    return stats

def W_shapes():
    # Compare truncated division by U and U^2 to the hand expansions.
    # Local masks used here need not come from a factorization.
    stats=Counter();negative=None
    rng=random.Random(49)
    for b in range(4,25,2):
     for d in range(1,b//2):
      g=b+2*d
      for j in range(2*b+d):
        top=2*b+j
        for trial in range(3):
            bits={i for i in range(top+1) if rng.random()<0.25}
            bits.add(j)
            bits-={j-b,j-d,j-b-d}
            if j>=2*b:bits.discard(j-2*b)
            extra=set()
            if j>=2*b:
                if trial==2: extra={top}
                if trial==1: extra=set(range(4*b,top+1))
            unit=[b]+sorted(extra)
            val=lambda i: int(i in bits)
            W=[];V=[];Y=[]
            for n in range(top+1):
                W.append(sum(val(n-k)-val(n-k-g) for k in (0,b,2*b))
                         - sum(W[n-k] for k in unit if k<=n))
                # V=Q Z/U, Y=Q V/U.
                V.append(sum(val(n-k) for k in (0,d,b+d))
                         - sum(V[n-k] for k in unit if k<=n))
                Y.append(sum(V[n-k] for k in (0,d,b+d) if k<=n)
                         - sum(Y[n-k] for k in unit if k<=n))
            assert Y[j]==1+val(j-2*d)
            rhs=val(top)+1-val(j+b-2*d)-val(j-g)
            assert W[top]==rhs-sum(val(top-k) for k in extra)
            stats["W_Y"]+=1
            if j>=g:
                assert W[j+b-d]==val(j+b-d)-val(j-3*d)
                stats["second_W"]+=1
            if j>=2*b:
                assert W[j]==1-val(j-g)
                stats["high_K"]+=1
            if extra=={top} and val(0) and rhs==1 and j>2*b and negative is None:
                negative=dict(b=b,d=d,j=j,N=top,unit=[0]+unit,Z=sorted(bits),
                              without_extra=rhs,actual=W[top])
    assert negative
    return dict(stats),negative


def contacts():
    c=Counter()
    first={}
    for b in range(4,39,2):
      for d in range(1,b//2):
       for l in range(1,d):
        for s in range(d-l):
         for xi in range(0,s+1):
          u=4*b+xi
          v=u+l
          q=2*u+b+d+s+l
          for x,y in ((u,v),(v,u)):
           for w in [u,v]:
            c["start"]+=1
            j=2*b+s;N=4*b+s
            if w>N: continue
            c["contacts_with_nonnegative_index"]+=1
            c["test_u_eq_4b"]+=int(xi==0)
            c["test_s_eq_l"]+=int(s==l)
            z=q-2*y-d;eta=q-2*x
            U=[0,b,u,v]
            R={0,j,3*b+s-d,y+s,z,eta,N-w,b-l,b-2*d}
            if s in R or N in R:continue
            if any(k+g in R for k in R for g in (d,b,b+d)):continue
            if len({i+k for i in U for k in R})!=len(U)*len(R):continue
            assert s>0 and s!=l and xi>0
            assert q-b//2>=17*(b//2)+d+5
            assert q>=2*u+b+min(2*d,d+max(3,l+1))
            c["weak"]+=1
            data=(b,d,l,s,xi,x-u,w-u)
            if "weak" not in first:first["weak"]=data
            for M,L in [(u,v),(v,u)]:
                Q=R|{M-4*b,L-2*b}
                if s in Q or N in Q:continue
                for k in range(b+2*d):
                    if k in Q:Q.add(k+b-2*d)
                if any(k+g in Q for k in Q for g in (d,b,b+d)):continue
                if any(k in Q for k in (b+d,b//2,b//2+d,3*(b//2)+d)):continue
                if len({i+k for i in U for k in Q})!=len(U)*len(Q):continue
                c["strong"]+=1
                if "strong" not in first:first["strong"]=data+(M-u,)
    return dict(c),first

def bound_comparison():
    def samples(r,d):
        b=2*r; k=min(b,4*d+3)
        joint=11*r+2*k+d
        a48=11*r+2*k+min(b,3*d+1)
        a49=min(13*r+2*k+2*d,17*r+d+5)
        assert joint<a48<a49
        return [joint,a48,a49]
    n=0
    for r in range(2,121):
        for d in range(1,r):
            samples(r,d)
            n+=1
    return {"n":n,"20_3":samples(20,3),"15_8":samples(15,8)}

def main():
    catalog=rows()
    assert len(catalog)==9
    num,keep=graphs(catalog)
    assert {k["labels"] for k in keep}=={("0010100","0100101")+extra
            for extra in [(),("1100000",)]} | {
            ("0011000","0101001")+extra for extra in [(),("1100000",)]}
    assert len(keep)==4 and all(k['alpha']==0 for k in keep)
    _,more=graphs(catalog,False)
    large=[k for k in more if "1011100" in k["labels"]]
    assert large
    assert all(add(times(2+k,H),times(m,A))!=I for k in range(5) for m in range(3))
    U=sub(I,times(2,H))
    assert U not in (I,Z,A,H) and sign(U)>0 and add(U,H,H)==I
    statsW,negative=W_shapes()
    report(dict(rows=catalog,graph_counts=num,graphs=keep,cells=cells(),
            geometry=geometry(),small_contacts=contacts(),division=statsW,bounds=bound_comparison(),
            controls=dict(four_active=large[0],without_correction=negative,
                          third_unrestricted=U)))

if __name__=='__main__':main()
