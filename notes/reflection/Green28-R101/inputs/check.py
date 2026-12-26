"""Exact checks for the local I-type comparison. Python standard library.
The global estimates and scope are given in note.md. No numerical solvers.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError("Run without -O")

# Arithmetic in Q[a], a^3=1-a. Every triple denotes k+l*a+n*a^2.
def vec(x):
    return x if isinstance(x, tuple) else (x, 0, 0)

def add(*xs):
    return tuple(map(sum, zip(*map(vec, xs))))

def mul(x, *ys):
    p, q, r = vec(x)
    for y in ys:
        i, j, k = vec(y)
        m = r*j+q*k
        t = r*k
        p, q, r = p*i+m, p*j+q*i-m+t, p*k+q*j+r*i-t
    return p, q, r

a = (0,1,0)
a2 = mul(a,a)
ia = add(1,a2)
assert mul(a,ia) == vec(1)
lo = F(682327803828,10**12)
hi = lo+F(1,10**12)
assert lo**3+lo < 1 < hi**3+hi

def bound(x):
    i,j,k = vec(x)
    return (i+j*(lo if j>=0 else hi)+k*(lo if k>=0 else hi)**2,
            i+j*(hi if j>=0 else lo)+k*(hi if k>=0 else lo)**2)

def sign(x):
    if vec(x)==vec(0):
        return 0
    l,h = bound(x)
    assert l>0 or h<0, (x,l,h)
    return 1 if l>0 else -1

beta2 = add(1,mul(F(3,4),a2))
small, negative, eighth, half = set(),set(),set(),set()
tested=0
for k,l,n in product(range(-8,9),range(-6,7),range(-4,5)):
    w=(k,l,n)
    if sign(w)<=0 or sign(add(mul(2,a,w),-3))>0:
        continue
    tested+=1
    # sigma(w)=x+i*beta*y.  J = conjugate(lambda)*sigma(w).
    x=add(k-n,mul(F(-l,2),a),mul(F(-n,2),a2))
    y=add(l,mul(-n,a))
    power=mul(ia,add(mul(x,x),mul(beta2,y,y)))
    twice_re=add(mul(-1,a,x),mul(2,beta2,y))
    def f(weight):
        return add(mul(weight,power),mul(-1,twice_re))
    if sign(add(f(1),F(-1,3)))<=0:
        small.add(w)
    if sign(f(1))<0:
        negative.add(w)
    if sign(f(F(7,8)))<=0:
        eighth.add(w)
    if sign(f(F(1,2)))<=0:
        half.add(w)
    assert sign(add(f(F(1,2)),mul(F(273,100),w)))>0
    if w==a:
        assert sign(add(f(F(7,8)),F(1052,1000)))>0
    if w==(1,1,1):
        assert sign(add(f(F(7,8)),F(652,1000)))>0
assert small==negative==eighth=={a,(1,1,1)}
assert mul(ia,ia)==(1,1,1)
print("Box: 1989 triples,",tested,"positive and within the row limit")
print("Exceptional rows, both tests:",sorted(negative))
print("Half-weight test: all residuals > -2.73*w")
# Formal shifts (coefficient of r+d, coefficient of r), not sampled gaps.
v={(0,0),(1,1),(2,0)}
w={(0,1),(1,0),(2,1)}
grid={(i+k,j+l) for i,j in v|w for k,l in v|w}
assert grid==set(product(range(5),range(3)))
# Check the two-embedding product expansion and the exact support.
def times(f,g):
    terms={}
    for (i,j),c in f.items():
        for (k,l),e in g.items():
            p=(i+k,j+l)
            terms[p]=add(terms.get(p,0),mul(c,e))
    return terms
u={p:vec(1) for p in v}
s={p:vec(1) for p in w}
# a^2*(V^2+V*W) + (1+a^2)*W^2
masks = [times(u,u),times(u,s),times(s,s)]
h={p:add(*(mul(c,T.get(p,0)) for c,T in zip([a2,a2,ia],masks))) for p in grid}
assert all(sign(q)>0 for q in h.values())
assert add(*h.values())==mul(9,add(1,mul(3,a2)))
assert F(12107,10000)**2>1+hi**2
K=81*(1+3*hi**2)*(F(12107,10000)+hi)**2
assert K<696
print("Positive multiplier: 15 shifts. Norm constant <",float(K)," < 696")
# rho(m) = (36+27a^2)(m+3a)/(m^2-3am+9/a).
# For m>=108, use a decreasing majorant obtained by dropping +9/a.
def majorant(m):
    return (36+27*hi**2)*(m+3*hi)/(m*(m-3*hi))
assert majorant(108)<F(1,2)
assert 1392*(F(1,2)+F(819,100))<110**2
assert 107+3*hi<110
assert majorant(271000)<F(1,8*696)
print("Uniform density < 110. Without the two exceptional rows, m < 271000.")
assert majorant(600000)+F(1052,1000*11000)<F(1,5568)
assert sign(add(mul(48,beta2),-64))>0
print("If m >= 600000, the exceptional row count is > M/11000.")
print("Long energy excess >= 48*beta^2 > 64 for the four forced marks.")

# Integer certificates for simultaneous first and second moments.
# No approximate LP computations are used below.
from math import lcm
o, e = vec(0), vec(1)
def row(c,y,w):
    x=add(c,mul(-1,a,y))
    return ((c,)+y+w+
         tuple(y[i]*y[j]-w[i]*w[j] for i in range(3) for j in range(i,3))+
         tuple(x[i]*w[j]-y[i]*x[j] for i in range(3) for j in range(3)))
def target(m):
    return (m**3+9*m+27,)+(3*(m*m+9),-9*m,27)*2+(0,)*15
def dot(A,B):
    assert len(A)==len(B)
    return sum(i*j for i,j in zip(A,B))
def matrix(Q):
    return [Q[3*i:3*i+3] for i in range(3)]
def mv(T,v):
    return tuple(dot(t,v) for t in T)
def transpose(A):
    return list(zip(*A))
def score(T,c,y,w):
    return dot(T,row(c,y,w))
def admissible(c,y,w):
    return (c in (0,1) and sign(y)>=0 and sign(w)>=0
            and sign(add(mul(a,y),-c))<=0
            and sign(add(mul(2,a,w),-3))<=0)

# Each (H,upper,T) works after the preceding upper bound. Last upper=0 is infinity.
certificates=[
    (6, 4, [16154326,-24987014,1919088,14340139,-17178782,-5005034,22016027,-17178782,-3501120,44441688,-29272624,16352852,-27474581,-5316818,37516050,5295248,-35297988,-12152432,48259148,18015236,-38696246,-11995674]),
    (9, 5, [728412840,-1397315629,-106131299,1151024978,-1007350641,-633743857,1375730062,-1007350641,1487956,2297156622,-1416927771,914490956,-1431551412,-376127438,1953207104,-41875516,-1849760672,-601514772,2377930878,1154220500,-1912755916,-621069918]),
    (13, 7, [4554240269,-12275483523,-3722433346,14004184639,-8891480635,-10491363989,12629153111,-8891480635,-251899318,20156622901,-12605894093,7827840207,-12988880575,-2663955336,17530188225,132739693,-15756441402,-5204180084,21530317926,10513478962,-17040755285,-5688752438]),
    (18, 11, [19624234089,-55444506929,-19466355612,121801906328,-64174113560,-94300075019,83504923606,-64174113560,0,128493709142,-94300075019,43011048600,-107874659922,510694809,128767284511,627804017,-87119750825,-29695772837,168001172425,87294422157,-128767284511,-43814036421]),
    (18, 0, [0,450856173476,263486424737,2484571461259,-1086863284299,-1853024185857,992762196163,-1086863284299,0,1450066782978,-1853024185857,74217618583,-2532777662289,880712625184,2296544024135,90603994038,-393228584412,-224327713915,3564452319085,1903334261356,-2634944528164,-887111017719]),
]
def validate(T,H):
    # Compute signs by integer interval arithmetic, and avoid repeated dot products.
    # Values in this finite box can all be decided using the same algebraic interval.
    def is_nonnegative(t):
        i,j,k=t
        s=10**12
        low=682327803828
        L=i*s*s+j*(low+(j<0))*s+k*(low+(k<0))**2
        U=i*s*s+j*(low+(j>0))*s+k*(low+(k>0))**2
        assert L>0 or U<0 or t==o
        return L>=0
    W=[]
    Y=[]
    for v in product(range(-H,H+1),repeat=3):
        if not is_nonnegative(v):
            continue
        av=mul(a,v)
        if is_nonnegative(tuple(k-2*q for k,q in zip((3,0,0),av))):
            W.append(v)
        if is_nonnegative(tuple(i-j for i,j in zip(e,av))):
            Y.append(v)
    # S(0,0,w) and S(1,y,0) are the two separate parts, plus x^T T_9 w.
    base=[(i,j,k,score(T,0,o,(i,j,k))) for i,j,k in W]
    assert all(f>=0 for i,j,k,f in base)
    TT=transpose(matrix(T[13:]))
    for y in Y:
        x=add(1,mul(-1,a,y))
        p,q,r=mv(TT,x)
        f=score(T,1,y,o)
        assert all(f+h+p*i+q*j+r*k>=0 for i,j,k,h in base)
    return len(W)*(1+len(Y))
start=4
for H,top,T in certificates:
    assert len(T)==22
    count=validate(T,H)
    if top:
        assert top>=start
        for m in range(start,top+1):
            assert dot(T,target(m))<0
        print("m in [%d,%d], height <= %d excluded, %d rows checked"%(start,top,H,count))
        start=top+1
    else:
        # Forward differences. Nonpositive differences imply negativity on the entire tail.
        values=[dot(T,target(start+j)) for j in range(4)]
        diffs=[]
        while values:
            diffs.append(values[0])
            values=[b-a0 for a0,b in zip(values,values[1:])]
        assert diffs[0]<0 and max(diffs[1:])<=0
        print("m >= %d, height <= %d excluded, %d rows checked. Differences:"%(start,H,count),diffs)
assert start==12 and certificates[-1][1]==0
print("Every candidate has a B coefficient of height >= 3, 4, 5, 7 for m >= 4,5,6,8 respectively.")

# A witness for the relaxed equations only. Recover rational multiplicities and
# clear denominators. It is NOT a polynomial factorization.
types=[(1, (9, -11, -3), (-7, 5, 8)),
       (1, (-10, 14, 3), (10, -8, -9)),
       (1, (-4, 8, -3), (6, -8, -1)),
       (1, (-6, 2, 10), (2, 5, -11)),
       (1, (13, -13, -7), (-8, 4, 14)),
       (1, (8, -2, -13), (-1, -8, 14)),
       (1, (5, -12, 9), (-8, 14, -3)),
       (1, (11, -12, -3), (-7, 6, 10)),
       (1, (-7, 9, 2), (7, -5, -6)),
       (1, (8, -4, -11), (-2, -5, 13)),
       (1, (-9, 11, 4), (8, -5, -9)),
       (1, (0, 8, -9), (6, -12, 6)),
       (1, (0, -8, 13), (-5, 14, -9)),
       (1, (9, -10, -4), (-6, 4, 9)),
       (1, (9, -5, -12), (-3, -5, 14)),
       (1, (-1, -2, 6), (-1, 5, -5)),
       (1, (11, -12, -4), (-8, 5, 10)),
       (1, (-3, 11, -9), (8, -14, 4)),
       (0, (0, 0, 0), (1, 0, 0)),
       (1, (-2, 7, -4), (5, -8, 1)),
       (1, (3, -11, 10), (-7, 14, -5)),
       (1, (7, -11, 4), (-7, 10, 2))]
marks=[(1,e,o),(0,o,e),(1,o,o),(1,(1,-1,0),o),(1,(2,-1,0),o)]
def solve(cols,rhs):
    H=[list(map(F,A))+[F(b)] for A,b in zip(transpose(cols),rhs)]
    n=len(H)
    assert n==len(cols)==22
    for i in range(n):
        j=next(j for j in range(i,n) if H[j][i])
        H[i],H[j]=H[j],H[i]
        H[i]=[v/H[i][i] for v in H[i]]
        for j in range(n):
            if j!=i:
                H[j]=[p-H[j][i]*q for p,q in zip(H[j],H[i])]
    return [r[-1] for r in H]
cols=[row(*s) for s in types]
interior=solve(cols,target(6))
assert all(u>0 for u in interior)
assert len(cols)==22
assert tuple(sum(t*u for t,u in zip(line,interior)) for line in transpose(cols))==target(6)
print("The 22 independent columns span T(6) with strictly positive coordinates.")
forced=list(map(sum,zip(*(row(*s) for s in marks))))
rhs=[1000*t-v for t,v in zip(target(6),forced)]
xx=solve(cols,rhs)
assert all(u>0 for u in xx)
den=lcm(*(u.denominator for u in xx))
table=Counter()
for t0,u in zip(types,xx):
    assert (u*den).denominator==1
    table[t0]+=int(u*den)
for t0 in marks:
    table[t0]+=den
assert all(admissible(*r0) and j>0 for r0,j in table.items())
assert min(table[t0] for t0 in marks)>=12
assert [sum(k*row(*t0)[i] for t0,k in table.items()) for i in range(22)]==[1000*den*v for v in target(6)]
assert all(c==1 or w==e for c,y,w in table)
assert all(not (c and w==o and y==ia) for c,y,w in table)
count_Q=sum(k for (c,y,w),k in table.items() if w!=o or y!=ia)
count_C=1000*den*target(6)[0]
assert count_Q>count_C
print("Exact relaxed table: m=6, distinct rows =",len(table),", maximum height =",max(abs(z) for c,y,w in table for z in y+w))
print("Overall scale on T(6) =",1000*den,", count of each required row >=",den)
print("Extra support of Q:",count_Q-count_C,". All 22 equations passed.")
assert all((1,(j,-1,0),o) in table for j in (1,2))
assert max(abs(z) for c,y,w in table for z in y+w)==14
print("Both possible 2p rows included. The threshold for m=6 at the moment level is 14.")

from itertools import combinations_with_replacement
Y0={y for c,y,w in table}|{o}
W0={w for c,y,w in table}|{o}
def grouped(values):
    q={}
    for t0 in combinations_with_replacement(sorted(values),3):
        q.setdefault(add(*t0),[]).append(t0)
    return q
yv=grouped(Y0)
wv=grouped(W0)
common=yv.keys()&wv.keys()
pairs=[(s,t0) for h in sorted(common) for s in yv[h] for t0 in wv[h] if h!=o]
def freq(i):
    d=Counter()
    for t0,cnt in table.items():
        d[t0[i]]+=cnt
    del d[o]
    return d
yf,wf=freq(1),freq(2)


# Joint certificate for ALL pairings of the two alphabets, including multiplicities.
# Entries are in lexicographic order in the cubic basis, except zero which has price 0.
joint=[1543371330709740,-3447227191014150,-1539673660115758,4006294832287012,-3447227191014150,
       -3746319341910392,2777346993869918,-2046913736703465,1366849145399685,7464167384427570,
       -3447227191014150,4134386007800385,-3126990418744935,1795346804525265,8016039707399250,
       1069443287951835,-3447227191014150,-238439559252165,7106030689333110,5156981152545435,
       -3244861508283900,-821972806785615,-1667463675236471,-2389252415822425,-748871617550893,
       -651639353502676,-670705981563965,-940337818499456,-416167923375254,-108252665182207,
       839903885478015,744328880407843,1785744845801773,1400313454310685,2043292345036678,
       1334509287627573,2297659088736294,4563187400728221,2899495282293515,2475508626757495,
       2783423884950542,3832558054206957,2454784739718161,3746573686059263,3447227191014150,
       3928927438285140,1709433985535774,1850361113037100,3053055721886033,1230843707609259,
       2214968089190573,2528885826761831,2441085205831582,1580729276101609,1224691063096070,
       458138233674557,-555550640881401,173784989077943,-218070889713710,-1400313454310685,
       -232792297374833,-1282676497618416,-1593542731351428,-1894647013672867,-2019186645865493,
       -3447227191014150,-2244532582165217,-2513792048015051]
T=joint[:22]
assert len(yf)==24 and len(wf)==22 and len(joint)==68
py=dict(zip(sorted(yf),joint[22:46]))
pw=dict(zip(sorted(wf),joint[46:]))
py[o]=pw[o]=0
def triple_price(H,K):
    return sum(py[k] for k in H)+sum(pw[k] for k in K)
assert len(pairs)==628 and len(common)==356
assert all(triple_price(H,K)>=0 for H,K in pairs)
assert {v for H,K in pairs for v in H}==Y0
assert {v for H,K in pairs for v in K}==W0
candidate=[(c,y,w) for c in [0,1] for y in Y0 for w in W0 if c or (y==o and w!=o)]
assert len(candidate)==597
for c,y,w in candidate:
    assert admissible(c,y,w)
    assert score(T,c,y,w)>=py[y]+pw[w]
for m in (6,7,8):
    assert dot(T,target(m))<0
    print("m =",m,"joint score on the unit target:",dot(T,target(m)))
total=sum(cnt*(py[y]+pw[w]) for (c,y,w),cnt in table.items())
assert total<=1000*den*dot(T,target(6))<0
print("All 628 matched nonzero triple types have nonnegative price. All 597 row inequalities passed.")
print("But the table price is",total,", strictly negative. No rearrangement with these alphabets.")
# Independent direct evaluation of both energies on the enlarged table.
# Complex pairs represent u+i*beta*v in the real cubic basis for u and v.
def sigma(z):
    i,j,k=z
    return (add(i-k,mul(F(-j,2),a),mul(F(-k,2),a2)),add(j,mul(-k,a)))
def square_norm(z):
    r,s=z
    return add(mul(r,r),mul(beta2,s,s))
real_energy=physical_sum=mixed_energy=E=im2=o
for (c,y,w),nrow in table.items():
    x=add(c,mul(-1,a,y))
    Q=add(x,mul(a,w))
    physical_sum=add(physical_sum,mul(nrow,Q))
    real_energy=add(real_energy,mul(nrow,Q,Q))
    sq=sigma(Q)
    E=add(E,mul(nrow,square_norm(sq)))
    im2=add(im2,mul(nrow,beta2,sq[1],sq[1]))
    # sigma(x) + (-a/2-i*beta)*sigma(w)
    rr,ss=sigma(x)
    u0,v0=sigma(w)
    zz=(add(rr,mul(F(-1,2),a,u0),mul(beta2,v0)),
        add(ss,mul(F(-1,2),a,v0),mul(-1,u0)))
    mixed_energy=add(mixed_energy,mul(nrow,square_norm(zz)))
assert real_energy==physical_sum==mixed_energy==vec(count_C)
assert E==add(count_C,mul(2,im2))
excess=add(E,-count_C)
assert sign(add(excess,-64))>0
assert sign(add(mul(2,excess),-3*(count_Q-count_C)))>0
print("Direct table sums: sum(Q) = sum(Q^2) = sum(|Z|^2) = N =",count_C)
print("Long excess > 64, and 2*(E-N) > 3*(supp Q - N).")
