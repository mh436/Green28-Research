"""Exact support tests for the two wide rectangles, their mixed sum and actual widths."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]

def subsets(fixed, optional):
    optional = sorted(set(optional)-fixed)
    for n in range(len(optional)+1):
        for taken in combinations(optional,n):
            yield fixed.union(taken)

def product(A,B):
    return Counter(i+j for i in A for j in B)

def reflected(A):
    return {max(A)-i for i in A}

def end_width(A,d):
    return d-max(i for i in A if i<=d)

def example(g,p,r,A,B):
    d,L = 2*g+4,3*g+4
    F = product(A,B)
    assert max(F.values()) == 1 and all(n<=d or L<=n for n in F)
    b=max(B)
    assert max(A)==L+p and b+p==d and end_width(A,d)==g+r
    assert any(i<=d and L<=i+b for i in A)
    return {"g":g,"p":p,"r":r,"t":4-p-r, "d":d,"L":L,"A":sorted(A),"B":sorted(B),
            "F":sorted(F),"q":end_width(A,d),"q_reverse":end_width(reflected(A),d),
            "inner_endpoints_both_occupied":d in F and L in F,
            "R08_large_deficit_applies":p>=g}

def check(g,p,r,A,B,F,values):
    d,L=2*g+4,3*g+4
    q,t=g+r,4-p-r
    s,u,b=d-q,g+q,max(B)
    assert s==g+p+t and b==u+t and s+b==L+t
    assert end_width(A,d)==q and s in A and L<=s+b
    D={i-L for i in A if i>=L}
    E={j for j in B if j<=q}
    G={j-u for j in B if j>=u}
    C={i-(g+p) for i in A if g+p<=i<=s}
    H=product(D,E)
    assert {n-L-u for n in F if n>=L+u}==set(product(D,G))
    assert max(D)==p and max(G)==t and p!=t and t not in D and C.isdisjoint(D)
    assert H[0]==(0 in D) and H[p]==1 and H[t]==0 and max(H.values())==1
    for m in range(t+1):
        mixed=sum((i in C)*(t+m-i in G) for i in range(m,t+1))
        assert F[L+m]==H[m]+mixed
        if p>0 and m>0 and m!=p:
            values[p,r,t,m].add(H[m])
    for m in range(t+1,p+q+1):
        assert H[m]==F[L+m]
    if (p,r,t)==(2,1,1) and 0 in D:
        assert F[s]==(s in A)+(2 in A)*(q in B)==1
        assert F[L+1]==(s in A)+(1 in B)==1 and 1 not in B
    return (d in F and L in F), (0 not in D), (0 not in G)

def main():
    rows=[]
    values=defaultdict(set)
    # At the first two g, enumerate every subset of each permitted band,
    # with constants, leading coefficients and the actual middle endpoint fixed.
    for g in (5,6):
        d,L=2*g+4,3*g+4
        for p in range(5):
            for r in range(5-p):
                q,t=g+r,4-p-r
                s,u,b=d-q,g+q,d-p
                As=list(subsets({0,s,L+p}, set(range(p+1)) | set(range(g+p,s+1)) | set(range(L,L+p+1))))
                Bs=list(subsets({0,b}, set(range(q+1)) | set(range(u,b+1))))
                counts=Counter()
                for A in As:
                    for B in Bs:
                        F=product(A,B)
                        if max(F.values())>1:
                            counts["repeated_sum"]+=1
                            continue
                        if any(d<n<L for n in F):
                            counts["gap_violation"]+=1
                            continue
                        inner,d0hole,g0hole=check(g,p,r,A,B,F,values)
                        counts["valid"]+=1
                        counts["two_inner_endpoints"]+=int(inner)
                        counts["D_constant_zero"]+=int(d0hole)
                        counts["G_constant_zero"]+=int(g0hole)
                assert counts["valid"]+counts["repeated_sum"]+counts["gap_violation"]==len(As)*len(Bs)
                rows.append(dict(g=g,p=p,r=r,t=t,tried=len(As)*len(Bs),**dict(counts)))
    # The same actual width with different values of the one nonterminal mixed site.
    witnesses=[]
    for g in (6,12,35,257):
        p,r=1,0
        d,L=2*g+4,3*g+4
        A={0,g+4,L+1}
        for present in (False,True):
            B={0,g,2*g,2*g+3}
            if present:
                B.add(1)
            row=example(g,p,r,A,B)
            F=product(A,B)
            check(g,p,r,A,B,F,values)
            row["H2"]=product({1},{j for j in B if j<=g})[2]
            assert row["q_reverse"]==3 and row["H2"]==int(present)
            witnesses.append(row)
    # These rational arrays realize only the low recurrence. The wide
    # suffix theorem excludes the nonbinary fourth entry from a full example.
    traces=[]
    for x in (Fraction(1,5),Fraction(1,3),Fraction(1,2),Fraction(2,3),Fraction(4,5)):
        b=[Fraction(1)]
        for _ in range(4):
            b.append(1-x*b[-1])
        assert all(0<v<1 for v in b[1:])
        traces.append({"a1":str(x),"b0_through_b4":[str(v) for v in b]})
    six=[(p,r,4-p-r,m) for p in range(1,5) for r in range(5-p)
         for m in range(1,4-p-r+1) if m!=p]
    assert len(six)==6 and not values[2,0,2,1]
    assert values[1,0,3,2]=={0,1}
    assert all(values[key]=={0} for key in six if key not in [(1,0,3,2),(2,0,2,1)])
    result={"arithmetic":"integer support convolution; exact rational local traces",
            "all_binary_support_assignments_tested":sum(x["tried"] for x in rows),
            "valid_actual_crossings":sum(x.get("valid",0) for x in rows),
            "valid_with_both_inner_endpoints":sum(x.get("two_inner_endpoints",0) for x in rows),
            "degree_rows":rows, "values_at_six_sites":[{"p_r_t_m":list(x),"observed_H":sorted(values[x])} for x in sorted(six)],
            "explicit_witnesses":witnesses,"fractional_prefixes_only":traces}
    (ROOT/"logs/support-checks.json").write_bytes((json.dumps(result,indent=2)+"\n").encode())
    print(result["all_binary_support_assignments_tested"],"support pairs;",result["valid_actual_crossings"],
          "valid crossings;",result["valid_with_both_inner_endpoints"],"with both inner endpoints.")

if __name__=="__main__":
    main()
