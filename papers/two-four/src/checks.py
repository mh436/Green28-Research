"""Independent checks for selected algebra and finite tables in the article.

Run with Python >= 3.10 and SymPy >= 1.12. No Lean process or network access.
These checks complement, and cannot replace, the universal arguments.
"""
from itertools import product
from sympy import symbols, expand, rem

def eq(x,y):
    assert expand(x-y)==0, (x,y,expand(x-y))
a,U,V,M,Q,R,k,m,L,Y = symbols("a U V M Q R k m L Y")
F=Y**3+k*Y**2+m*Y-L
C=U*M+L*V*R
eq((U+Y*V)*(M-Y*Q+Y**2*R)-C-F*V*R,
   Y*(V*(M-m*R)-U*Q)+Y**2*(U*R-V*(Q+k*R)))
N=1+k+m-L
eq((1-a)*L-a*(N-(1-a)*(1+k+a)),-F.subs(Y,a))
eq((4*(m+1)-(k-1)**2)-(4*m+2*k*a+3*a*a-k*k),2*k*(1-a)+3*(1-a*a))
print("PASS  cubic lift, final elimination and strict inequality")

# Projection at discriminant zero and the cyclic example in section 8.
X,t = symbols("X t")
eq((1-X**2+X**4)*(1+X**2)**2,(1+X**2)*(1+X**6))
A,B = [t,1,0,0,1],[t,0,1,1,0]
for i in range(5):
    eq(rem(sum(A[j]*B[(i-j)%5] for j in range(5))-t**2,t**2-t-1,t),0)
print("PASS  two boundary examples")

# Exhaust all 16 choices of the four bits in the table.
cases=[]
for x,y,r3,r4 in product(range(2),repeat=4):
    kk=r3-1-2*x
    mm=2*y+1+x+kk*r3+x*(1+x+kk)-r4
    if x: assert mm+kk==2*y-2-r4
    if mm<0 or mm+kk<1: continue
    q3=y+1-mm+x
    assert r4==y+q3+kk*r3+x*(1+x+kk)
    assert not x
    cases.append((kk,mm,y,q3,r3,r4))
assert sorted(cases)==sorted([(0,1,0,0,1,0),(0,2,1,0,1,1),
             (0,3,1,-1,1,0),(-1,2,1,0,0,1),(-1,3,1,-1,0,0)])
print("PASS  16 bit tuples give exactly the five displayed cases")

def defect(w,q,r,kk,mm,v):
    return (w-mm*r-kk*q-2*v*q+v*v*r)*r+(q-v*r)*(q-v*r-1)

for mm in (1,2):
    assert [defect(*z,0,mm,0) for z in [(1,0,0),(1,1,0),(1,1,1),(0,0,1)]]==[0,0,1-mm,-mm]
for mm in (2,3):
    for v in (0,1):
        q3=2-mm
        r4=3-mm
        r5=mm-2
        q5=v+2-mm*r4-mm
        r6=v+q5-r5+q3
        assert r6==2*v-mm
        if r6>=0: assert (mm,v,q5,r5)==(2,1,-1,0)
print("PASS  shortened correlation argument and final two table rows")

# All interval formulas are obtained by expanding Q=W(M-mR) and R=W(Q+kR)
# on the index progression under consideration, with a last discrepancy delta.
d,w0,w1,w2,w3,w4=symbols("delta w0 w1 w2 w3 w4")
def read(prefix,i,K,m0):
    q=[0];r=[0];w=[w0,w1,w2,w3,w4]
    for j in range(1,i+1):
        r.append(sum(c*(q[j-l]+K*r[j-l]) for l,c in prefix if j>=l))
        q.append(sum(c*(w[j-l]-m0*r[j-l]) for l,c in prefix if j>=l)+(d if j==i else 0))
    return expand(d+sum(c*(q[i+1-l]+K*r[i+1-l]) for l,c in prefix if i+1>=l))
xx=symbols("x")
eq(read([(1,1)],1,k,m),2*d+w0)
eq(read([(1,1),(2,xx)],2,k,m),2*d+w1+(k+2*xx)*w0)
eq(read([(1,1),(3,1)],3,k,m),2*d+w2+(2-m)*w0+k*(w1+k*w0))
eq(read([(1,1),(3,1)],4,-1,2),2*d+w3-w2+w1)
eq(read([(1,1),(3,1)],4,-1,3),2*d+w3-w2+2*w0)
print("PASS  five delayed-coefficient formulas")

tau,al,x,y,c=symbols("tau alpha x y c")
for E in (0,1):
    beta=tau+1+2*E
    mm=tau**2+(1+E)*tau+1+2*c-x+tau*y
    q=1+E
    eq(c+(c+1-mm+E)+beta*tau+E*(q-beta),x-tau*y)
    lhs=-E*x+(al-c-E)*y-(mm-al)+al*tau+(1-al)*E+c
    eq(lhs,(al-beta)*(1+tau-E+y)+(tau-c)+(1-E)*x+(1+E-c)*y)
    eta=E
    assert defect(1,2,1,-4,5+eta,2)==-eta
    assert defect(-eta,-2-eta,-1,-4,5+eta,2)==2*eta-1
eq(-2-y+(3+y)*a-a*a,-(1-a)*(2+y-a))
assert defect(1,1,1,-1,2,1)==-1
assert defect(0,-1,-1,-1,2,1)==-2
rho,bb=symbols("rho b")
eq(defect(1-bb,rho-bb,rho,-1,2,1),rho*(1-2*rho)+bb*(bb+1))
print("PASS  both parity choices, early and late exceptional coordinates")

v=symbols("v")
for e in (0,1):
    kk=2*v+e
    eq(4*(a**2+v*a+m-(v*v+v*e)),4*m+2*kk*a+3*a*a-kk*kk+((1-a)**2 if e else a*a))
print("PASS  three-part corollary for both parities of the cubic coefficient")

# Appendix A. Directly divide the two norm series before simplifying the two reads.
def norm_reads(n,p,t,s):
    N=2*p
    def prod(l,r):
        return [sum(l[j]*r[i-j] for j in range(i+1)) for i in range(N+1)]
    def divide(l,r):
        g=[]
        for i in range(N+1):
            g.append(l[i]-sum(r[j]*g[i-j] for j in range(1,i+1)))
        return g
    def mulpow(v,m):
        ans=[1]+[0]*N
        for i in range(m): ans=prod(ans,v)
        return ans
    def norm(u,v):
        y=[0]*(N+1)
        for j,c in enumerate([1,t,s]+[j+1 for j in range(3,n+1)]):
            h=prod(mulpow(u,n-j),mulpow(v,j))
            y=[l+c*r for l,r in zip(y,h)]
        return y
    u=[int(i%3==0 and i!=p) for i in range(N+1)]
    u2=[a if i<=p else 1-a for i,a in enumerate(u)]
    v=[int(i==p or i==N) for i in range(N+1)]
    v2=[int(i==p+1) for i in range(N+1)]
    w=[int(i in (0,p,N) or i%5==2) for i in range(N+1)]
    den=norm(u,v)
    diff=divide(prod(w,[l-r for l,r in zip(den,norm(u2,v2))]),den)
    read=divide(prod(w,mulpow(u,n-1)),den)
    du=[l-r for l,r in zip(u,u2)]
    dv=[l-r for l,r in zip(v,v2)]
    assert diff[p]==t
    assert diff[N]==n*prod(du,read)[N]+t*prod(dv,read)[N]+s
for n,p,t,s in product(range(3,7),range(1,7),(-1,0,1,2),(-2,1)):
    norm_reads(n,p,t,s)
print("PASS  Appendix A, 192 signed norm expansions before saturation")

# Appendix B. These checks do not need a checkout of the proof archive.
from sympy import Rational
a, U, V, W, A, P, h, v, t, K = symbols("a U V W A P h v t K")
b = 1+a**2
eq(rem((U+a*V)*(U**2-a*U*V+b*V**2)-(U**3+U*V**2+V**3), a**3+a-1, a), 0)
eq(rem(a*b-1, a**3+a-1, a), 0)
r = A-v-t
j = h-r
o = P-t-K
eq(v-a*r+b*j, v-(a+b)*(A-v-t)+b*h)
eq(-a*t+b*o, -a*t+b*(P-t-K))
# The B.1 illustration and the zeroth-order linear term of matrix U4.
heavy, light = (0,3,9,12), (1,5,8)
assert set(heavy) == {12-x for x in heavy}
assert 3*len(heavy) == 4*len(light) and not set(heavy).intersection(light)
for i in range(-12,25):
    assert (i-11)+5 == (i-7)+1 == i-6
    for x in light:
        for y in light:
            if x != y:
                assert i-12+x+y == (i-12+y)+x
coeff = [149721940,-1019836698,-1133611596+269510094*a,10901471346-808530282*a**2]
g = sum(u*4**(3-j) for j,u in enumerate(coeff))
eq(g,-8811254-808530282*(a-Rational(2,3))**2)
lo = Rational(682327803828019327369483739711,10**30)
hi = lo + Rational(1,10**30)
assert lo**3+lo < 1 < hi**3+hi
assert -5214882+4522342*(hi+hi**2)<0
assert [(m,k) for k in range(1,4) for m in range(2,4*k+1) if 3*m<4*k] == [(2,2),(2,3),(3,3)]
# The displayed Bernstein coefficients for every cubic on a unit interval.
t,l,c0,c1,c2,c3 = symbols("t l c0 c1 c2 c3")
def g(x):return c0+c1*x+c2*x**2+c3*x**3
def dg(x):return c1+2*c2*x+3*c3*x**2
eq(g(l+t),g(l)*(1-t)**3+(3*g(l)+dg(l))*t*(1-t)**2
   +(3*g(l+1)-dg(l+1))*t**2*(1-t)+g(l+1)*t**3)
print("PASS  Appendix B, norm, empty rows, two readings, boundary score and interval basis")
