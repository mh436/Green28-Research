"""Small exact cross-checks for the R17 research brief; standard library only.

The fixed search ranges below exercise hypotheses and threshold cases. They are
not used to deduce an unbounded sumset theorem or a support-17 fairness claim.
"""
from collections import Counter
from itertools import combinations
import json

def bits(mask):
    return [i for i in range(mask.bit_length()) if mask & 1 << i]

def subsets_upto():
    # The first and largest X entries are units, with diameter strictly larger than Y.
    counts=Counter()
    tight={}
    reversed_size=None
    for D in range(2,12):
        right_vectors=[(mask,bits(mask)) for mask in range(1,1<<D,2) if mask.bit_count()>=3]
        for x0 in range(1,1<<D,2):
            X=x0 | 1<<D
            if X.bit_count()<3:continue
            r=X.bit_count()
            corner_flags=sum(1<<(D-x) for x in bits(X))
            for Y,ys in right_vectors:
                if (corner_flags&Y)!=1:continue  # only x=D, y=0 can represent D
                S=0
                for y in ys:S |= X<<y
                c=len(ys);s=S.bit_count()
                residues=(S&((1<<D)-1)) | S>>D
                lower=s-r-2*c+2
                assert residues.bit_count()>=r+c-2 and lower>=0 and ((S&(S>>D)) & Y)==Y
                counts["unique_long_corner"]+=1
                if lower==0:
                    assert S&(S>>D)==Y and residues.bit_count()==r+c-2
                    counts["fold_bound_equality"]+=1
                e=ys[-1]
                if sum(1 for y in ys if X>>(e-y)&1)!=1:continue
                counts["both_opposite_corners_unique"]+=1
                if lower==0:
                    counts["both_unique_and_tight"]+=1
                    if (r,c) not in tight:tight[r,c]={"X":bits(X),"Y":ys,"s":s}
                if c>r and reversed_size is None:reversed_size={"X":bits(X),"Y":ys,"s":s}
    return {"diameter_max":11,"minimum_sizes":3,"counts":dict(counts),
            "tight_examples":{f"{r}x{c}":v for (r,c),v in sorted(tight.items())},
            "shorter_diameter_larger_cardinality":reversed_size}

def cyclic():
    ncases=0
    for n in range(2,9):
        sets=[set(bits(mask)) for mask in range(1,1<<n,2)]
        for A in sets:
            for B in sets:
                if any((-b)%n in A for b in B if b):continue
                ncases+=1
                assert len({(a+b)%n for a in A for b in B})>=len(A)+len(B)-1
    return {"max_group_order":8,"unique_zero_cases":ncases}

def counts17():
    # r<=c by cardinality. For the folding bound try the more permissive diameter orientation.
    pools={}
    for K in (17,18):
        weak=[(r,c) for r in range(3,K) for c in range(r,K) if r+c+2<=K]
        folded=[(r,c) for r,c in weak if c+2*r-2<=K]
        orientations=[(larger,shorter) for r,c in weak for larger,shorter in sorted({(r,c),(c,r)})
                      if larger+2*shorter-2<=K]
        pools[K]={"r16_size_pairs":len(weak),"with_fold_size_pairs":len(folded),"fold_pairs":folded,
                  "admissible_diameter_orientations":len(orientations)}
    return pools

def product(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return tuple(p)

def weights():
    # The middle fractional column must give 1-u*w = k*(1-u).
    assert product((1,-1),(1,0,1))==(1,-1,1,-1)
    assert product((1,-1),(1,1,1))==(1,0,0,-1)
    # Controls for the three-class sign obstruction, with each entire sum class recomputed.
    anchors=(9,10,11,13,14,17)
    X=(0,*anchors,29);Y=(0,*anchors,30)
    groups=lambda s:{(x,y) for x in X for y in Y if x+y==s}
    for i in anchors:assert groups(i)=={(0,i),(i,0)}
    for i,j,k in ((9,11,10),(9,17,13),(11,17,14)):
        assert groups(i+j)=={(i,j),(j,i),(k,k)}
    return {"two_middle_count_identities":True,"odd_cycle_edges":[[9,11],[9,17],[11,17]],
            "odd_cycle_support_size":len({x+y for x in X for y in Y})}

def main():
    return {"fold":subsets_upto(),"cyclic":cyclic(),"cap_sizes":counts17(),"weights":weights()}
if __name__=="__main__":print(json.dumps(main(),ensure_ascii=False,indent=2))
