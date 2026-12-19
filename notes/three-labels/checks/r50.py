"""Green28 R50. All checks use integer arithmetic. No Lean claims."""
from pathlib import Path
import hashlib
import itertools
import json
import sys
from collections import Counter

if not __debug__:
    raise RuntimeError("Run without -O")
ROOT = Path(__file__).resolve().parent

# Reproduce the geometry in the R49 review with an additive sum table.
# Tuple order r,d,l,s,u-4b,x-u,w-u,M-u. M is the label taking four steps.
def unique(R, U, b, d, s):
    if s in R or 4*b+s in R:
        return False
    if not R.isdisjoint(i+t for i in R for t in (d,b,b+d)):
        return False
    return len({x+i for x in U for i in R}) == len(U)*len(R)


def closure(R, M, L, b, d):
    C = R | {M-4*b,L-2*b}
    for i in range(b+2*d):
        if i in C:
            C.add(i+b-2*d)
    return C


def forced(b,d,s,x,y,w):
    return {0,b-2*d,b-abs(x-y),2*b+s,3*b+s-d,y+s,
            4*b+s-w,b+s+x-y,b+d+s+y-x}


def opposed(C,r,d,q,alpha=(0,)):
    b = 2*r
    return sorted((i,t,f,i+r+t-f) for i in C for t in (0,d,b+d)
                  for f in alpha if i+t<q and i+r+t-f in C)


def conflict(b,d,s,x,y,w,C):
    # Check both distinct unit sums that kill the two alternatives.
    T = x+y-w
    i = 4*b+s-w
    k = T+i-4*b
    assert i in C and 0 <= i < d and 0 < k < d
    assert 2*b+s in C and T+2*b+s == w+2*b+k and T!=w
    if T==x:
        assert b+k in C
        why = "b"
    else:
        assert T==y and x+k==y+s and x+k in C
        why = "x"
    assert k not in C and 2*b+k not in C
    return [i,k,why]


def nine():
    stats = Counter()
    witnesses = []
    for r in range(2,20):
        b = 2*r
        for d in range(1,r):
            for l in range(1,d):
                for s in range(d-l):
                    for xi in range(s+1):
                        u,v = 4*b+xi,4*b+xi+l
                        U = (0,b,u,v)
                        q = u+v+b+d+s
                        for x,w in itertools.product((u,v),repeat=2):
                            y = u+v-x
                            stats["all"] += 1
                            if w>4*b+s:
                                continue
                            stats["nonnegative"] += 1
                            R = forced(b,d,s,x,y,w)
                            if not unique(R,U,b,d,s):
                                continue
                            stats["first_filter"] += 1
                            assert s>0 and l!=s and xi>0
                            contact = conflict(b,d,s,x,y,w,R)
                            stats["second_shift_"+contact[-1]] += 1
                            for M,L in ((u,v),(v,u)):
                                C = closure(R,M,L,b,d)
                                if C & {b+d,r,r+d,3*r+d} or not unique(C,U,b,d,s):
                                    continue
                                stats["old_candidates"] += 1
                                ident = [r,d,l,s,xi,x-u,w-u,M-u]
                                bad = opposed(C,r,d,q)
                                assert bad and max(C)+b+d<q
                                i,t,f,k = bad[0]
                                witnesses.append([ident,[i,t,k],contact])
    assert (stats["all"],stats["nonnegative"],stats["first_filter"],
            stats["old_candidates"]) == (81396,58362,18399,9)
    assert stats["second_shift_b"]+stats["second_shift_x"] == 18399
    listed = json.loads((ROOT/'nine.json').read_text(encoding='utf-8'))
    assert sorted(row[0]+row[1] for row in witnesses)==sorted(listed)
    return {"counts":stats,"witnesses":witnesses}


def family():
    # Offsets k*b+j in the negative control, d=6 and b=2*r.
    blocks = [[0,1],[-12,-11,-3,5],[-24,-23,-15,-7,2,4],[-4],[3]]
    pts = {(k,h) for k,A in enumerate(blocks) for h in A}
    U = [(0,0),(1,0),(4,1),(4,4)]
    sums = {(k+n,h+v) for k,h in pts for n,v in U}
    assert len(sums)==4*len(pts)
    assert all((k+n,h+v) not in pts for k,h in pts
               for n,v in ((1,0),(0,6),(1,6)))
    # Offset widths, including a shift by d, stay below r.
    assert max(h for _,h in pts)-min(h for _,h in pts)+6 < 36
    points = list(range(36,101))+[149,1000,10007]
    for r in points:
        b=2*r
        u,v=4*b+1,4*b+4
        R=forced(b,6,2,v,u,u)
        C=closure(R,u,v,b,6)
        assert C=={k*b+h for k,h in pts}
        assert unique(C,[0,b,u,v],b,6,2)
        assert not opposed(C,r,6,9*b+13,(0,b,b+6))
        assert conflict(b,6,2,v,u,u,C)==[1,5,"b"]
    return {"blocks":blocks,"distinct_unit_sums":len(sums),
            "tested_r":len(points),"shift":[1,5,"b"]}


# Solve five real rows in the affine basis 1,a. q+n inside this
# window is below 2q. No a^2 term occurs in that prefix.
def affine_sign(c):
    # a is the real zero of f(T)=T^3+T-1, strictly increasing.
    x,y=c
    if not y:
        return (x>0)-(x<0)
    norm=x**3+x*y*y+y**3
    return (norm>0)-(norm<0)


def five_rows():
    hits=Counter()
    implicit={}
    for low in itertools.product((0,1),repeat=3):
        # Entries of Z at k+mb. The leading two vanish in descending order.
        L=low+(0,0)
        for dif in itertools.product((0,1),repeat=4):
            # Entries of Z at k+mb-d. The m=0 entry is below zero.
            D=(0,)+dif
            for prev in (0,1):
                hits["inputs"]+=1
                states=[[(prev,0)]]
                for m in range(5):
                    # At m=4 one extra unit reads h, and all remaining
                    # omitted terms are integers. If the known mass is 0,
                    # allowing either 0 or 1 includes any such completion.
                    small=L[m]+D[m]+(D[m-1] if m else 0)
                    nxt=[]
                    for st in states:
                        x,y=st[-1]
                        mass=(x+int(m==4),y+small-int(m==4))
                        val=(1-mass[0],-mass[1])
                        if min(affine_sign(mass),affine_sign(val))<0:
                            continue
                        nxt.append(st+[val])
                        if mass==(0,0):
                            nxt.append(st+[(0,0)])
                    states=nxt
                for st in states:
                    hits["paths"]+=1
                    assert st[-1][1]==1-L[0]+L[1]-L[2]-D[4]
                    if st[-1]==(0,0) and not D[4]:
                        if L[1] and (L[0] or L[2]):
                            hits["missing_gap_control"]+=1
                            implicit.setdefault("omit_gap_b",[L,D,st])
                            continue
                        hits["with_gap_and_both_rows"]+=1
                        assert L[0]+L[2]==1 and L[1]==0
                        hits["choice_k" if L[0] else "choice_2b+k"]+=1
                    if L[0]+L[2]==0 and D[4] and st[-1]==(0,0):
                        implicit.setdefault("allow_Z_n_minus_d",[L,D,st])
                    if L[0]+L[2]==0 and not D[4] and st[-1]!=(0,0):
                        implicit.setdefault("omit_c_n_zero",[L,D,st])
    assert len(implicit)==3 and hits["choice_2b+k"] and hits["choice_k"]
    return {"counts":hits,"negative":implicit}


def divide(num,den,end):
    # Integer Taylor coefficients. den lists the positive unit positions.
    ans=[]
    for k in range(end+1):
        ans.append(num.get(k,0)-sum(ans[k-c] for c in den if c<=k))
    return ans


def at(a,n):
    return a[n] if 0<=n<len(a) else 0


def identities():
    stats=Counter()
    for b in range(4,19,2):
        for d in range(1,b//2):
            e=b+d
            g=b+2*d
            Q={0:1,d:1,e:1}
            P={0:1,b:1,e:1}
            H={0:1,b:1,2*b:1,g:-1,b+g:-1,2*b+g:-1}
            for left in range(2*d):
                for right in range(left+1,min(2*d,b-left)):
                    u,v=4*b+left,4*b+right
                    # Check every input basis vector of the long projection
                    # on the whole window, not just the two marked indices.
                    end=u+b-1
                    long=divide(Q,[b,u,v],end)
                    for k in range(end+1):
                        value=((-1)**(k//b) if k%b==0 else 0)+int(k==d)
                        value-=sum(k-t in (0,d) for t in (u,v))
                        assert long[k]==value
                        stats["long_coefficients"]+=1
                    # The polynomial identity does fail if one exceeds end.
                    border=u+b
                    long_at_border=divide(Q,[b,u,v],border)[-1]
                    naive=((-1)**(border//b) if border%b==0 else 0)
                    naive-=sum(border-t in (0,d) for t in (u,v))
                    assert long_at_border-naive==2
                    stats["long_endpoint_mismatch"]+=1
                    for zeta in range(1,right+1):
                        w=u+b+zeta
                        n=w-b
                        assert 0<w-u<g and 0<w-v<g and w<6*b
                        labels=[b,u,v,w]
                        W=divide(H,labels,w)
                        F=divide(P,labels,w)
                        for k in range(g):
                            assert W[k]==int(k==0)
                        stats["short_geometries"]+=1
                        stats["both_corrections"]+=int(n>=v)
                        for j in range(n+1):
                            # Test the coefficient of every independent Z_j
                            # in the shortened elimination of W_n.
                            k=n-j
                            rhs=2*int(k==0)+int(k==b)+int(k==2*b)
                            rhs+=-int(k==3*b)+int(k==4*b)
                            rhs-=int(k==g)+int(k==g+b)
                            rhs+=at(F,k-e)-at(F,k)-at(F,k-b)
                            rhs-=2*(int(k==u)+int(k==v))
                            assert W[k]==rhs
                            stats["short_basis"]+=1
    # Endpoints that invalidate individual deductions.
    b,d=10,3
    g=b+2*d
    H={0:1,b:1,2*b:1,g:-1,b+g:-1,2*b+g:-1}
    assert divide(H,[b,4*b+1,4*b+4],g)[g]==-1
    assert divide({0:1},[b],5*b)[-1]==-1
    return {"counts":stats,"zeta_equals_2d_W_g":-1,"w_equals_6b_J_at_5b":-1}


def main():
    info=dict(contacts=nine(),family=family(),rows=five_rows(),coefficients=identities())
    d=(json.dumps(info,indent=2,sort_keys=True)+"\n").encode("utf-8")
    ref=ROOT/'r50.json'
    if ref.exists():
        assert ref.read_bytes()==d
        print('Exact replay OK',hashlib.sha256(d).hexdigest())
    else:
        sys.stdout.buffer.write(d)


if __name__=="__main__":
    main()
