"""Exact window geometry and recovery checks for the R14 proof. Python standard library."""
from collections import Counter
from fractions import Fraction
import json
from pathlib import Path
import sys

def check(condition, detail):
    if not condition:
        raise ValueError(detail)

def classify(g,p,q,r):
    if min(p,q)<=4: return "short_factor"
    if p+r>5 and (q>5 or p+r<g): return "original_window"
    if p==5 and r==0: return "long_factor_touches"
    if q==5 and p+r==g: return "short_factor_touches"
    raise ValueError((g,p,q,r))

def geometry_sweep():
    kinds=Counter()
    for g in range(6,81):
        for p in range(g):
            for q in range(g):
                for r in range(min(g-1,g+5-p-q)+1):
                    k=classify(g,p,q,r)
                    n=g+5; s=2*g+5-q; low= g+p+r; upper=2*g+5-p-r
                    check(low<=s and p+q<min(low,upper),(g,p,q,r,"prefix"))
                    if k=="original_window":
                        check(n<low and n<upper and p+q<=n,"original window")
                    if k=="long_factor_touches":
                        check(low==n<upper,"contact A")
                    if k=="short_factor_touches":
                        check(upper==n and low==s==2*g,"contact B")
                    kinds[k]+=1
    return dict(kinds)

def sparse(values): return {i:v for i,v in enumerate(values) if v}

def plus(*polys):
    out={}
    for p in polys:
        for i,v in p.items(): out[i]=out.get(i,0)+v
    return {i:v for i,v in out.items() if v}

def shifted(p,offset): return {i+offset:x for i,x in p.items()}

def product(a,b):
    out={}
    for i,x in a.items():
        for j,y in b.items(): out[i+j]=out.get(i+j,0)+x*y
    return out

def cut(p,left,right): return {n-left:x for n,x in p.items() if left<=n<=right}
def val(P,i): return P.get(i,0)
def scaled(p,c): return {i:c*v for i,v in p.items() if c*v}

def four_slices(F,offset,L,upper,d):
    return (cut(F,0,offset-1),cut(F,offset,d),cut(F,L,L+upper-1),cut(F,L+upper,L+d))

def all_pair_masks(g,p,q,r,case):
    d,L,b=2*g+5,3*g+5,2*g+5-p
    M=L+p;s=d-q;t=g+p+r;v=b-r
    offset=min(t,v)
    allowed=({0:range(0,p+1),1:range(t,s+1),2:range(L,M+1)},
             {0:range(0,q+1),1:range(v,b+1)})
    expect=((0,1),(1,2),(2,3))
    pairs=0
    for a,ar in allowed[0].items():
        for c,cr in allowed[1].items():
            for i in ar:
                for j in cr:
                    n=i+j
                    section=0 if n<offset else 1 if n<=d else 2 if L<=n<L+v else 3 if L+v<=n<=L+d else -1
                    check(section==expect[a][c],(case,g,p,q,r,i,j,n))
                    pairs+=1
    return pairs

def word(n,seed,first=None,last=None):
    digits=[0,Fraction(2,7),Fraction(7,11),Fraction(3,5),1]
    data=[digits[((i*i+3*i+seed)%13+seed*i)%5] for i in range(n+1)]
    if first is not None: data[0]=first
    if last is not None: data[n]=last
    return sparse(data)

def recover_A(I,J,K,T,h,N):
    C,E,P={},{},{}
    for n in range(N+1):
        cn=val(K,n)-sum(x*val(E,n-i) for i,x in T.items() if 0<i<=n)
        if cn: C[n]=cn
        en=val(J,n)-val(P,n-h)-sum(x*val(E,n-i) for i,x in C.items() if 0<i<=n)
        if en: E[n]=en
        # C0=E0=1, and P0=1 follows from I0.
        pn=val(I,n)-sum(val(P,n-i)*x for i,x in E.items() if 0<i<=n)
        if pn: P[n]=pn
    return P,C,T,E

def recover_B(I,J,K,T,h,N):
    D,H,P,E={},{},{},{}
    for n in range(N+1):
        if n==0:
            D[0]=0; H[0]=P[0]=E[0]=1
            check((val(I,0),val(J,0),val(K,0),val(T,0))==(1,1,1,0),"initial digits")
            continue
        dn=val(T,n)-sum(val(D,n-j)*v for j,v in H.items() if 0<j<n)
        if dn: D[n]=dn
        hn=val(K,n)-sum(v*val(E,n-i) for i,v in D.items() if 0<i<=n)
        if hn: H[n]=hn
        pn=val(J,n)-val(E,n-h)-sum(val(P,n-j)*v for j,v in H.items() if 0<j<=n)
        if pn: P[n]=pn
        en=val(I,n)-sum(v*val(E,n-i) for i,v in P.items() if 0<i<=n)
        if en: E[n]=en
    D.pop(0,None)
    return P,D,E,H

def rational_A(g,q):
    p,r=5,0;d,L=2*g+5,3*g+5;t,v,h=g+5,2*g,g-5
    P,E,C,D=word(5,g+1,first=1),word(q,q,first=1),word(g-q,3,first=1,last=1),word(5,5,first=0,last=1)
    A=plus(P,shifted(C,t),shifted(D,L)); B=plus(E,{v:1})
    F=product(A,B); I,J,K,T=four_slices(F,t,L,v,d)
    check((I,J,K,T)==(product(P,E),plus(product(C,E),shifted(P,h)),plus(product(D,E),C),D),"A four slices")
    check(recover_A(I,J,K,T,h,d)==(P,C,D,E),"A rational reconstruction")

def rational_B(g,p,occupied):
    q,r=5,g-p;d,L=2*g+5,3*g+5;v,s,h=g+5,2*g,g-5
    P=word(p,p+1,first=1);E=word(5,g+1,first=1)
    H=word(r,3,first=int(occupied),last=1);D=word(p,g,first=0 if occupied else 1,last=1)
    alpha=1 if occupied else Fraction(2,7)
    A=plus(P,{s:alpha},shifted(D,L));B=plus(E,shifted(H,v))
    F=product(A,B);I,J,K,T=four_slices(F,v,L,v,d)
    check((I,J,K,T)==(product(P,E),plus(product(P,H),shifted(scaled(E,alpha),h)),plus(product(D,E),scaled(H,alpha)),product(D,H)),"B four slices")
    if occupied:
        check(recover_B(I,J,K,T,h,d)==(P,D,E,H),"B rational reconstruction")
    else:
        check(cut(F,0,v)==I,"empty contact inclusive endpoint")

def actual(g,p,q,r,A,B):
    d,L=2*g+5,3*g+5;M=L+p;b=d-p
    check(max(A)==M and max(B)==b and 0 in A and 0 in B,"normalized endpoint")
    Ar={M-i for i in A};Br={b-j for j in B}
    check((d-max(i for i in A if i<=d),d-max(i for i in Ar if i<=d))==(q,r),"actual widths")
    f=Counter(i+j for i in A for j in B)
    check(all(v==1 and (n<=d or n>=L) for n,v in f.items()) and f[d]==f[L]==1 and any(i<=d and i+b>=L for i in A),"binary crossing")
    def end(AA,BB,width):
        n=g+5
        return (sum(n-i in BB for i in AA),sum(i<=p and n-i<=width and n-i in BB for i in AA))
    return end(A,B,q),end(Ar,Br,r)

def main():
    counts=geometry_sweep(); checked=Counter()
    for g in range(6,51):
        for q in range(5,g):
            checked["A_possible_pairs"]+=all_pair_masks(g,5,q,0,"A")
            checked["A_band_choices"]+=1
            if g<=25:
                rational_A(g,q);checked["A_exact_rational_recoveries"]+=1
        for p in range(5,g):
            r=g-p
            checked["B_possible_pairs"]+=all_pair_masks(g,p,5,r,"B")
            checked["B_band_choices"]+=1
            if g<=25:
                rational_B(g,p,True); rational_B(g,p,False)
                checked["B_exact_rational_recoveries"]+=1;checked["B_empty_contact_controls"]+=1
    fam=Counter()
    for g in range(7,81):
        if g>=13:
            end,_=actual(g,5,g-1,0,{0,5,g+5,g+6,3*g+10},{0,6,2*g})
            check(end==(1,0),"A occupied contact");fam["A_occupied"]+=1
        if g>=18:
            front,back=actual(g,g-5,5,5,{0,6,2*g,4*g-7,4*g},{0,5,g+5,g+10})
            check(front==back==(1,0),"two occupied contacts");fam["B_both_windows_changed"]+=1
        front,_=actual(g,g-1,5,1,{0,2*g,3*g+5,4*g+4},{0,5,g+6})
        check(front==(0,0),"empty B contact");fam["B_empty"]+=1
    result={"parameter_sweep_g":[6,80],"parameter_counts_for_necessary_geometric_bounds_only":counts,
        "full_allowed_pair_sweep_g":[6,50],"exact_rational_series_tests_g":[6,25],"counts":dict(checked),
        "explicit_binary_families_through_g":80,"family_samples":dict(fam),
        "scope":"Numerical parameter bounds, exhaustive possible index pairs in those masks, exact rational identity and recovery tests, and actual binary examples. The arbitrary-g proof is in the task brief; these are not new Lean builds."}
    data=(json.dumps(result,indent=2)+"\n").encode()
    if len(sys.argv)==2: Path(sys.argv[1]).write_bytes(data)
    sys.stdout.buffer.write(data)
if __name__=="__main__":
    main()

