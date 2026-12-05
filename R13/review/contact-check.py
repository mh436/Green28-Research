"""Check fifth-layer contact indices and explicit examples using only integer arithmetic."""
from collections import Counter
from itertools import product
import json
from pathlib import Path
import sys

def verify(condition, detail):
    if not condition:
        raise ValueError(str(detail))

def ordered_pairs(degree, p, g, support, n):
    return {(n-j,j) for j in support
            if 0 <= n-j <= degree and (n-j <= p or n-j >= g+p)}

def check_geometry(g, a, u):
    z=5-a-u
    p=g+a
    b=g+5-a
    d,L=2*g+5,3*g+5
    degree=L+p
    A={0,d-u,degree}
    B={0,u,g+u,b}
    counts=Counter(i+j for i in A for j in B)
    mirror={degree-i for i in A}
    verify(all(n<=d or L<=n for n in counts) and max(counts.values())==1,(g,a,u,"geometry"))
    verify(d in counts and L in counts and d-max(i for i in A if i<=d)==u and
           d-max(i for i in mirror if i<=d)==z and d-u+b>=L,(g,a,u,"widths"))
    return p,b,degree

def check_interfaces(g,a,u,z,checked):
    p,b,degree=check_geometry(g,a,u)
    low=set(range(u+1))
    upper=set(range(b-z,b+1))
    high=low|upper
    def pairs(n,which=high):
        return ordered_pairs(degree,p,g,which,n)
    def row(n,expected,which=high):
        verify(pairs(n,which)==set(expected),(g,a,u,z,n,"diagonal",pairs(n,which),expected))
        checked["listed_diagonals"]+=1
    def direct(n):
        return {(n-j,j) for j in low if 0<=n-j<=p}
    def exterior(n,expected):
        verify(pairs(n)==direct(n)|set(expected),(g,a,u,z,n,"interface"))
        checked["rectangle_diagonals"]+=1
    def check_up_to(top):
        for n in range(top+1):
            exterior(n,[(n-j,j) for j in upper if 0<=n-j<=p])
    if a==0:
        check_up_to(p+u)
        exterior(p+u,{(0,b-z)})
        if (u,z)==(5,0):
            rev={b-j for j in high}
            for k in range(1,5):
                row(b-k,[(i,b-k-i) for i in range(6-k)],rev)
            for k in range(1,5):
                row(k,[(k,0)],rev)
        if (u,z)==(2,3):
            row(b-1,[(0,b-1),(1,b-2),(2,b-3)])
    if a==1 and u>=z:
        check_up_to(p+u)
        if (u,z)==(4,0):
            exterior(b,[(0,b)])
            exterior(b+1,[(1,b)])
            verify(direct(b+1)=={(p,4)},"quartic last diagonal")
            row(b+2,[(2,b)])
            row(b-2,[(0,b-2),(1,b-3),(2,b-4)],{b-j for j in high})
        if (u,z)==(3,1):
            exterior(b-1,[(0,b-1)])
            exterior(b,[(1,b-1),(0,b)])
        if (u,z)==(2,2):
            exterior(b-2,[(0,b-2)])
            exterior(b-1,[(0,b-1),(1,b-2)])
            verify(direct(b-1)=={(p,2)},"balanced last diagonal")
    if a==2 and u>=z:
        check_up_to(p+u)
        if (u,z)==(3,0):
            exterior(b,[(0,b)])
            exterior(b+1,[(1,b)])
            exterior(b+2,[(2,b)])
            verify(direct(b+1)=={(b-1,2),(b-2,3)} and direct(b+2)=={(b-1,3)},"cubic interface")
        if (u,z)==(2,1):
            exterior(b-1,[(0,b-1)])
            exterior(b,[(1,b-1),(0,b)])
            exterior(b+1,[(2,b-1),(1,b)])
            verify(direct(b+1)=={(b-1,2)},"quadratic last diagonal")
    if a==3:
        row(b+2,[(b,2),(2,b)],{0,2,b})
    checked["width_allocations"]+=1
    checked["actual_binary_examples"]+=1

# States 0, 1, 2 denote zero, strictly fractional, and one.
def possible_binary(terms):
    return (terms.count(2)==1 and terms.count(1)==0 or
            terms.count(2)==0 and terms.count(1)!=1)

def check_quadratic_ends():
    survivors=0
    for A1,A2,B1,B2,C1,C2,D1,D2 in product(range(3),repeat=8):
        if any([A1*D1,A2*D2,C1*B1,C2*B2]): continue
        if not all(possible_binary(v) for v in
                   ([A1,B1],[A2,min(A1,B1),B2],[C1,D1],[C2,min(C1,D1),D2])): continue
        survivors+=1
        verify(1 not in (B1,B2) or 1 not in (D1,D2),"two fractional ends")
    return {"initial_assignments":3**8,"necessary_conditions_pass":survivors,
            "pass_with_fractional_digit_in_both_ends":0}

def main():
    checked=Counter()
    for g in range(6,81):
        for a in range(6):
            for u in range(6-a):
                check_interfaces(g,a,u,5-a-u,checked)
    report={"g_tested_inclusive":[6,80],"ordered_width_allocations_per_g":21,
            "geometry_and_contact_checks":dict(checked),"generic_two_digit_end_test":check_quadratic_ends(),
            "scope":"Exact index and trichotomy checks for the written argument. The parameter-uniform theorem awaits Lean formalization."}
    text=json.dumps(report,indent=2)+"\n"
    if len(sys.argv)==2:
        Path(sys.argv[1]).write_bytes(text.encode())
    print(text,end="")
if __name__=="__main__":
    main()

