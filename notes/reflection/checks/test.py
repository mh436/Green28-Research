"""Exact pointwise and global tests for the three-mask certificate."""
import sys,json,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from cubic import Z,O,a,b,plus,minus,scale,mul,square,sign,dots,total,matmul,matvec,trans,minor,form,gram,target_coeffs,approx
from itertools import product
if not __debug__:raise RuntimeError('Assertions required')
def congr(T,cols):
    return matmul(matmul(cols,T),trans(cols))
def e(n,i,scalar=O):
    return [scalar if k==i else Z for k in range(n)]
def without(T,j):
    # min over coordinate j, scaled by the positive quadratic coefficient
    assert sign(T[j][j])>0
    I=[i for i in range(len(T)) if i!=j]
    return [[minus(mul(T[j][j],T[i][k]),mul(T[j][i],T[j][k])) for k in I] for i in I]
def unit_interval(u,v,w):
    # u + 2 v t + w t^2 on [0,1]
    if sign(u)<0 or sign(plus(plus(u,w),scale(v,2)))<0:return False
    if sign(v)<0 and sign(plus(v,w))>0:
        return sign(minus(mul(u,w),square(v)))>=0
    return True
def box(T):
    # [1,y,w], y,w in [0,1]
    u,v,h=T[0]
    _,r,s=T[1]
    t=T[2][2]
    if not unit_interval(u,v,r) or not unit_interval(u,h,t):return False
    if not unit_interval(plus(plus(u,r),scale(v,2)),plus(h,s),t):return False
    if not unit_interval(plus(plus(u,t),scale(h,2)),plus(v,s),r):return False
    det=minus(mul(r,t),square(s))
    if sign(r)>0 and sign(det)>0:
        x=minus(mul(s,h),mul(t,v))
        y=minus(mul(s,v),mul(r,h))
        if sign(x)>0 and sign(minus(det,x))>0 and sign(y)>0 and sign(minus(det,y))>0:
            return sign(total([mul(det,u),mul(v,x),mul(h,y)]))>=0
    return True
def fix(T,vals):
    # fix some initial variables after 1. Keep the others.
    n=len(T)
    p=1+len(vals)
    x=[O]+[scale(O,k) for k in vals]+[Z]*(n-p)
    return congr(T,[x]+[e(n,i) for i in range(p,n)])
def tails(T):
    # T on [1,z,y,w]. A square check and outward derivative suffice.
    assert sign(T[1][1])>0
    out=[]
    for direction in [-1,1]:
        for m in range(1,201):
            n=m*direction
            if all(sign(scale(dots(T[1],[O,scale(O,n),q,r]),direction))>=0
                   for q,r in product([Z,O],repeat=2)) and box(fix(T,[n])):
                out.append(n)
                break
        else:raise ArithmeticError('large radius')
    return range(out[0]+1,out[1])
def gap_matrix(T,h,A,P):
    # fixed c=y=0. Parameters (v,t,k). r=A-v-t, j=h-r, o=P-t-k.
    d=plus(a,b)
    rows=[
        [O,Z,scale(O,h),scale(O,A),scale(O,P),Z,Z,minus(scale(b,h),scale(d,A)),scale(b,P)],
        [Z,Z,Z,Z,Z,Z,O,plus(O,d),Z],
        [Z,Z,Z,Z,Z,Z,scale(a,-1),d,scale(d,-1)],
        [Z,Z,Z,Z,Z,Z,b,Z,scale(b,-1)]]
    return congr(T,rows)
def integer_tail(F):
    # F on [1,z]. Return integers in the possibly negative region.
    assert sign(F[1][1])>0
    out=[]
    for s in [-1,1]:
        for k in range(1,301):
            i=k*s
            if sign(plus(scale(F[1][1],k),scale(F[1][0],s)))>=0 and sign(form(F,[O,scale(O,i)]))>=0:
                out.append(i)
                break
        else:raise ArithmeticError('large gap radius')
    return range(out[0]+1,out[1])
def gapcheck(T,h,A,P,counter):
    F=gap_matrix(T,h,A,P)
    # R = F + K*w*(2w - 3b) <= F wherever 0 <= w <= 3b/2
    weight=[Z,O,scale(a,-1),b]
    tmp=[scale(b,-3)]+[scale(x,2) for x in weight[1:]]
    K=max(sum(abs(v) for v in t) for row in T for t in row)
    R=[[plus(F[i][j],scale(plus(mul(weight[i],tmp[j]),mul(weight[j],tmp[i])),K)) for j in range(4)] for i in range(4)]
    # R = F + 2K*w*(2w-3b)
    limits=[]
    for i in range(1,4):
        G=minor(R,[0,i]+[k for k in range(1,4) if k!=i])
        limits.append(integer_tail(without(without(G,3),2)))
    counter['gap_tests']+=1
    counter['gap_extent']=max(counter['gap_extent'],*(max(abs(s.start),abs(s.stop-1)) for s in limits))
    for v,t,k in product(*limits):
        counter['triples']+=1
        x=[O,scale(O,v),scale(O,t),scale(O,k)]
        w=dots(weight,x)
        if sign(w)<0 or sign(minus(scale(b,3),scale(w,2)))<0:continue
        counter['admissible']+=1
        q=form(F,x)
        if sign(q)<0:raise AssertionError(('gap',h,A,P,v,t,k,q))
def assert_global(T,lo,hi):
    M=minor(T,range(1,9))
    assert T[0][0]==Z
    assert all(w==Z for w in gram(M))
    c=target_coeffs(T[0][1:])
    def poly(n):
        return total(scale(x,n**(3-i)) for i,x in enumerate(c))
    if hi:
        for n in range(lo,hi+1):assert sign(poly(n))<0
    else:
        D=[poly(lo+i) for i in range(4)]
        assert sign(D[0])<0
        while len(D)>1:
            D=[minus(t,s) for s,t in zip(D,D[1:])]
            assert sign(D[0])<=0
    print('Target polynomial, descending powers:',c)
def unpack(D):
    T=[[Z]*9 for _ in range(9)]
    assert len(D)==9
    for i,r in enumerate(D):
        assert len(r)==9-i
        for j,s in enumerate(r,i):
            assert len(s)==3 and all(type(v)==int for v in s)
            T[i][j]=T[j][i]=tuple(s)
    return T
def verify(D):
    T=unpack(D['score'])
    lo,hi=D['lo'],D['hi']
    print('m =',lo,'to',hi or 'infinity')
    assert_global(T,lo,hi)
    counter=dict(boxes=0,extent=0,gap_tests=0,gap_extent=0,triples=0,admissible=0)
    S=without(without(T,8),7)
    for c,h in product([0,1],repeat=2):
        # Include the gap where y=0. Factor 2 to keep integrality.
        base=[scale(O,2),scale(O,2*c),scale(O,2*h),Z,Z,Z,Z]
        P=congr(S,[base,e(7,3,scale(O,2)),e(7,4,scale(O,2)),e(7,5,scale(b,2*c)),e(7,6,scale(b,3))])
        rA=tails(without(P,2))
        rP=tails(without(P,1))
        counter['extent']=max(counter['extent'],*(max(abs(s.start),abs(s.stop-1)) for s in (rA,rP)))
        for A,q in product(rA,rP):
            counter['boxes']+=1
            if box(fix(P,[A,q])):continue
            if c:raise AssertionError(('ordinary',c,h,A,q))
            gapcheck(T,h,A,q,counter)
    print('Checked',counter)
if __name__=='__main__':
    with open(sys.argv[1],encoding='utf8') as f:ds=json.load(f)
    at=2
    for d in ds:
        assert at==d['lo'] and (d['hi']==0 or d['hi']>=at)
        verify(d)
        at=d['hi']+1 if d['hi'] else None
    assert at is None
    print('All certificates passed.')
