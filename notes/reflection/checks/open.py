import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from test import *
from fractions import Fraction as F
def bareiss(X):
    Q=without(X,len(X)-1)
    g=math.gcd(*(m for r in Q for t in r for m in t))
    return [[tuple(v//g for v in t) for t in r] for r in Q]
def ellipsoid(X):
    if len(X)==1:
        if sign(X[0][0])<=0:yield []
        return
    for pre in ellipsoid(bareiss(X)):
        u=[O]+[scale(O,i) for i in pre]
        A=form([r[:-1] for r in X[:-1]],u)
        B=dots(X[-1][:-1],u)
        C=X[-1][-1]
        assert sign(C)>0
        def test(i):
            return total((A,scale(B,2*i),scale(C,i*i)))
        # Outer endpoints and slope.
        def cap(s):
            K=1
            while sign(plus(scale(B,s),scale(C,K)))<=0 or sign(test(K*s))<=0:
                K*=2
                assert K<=256
            return K
        for n in range(1-cap(-1),cap(1)):
            if sign(test(n))<=0:yield pre+[n]
def check_holes(T,h,counters):
    # [1,A,P,v,t,k]
    d=plus(a,b)
    rows=[
        [O,Z,scale(O,h),Z,Z,Z,Z,scale(b,h),Z],
        [Z,Z,Z,O,Z,Z,Z,scale(d,-1),Z],
        [Z,Z,Z,Z,O,Z,Z,Z,b],
        [Z,Z,Z,Z,Z,Z,O,plus(O,d),Z],
        [Z,Z,Z,Z,Z,Z,scale(a,-1),d,scale(d,-1)],
        [Z,Z,Z,Z,Z,Z,b,Z,scale(b,-1)]]
    for vals in ellipsoid(congr(T,rows)):
        counters[0]+=1
        q=matvec(trans(rows),[O]+[scale(O,j) for j in vals])
        if sign(q[6])<0:continue
        counters[1]+=1
        if sign(form(T,q))<0:raise AssertionError(('hole',h,vals))
def strip(T):
    # x in [0,1], w>=0, exactly. Test sides x=0, x=1, w=0, then interior.
    u,v,h=T[0]
    _,r,s=T[1]
    t=T[2][2]
    assert sign(t)>0
    if not unit_interval(u,v,r):return False
    for i in (0,1):
        n=plus(h,scale(s,i))
        z=total([u,scale(v,2*i),scale(r,i)])
        if sign(n)<0 and sign(minus(mul(t,z),square(n)))<0:return False
    det=minus(mul(r,t),square(s))
    if sign(det)>0:
        x=minus(mul(s,h),mul(t,v))
        y=minus(mul(s,v),mul(r,h))
        if sign(x)>0 and sign(minus(det,x))>0 and sign(y)>0:
            return sign(total([mul(det,u),mul(v,x),mul(h,y)]))>=0
    return True
def strip_tails(T):
    assert sign(T[1][1])>0
    end=[]
    for s in (-1,1):
        # y in [0,1]. Check boundary and derivative of the minimum in w over unrestricted R.
        H=without(T,3)
        p,q,r=H[1]
        for i in range(1,300):
            n=s*i
            if sign(scale(plus(p,scale(q,n)),s))<0 or sign(scale(total((p,scale(q,n),r)),s))<0:continue
            S=fix(H,[n])
            if unit_interval(S[0][0],S[0][1],S[1][1]):
                end.append(n);break
        else:raise ArithmeticError
    return range(end[0]+1,end[1])
def check_real(T,h,counters):
    subs=[[O,O,scale(O,h)]+[Z]*6,e(9,3),e(9,4),e(9,5,b),e(9,6),e(9,7),e(9,8)]
    Q=bareiss(bareiss(congr(T,subs)))
    for A in strip_tails(without(Q,2)):
        for P in strip_tails(without(Q,1)):
            counters[2]+=1
            assert strip(fix(Q,[A,P])),('c=1',h,A,P)
def allrows(T):
    assert T[0][0]==Z
    assert all(w==Z for w in gram(minor(T,range(1,9))))
    stats=[0]*3
    for h in (0,1):
        check_holes(T,h,stats)
        check_real(T,h,stats)
    return stats
def ratio(T,lo,hi):
    c=target_coeffs(T[0][1:])
    # Horner and four Bernstein ordinates using endpoints and derivatives
    def poly(x):
        return total(scale(q,x**(3-i)) for i,q in enumerate(c))
    def der(x):
        return total(scale(q,(3-i)*x**(2-i)) for i,q in enumerate(c[:3]))
    if hi==0:
        assert sign(poly(lo))<0 and sign(der(lo))<=0
        assert sign(plus(c[1],scale(c[0],3*lo)))<=0 and sign(c[0])<=0
    else:
        z=[poly(lo),plus(scale(poly(lo),3),scale(der(lo),hi-lo)),minus(scale(poly(hi),3),scale(der(hi),hi-lo)),poly(hi)]
        assert sign(z[0])<0 or lo==0 and z[0]==Z
        assert all(sign(x)<0 for x in z[1:]),('range',lo,hi,list(map(sign,z)))
if __name__=='__main__':
    ds=json.loads(open(sys.argv[1]).read())
    for q in ds:
        Q=unpack(q['score'])
        try:
            print(q.get('m',q.get('lo')),allrows(Q))
        except AssertionError as e0:
            print('exception',q.get('m',q.get('lo')),repr(e0))
