"""Search for forbidden exponent pairs and recompute concrete products by integer convolution."""
from collections import Counter
import argparse
import json
from pathlib import Path


def local_scan(d,k):
    L,n=2*d-k,3*d-k
    if not 0<=k<d:
        raise ValueError("expected separated blocks")
    matches=Counter()
    for p in range(k+1):
        for q in range(k-p+1):
            b,s,M=d-p,d-q,L+p
            # These are supersets of actual support positions, from translating by 0,b,s.
            left=[i for i in range(M+1) if (i<=s or i>=L) and (i+b<=d or i+b>=L)]
            right=[j for j in range(b+1) if s+j<=d or s+j>=L]
            for i in left:
                for j in right:
                    low=i+j<=k
                    high=i+j>=n-k
                    selected_low=i<=p and j<=q
                    selected_high=i>=L and j>=L-s
                    matches["position_tests"]+=1
                    assert not selected_low or low
                    assert not selected_high or high
                    if low!=selected_low:
                        matches["extra_low"]+=1
                        if 2*k<d:
                            raise ValueError(("strict low",d,k,p,q,i,j))
                        if 2*k==d:
                            assert (p,i,j)==(0,k,0) or (q,i,j)==(0,0,k)
                            # When the low part is needed, the only other case is saturated at L.
                            assert q==0 or (M==L and i+b==L)
                    if high!=selected_high:
                        matches["extra_high"]+=1
                        if 2*k<d:
                            raise ValueError(("strict high",d,k,p,q,i,j))
                        if 2*k==d:
                            assert (p+q,i,j)==(0,2*k,2*k) or (p+q,i,j)==(k,M,q)
                            assert (s==b==d) or (L-s==b)
    return {"d":d,"k":k,"L":L,**{key:matches[key] for key in ("position_tests","extra_low","extra_high")}}


def explicit(A,B,d,L):
    n,k=d+L,2*d-L
    values=Counter(i+j for i in A for j in B)
    assert max(values.values())==1 and {0,d,L,n}<=set(values)
    assert not any(d<e<L for e in values)
    s,b=max(i for i in A if i<=d),max(B)
    p,q=d-b,d-s
    extras_low=[(i,j) for i in A for j in B if i+j<=k and not(i<=p and j<=q)]
    extras_high=[(i,j) for i in A for j in B if i+j>=n-k and not(i>=L and j>=L-s)]
    return {"d":d,"L":L,"k":k,"A":A,"B":B,"V":sorted(e for e in values if e<=d),
            "W":sorted(e-L for e in values if e>=L),"extra_low":extras_low,"extra_high":extras_high}


def main(out):
    # All strictly separated and critical configurations through d=22, including d=21,k=10.
    # Also inspect one step below the critical gap and the named boundary examples.
    table=[local_scan(d,k) for d in range(1,23) for k in range(min(d-1,d//2+1)+1)]
    examples=[explicit([0,4,8],[0,2],4,6),explicit([0,3,6],[0,1],3,4),
              explicit([0,28,29,30,50,51,52,53],[0,27],30,50)]
    for row in examples[:2]:
        assert row["extra_low"] and row["extra_high"]
    assert not examples[2]["extra_low"] and not examples[2]["extra_high"]
    witness=explicit([0,29,30,52,53],[0,21,25,27],30,50)
    support=set(witness["V"]) | {50+j for j in witness["W"]}
    for name,S in [("forward",support),("reverse",{80-i for i in support})]:
        increasing=sorted(S)
        possible=[(left,start) for left,start in zip(increasing,increasing[1:])
                  if start>=max(2*left,80-start) or
                  (left==80-start and left>=2 and start>=2*left-1)]
        assert not possible
        witness[name+"_earlier_eligible_cuts"]=possible
        assert any(i>0 and 2*i in S for i in S)
    examples.append(witness)
    obj={"parameter_rows":len(table),"position_tests":sum(x["position_tests"] for x in table),
         "examples":examples,"rows":table}
    out.write_text(json.dumps(obj,indent=2)+"\n",encoding="utf8",newline="\n")
    print(obj["parameter_rows"],"parameter pairs,",obj["position_tests"],"position tests")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("output",type=Path)
    main(p.parse_args().output)
