"""Exact and independent R30 index, dimension and negative controls. No Lean, no network."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import comb, gcd
from functools import reduce
from check import ROOT, require, save


def basis(vectors):
    """Rational elimination with primitive integral rows, keyed by leading index."""
    piv = {}
    for raw in vectors:
        v = tuple(raw)
        while any(v):
            i = next(j for j,x in enumerate(v) if x)
            if i in piv:
                p = piv[i]
                v = tuple(p[i]*x-v[i]*y for x,y in zip(v,p))
            else:
                g = reduce(gcd,v) * (1 if v[i]>0 else -1)
                piv[i] = tuple(x//g for x in v)
                break
    return list(piv.values())


def cyclotomic(p):
    """Exact arithmetic at X=2 cos(2*pi/p) for the small odd primes below."""
    n = (p-1)//2
    # C_j = z^j + z^-j, C_0=2, C_1=X. The modulus is 1+sum C_j.
    raw = [[2],[0,1]]
    for j in range(2,n+1):
        raw.append([x-y for x,y in zip([0]+raw[-1],raw[-2]+[0,0])])
    m = [1]+[0]*n
    for c in raw[1:]:
        for i,v in enumerate(c):
            m[i] += v
    require(m[-1]==1,"monic modulus")
    def red(v):
        v = list(v)
        while len(v)>n:
            a = v.pop()
            for i in range(n):
                v[len(v)-n+i] -= a*m[i]
        return tuple(v+[0]*(n-len(v)))
    one,zero = red([1]),red([])
    def times(x,y):
        u = [0]*(2*n-1)
        for i,a in enumerate(x):
            for j,b in enumerate(y):
                u[i+j] += a*b
        return red(u)
    def convolve(A,B):
        out = [zero]*(len(A)+len(B)-1)
        for i,x in enumerate(A):
            for j,y in enumerate(B):
                out[i+j] = tuple(a+b for a,b in zip(out[i+j],times(x,y)))
        return out
    def mult(U,V):
        return basis(times(x,y) for x in U for y in V)
    def part(indices):
        v = [one]
        for i in indices:
            v = convolve(v,[one,red(raw[i]),one])
        return v
    return n,one,zero,mult,part,convolve,m


def prefix_checks(negative):
    # Signed factors exercise the sign-free power theorem, not the two-position bound.
    checked = low = 0
    results = []
    for p in (5,7,11,13,17):
        n,e,z,mul,part,conv,mod = cyclotomic(p)
        for length in sorted(set((1,2,n-1))):
            A = part(range(1,length+1))
            B = conv([e,e],part(range(length+1,n+1)))
            require(conv(A,B)==[e]+[z]*(p-1)+[e],"binary product")
            for side,(a,b) in enumerate(((A,B),(B,A))):
                # Stretch all gaps and offset the factors independently.
                stretch = 1 + (length+side)%3
                def lift(P,shift):
                    return [z]*shift+sum(([x]+[z]*(stretch-1) for x in P[:-1]),[])+[P[-1]]
                a,b = lift(a,side+1),lift(b,3-side)
                require(conv(a,b)==[z]*4+[e]+[z]*(p*stretch-1)+[e],"sparse shift")
                U,V = basis(a),basis(b)
                h,k = len(U)-1,len(V)-1
                powers = [[e]]
                for _ in range(h):
                    powers.append(mul(powers[-1],V))
                # The factor field may be smaller than the ambient cyclotomic field.
                # Close the joint generating set under multiplication independently.
                K = [e]
                for _ in range(n):
                    larger = mul(K,U+V)
                    if len(larger)==len(K):
                        break
                    K = larger
                degree = len(K)
                require(len(powers[h])==degree and degree<=comb(h+k,h),"power or count")
                if degree<n and "ambient_vs_generated" not in negative:
                    negative["ambient_vs_generated"]=dict(p=p,cut=length,side=side,
                        ambient=n,generated=degree,naive_wrong_degree=n)
                results.append(dict(p=p,cut=length,side=side,scale=stretch,h=h,k=k,
                                    generated=degree,power_dimensions=list(map(len,powers)),modulus=mod))
                for i in range(len(a)+2):
                    front = basis([e]+a[:i])
                    cost = len(U)-len(front)
                    for j in sorted(set([max(0,cost-1),cost,h])):
                        lim = len(mul(U,powers[j]))
                        left = len(mul(front,powers[j]))
                        if j>=cost:
                            require(lim==left,"codimension prefix")
                            checked += 1
                        elif left<lim:
                            low += 1
                            if j and "one_less_power" not in negative:
                                negative["one_less_power"]=dict(p=p,cut=length,side=side,
                                    prefix=i,m=j,cost=cost,full=lim,reduced=left)
    require("one_less_power" in negative,"no strict prefix control")
    return dict(checked=checked,strict_failures_below_budget=low,examples=results)


def shift_checks(negative):
    # Rational test data need not have binary product. Only the row identities are tested.
    rows = lagged = 0
    a,b = Q(2,5),Q(3,7)
    for word in [(1,a,0,b,1),(a,0,b,0,1,1,0),(0,0,1,b,a,b,0,1)]:
        def y(i):
            return word[i] if 0<=i<len(word) else 0
        for d in (1,2,3,5,9):
            def D(i):
                return a*y(i)+b*y(i-d)
            for i in range(len(word)+d+1):
                for j in range(len(word)+d+1):
                    lhs = D(i)*y(j)-D(j+d)*y(i-d)
                    rhs = a*(y(i)*y(j)-y(i-d)*y(j+d))
                    require(lhs==rhs,"lagged identity")
                    telescope = sum(D(i-t*d)*y(j+t*d)-D(j+(t+1)*d)*y(i-(t+1)*d)
                                    for t in range(i//d+1))
                    require(telescope==a*y(i)*y(j),"telescoping")
                    rows += 1
                    lagged += i>=d
                    wrong = D(i)*y(j)-D(j)*y(i-d)
                    if wrong!=rhs and "missing_forward_shift" not in negative:
                        negative["missing_forward_shift"]=dict(i=i,j=j,d=d,
                            word=list(map(str,word)),expected=str(rhs),wrong=str(wrong))
    # Omitting a third position repeats a value but changes the actual row.
    require(a*1+b*0+a*1!=a*1+b*0,"extra occurrence")
    negative["third_position"]=dict(fractional_values=["2/5","3/7","2/5"],
        right_readings=[1,0,1],full="4/5",two_terms_only="2/5")
    return dict(rows=rows,lagged=lagged)


def quotient(word,d,truncate=False):
    # Symbolic quadratic space modulo linear terms. f,g are symbols, not sample reals.
    S = sorted(set(word)-set("01"))
    columns = ["".join(x) for x in combinations_with_replacement(S,2)]
    def unit(t):
        return tuple(int(c==t) for c in columns)
    def read(i):
        return word[i] if 0<=i<len(word) else "0"
    rows = []
    for i in range(len(word)+(0 if truncate else d)):
        u = unit("".join(sorted(("f",read(i)))))
        v = unit("".join(sorted(("g",read(i-d)))))
        rows.append(tuple(x+y for x,y in zip(u,v)))
    extra = [unit(c) for c in columns if "f" not in c and c!="gg"]
    return len(columns)-len(basis(rows+extra)),rows,columns


def elimination_checks(negative):
    total = doubles = square = 0
    for l in range(3,7):
        for middle in product("01fgz",repeat=l-2):
            w = "f"+"".join(middle)+"g"
            for d in (1,2,3,4,7):
                codim,rows,columns = quotient(w,d)
                require(codim==0,"missing quadratic generator")
                require(rows[l-1+d][columns.index("gg")]==1,"last square")
                doubles += d<l and w[-1-d]=="f"
                square += d>=l
                total += 1
    for name,w,truncate in [("missing_tail","fg",True),("wrong_last_value","fgz",False)]:
        codim,rows,columns = quotient(w,1,truncate)
        require(codim>0,"failed negative "+name)
        negative[name]=dict(word=w,d=1,discard_tail=truncate,columns=columns,
                            rows=[list(r) for r in rows],missing_dimensions=codim)
    _,rows,columns = quotient("fg",1)
    require(rows[1][columns.index("fg")]==2,"double contact")
    negative["coefficient_one_instead_of_two"]=dict(word="fg",row=1,d=1,
        columns=columns,actual=list(rows[1]),incorrect=[0,1,0])
    f = g = Q(2,5)
    values = {f,g}-{f}
    require(g*g not in {x*y for x in values for y in values},"duplicate complement")
    negative["equal_complements"]=dict(S=["f"],g="f",after_erasing_f=[],
        square_to_remove_present=False)
    return dict(words_with_gaps=total,double_contacts=doubles,gap_at_least_word_length=square)


def measure():
    negative = {}
    result = dict(prefix=prefix_checks(negative),shift=shift_checks(negative),
                  elimination=elimination_checks(negative),negative_controls=negative)
    return result


if __name__=="__main__":
    result=measure()
    save(ROOT/"evidence/controls.json",result)
    print(result["prefix"]["checked"],result["shift"],result["elimination"],sorted(result["negative_controls"]))
