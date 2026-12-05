"""Fifth-layer central support certificate. Python standard library only.

Rows come from R04 TightA/TightB for any chosen positive central coefficient.
This checker enumerates ordinary integer sums at a representative stride, separately
checks the row separation inequality at the minimum stride, and tests the smallest
stride independently. A surviving support is also tested with unit weights.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path
import argparse
import json

def interval(lo, hi):
    return range(lo, hi+1)

def cells(ranges):
    return [(row, offset) for row, (lo,hi) in enumerate(ranges) for offset in interval(lo,hi)]

def supports(positions, required):
    choices = sorted(set(positions) - required)
    for count in range(len(choices)+1):
        for selected in combinations(choices,count):
            yield tuple(sorted((*required,*selected)))

def parameters():
    for p,q,r,u in product(range(6),repeat=4):
        if q<=u and p+u+r<=5 and p+q>0 and p+r>0:
            yield p,q,r,u

def setup(shape, g):
    p,q,r,u=shape
    ca=cells([(0,p),(p+r,5-u),(5-u,5-q),(5,5+p)])
    cb=cells([(0,q),(q,5-p-r),(5-p-r,5-p)])
    by_row=defaultdict(list)
    for (i,e),(j,f) in product(ca,cb):
        by_row[i+j].append(e+f)
    assert all(0<=min(values)<=max(values)<=10 for values in by_row.values())
    assert all(max(by_row[m])-min(by_row[m+1])<=5 for m in range(5))
    # At stride 6 adjacent rows are already disjoint and strictly ordered.
    # They get farther apart at every larger stride. The same applies to factor
    # rows by the presence of both (0,0) endpoints.
    assert all(m*6+max(by_row[m])<(m+1)*6+min(by_row[m+1]) for m in range(5))
    pos=lambda c: c[0]*g+c[1]
    a_positions=list(map(pos,ca)); b_positions=list(map(pos,cb))
    req_a={0,g+p+r,2*g+5-q,3*g+5+p}
    req_b={0,g+u,2*g+5-p}
    assert len(req_a)==4 and req_a<=set(a_positions) and len(req_b)==3 and req_b<=set(b_positions)
    assert len(set(a_positions))+len(set(b_positions))==17-q-r
    return a_positions,b_positions,req_a,req_b

def check(g):
    counts=Counter()
    survivors=[]
    summary=[]
    for par in parameters():
        p,q,r,u=par
        apos,bpos,af,bf=setup(par,g)
        outcomes=Counter()
        b_supports=list(supports(bpos,bf))
        for a in supports(apos,af):
            for b in b_supports:
                outcomes["inputs"]+=1
                diagonal=defaultdict(list)
                for i,j in product(a,b):
                    diagonal[i+j].append((i,j))
                if any(2*g+5<n<3*g+5 for n in diagonal):
                    continue
                outcomes["gap_pass"]+=1
                marks_a={0,max(a)}; marks_b={0,max(b)}
                for pairs in diagonal.values():
                    if len(pairs)==1:
                        i,j=pairs[0]
                        marks_a.add(i); marks_b.add(j)
                clash=any(len(pairs)>1 and any(i in marks_a and j in marks_b for i,j in pairs)
                          for pairs in diagonal.values())
                if clash:
                    continue
                outcomes["saturation_pass"]+=1
                assert marks_a==set(a) or marks_b==set(b)
                if all(len(pairs)==1 for pairs in diagonal.values()):
                    outcomes["all_diagonals_unique"]+=1
                else:
                    raise AssertionError(("non-unique survivor",par,a,b))
                assert marks_a==set(a) and marks_b==set(b)
                assert 2*g+5-max(x for x in a if x<=2*g+5)==q
                assert 2*g+5-max(max(a)-x for x in a if max(a)-x<=2*g+5)==r
                central=[j for j in b if q<j and r<max(b)-j]
                assert central==[g+u] and len(b)==3 and p in (1,3)
                assert 2*g+5 in diagonal and 3*g+5 in diagonal
                survivors.append(dict(shape=par,A=a,B=b))
        assert outcomes["inputs"]==2**(10-q-r)
        counts.update(outcomes)
        summary.append(dict(p=p,q=q,qr=r,u=u,**outcomes))
    return dict(stride=g,parameter_tuples=len(summary),totals=dict(counts),by_parameter=summary,
                flagged_survivors=survivors,
                distinct_surviving_supports=len({(s["A"],s["B"]) for s in survivors}))

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    small=check(6); large=check(11)
    assert small["by_parameter"]==large["by_parameter"]
    assert small["parameter_tuples"]==90 and small["totals"]==dict(inputs=34368,gap_pass=18144,saturation_pass=16,all_diagonals_unique=16)
    if args.output:
        args.output.write_text(json.dumps(large,indent=2)+"\n",encoding="utf8")
    print(json.dumps({k:large[k] for k in ["parameter_tuples","totals","distinct_surviving_supports"]}))

