"""Independent local arithmetic and boundary checks. The deletions are abstract assignments."""
from fractions import Fraction as F
from itertools import combinations, product
import json
from pathlib import Path
import runpy

from cores import build, initial, layout, rows_for
from scalars import COUNTS, ROOT, REVIEW, seed, survivors


def removed_witnesses():
    original=runpy.run_path(str(REVIEW))
    tables=original["get_alphabets"]()
    expected=json.loads((ROOT/"review/Green28-R18-three-values-evidence.json").read_bytes())
    records=[]
    controls=[]
    for index,((key,centers),(p,points)) in enumerate(zip(original["CORES"].items(),survivors(),strict=True)):
        groups=tables[key]
        rows=set(rows_for(p))
        independent={r for r in product(range(5),repeat=5) if tuple(sorted(r[1:])) in groups[r[0]]}
        assert rows==independent
        model,nodes,size=original["solve"](groups,points)
        assert model is None
        _,ours=build(index,p,points)
        assert nodes==ours
        for omit in range(len(points)):
            reduced=points[:omit]+points[omit+1:]
            solution,_,_=original["solve"](groups,reduced)
            assert solution is not None
            sites=sorted({j for s in reduced for j in layout(s)})
            assignment=dict(zip(sites,solution,strict=True))
            assert all(initial(s)[0] & (1<<v) for s,v in assignment.items())
            assert all(tuple(assignment[z] for z in layout(s)) in rows for s in reduced)
            controls.append(dict(case=index,omitted=omit,sites=sites,symbols=solution))
        records.append(dict(trace=key[0],norm=key[1],third_value=list(key[2:]),centers=len(centers),
                    sites=size,contradiction_nodes=nodes,deletion_controls=len(centers)))
    assert records==expected["results"] and len(records)==9 and len(controls)==33
    return controls,records


def integer_padding():
    letters=(F(0),F(1),F(2,5),F(3,5),F(4,7))
    centers=sorted({s for _,core in survivors() for s in core})
    sites={s for point in centers for s in layout(point)}
    total=negative=above=collided=prezero_live=0
    for a,t,b,d in combinations(range(1,10),4):
        offsets=(0,a,b,d)
        delta=tuple(p-t for p in offsets)
        pos=lambda s:t+sum(i*j for i,j in zip(s,delta))
        if len({pos(s) for s in sites})<len(sites):collided+=1
        # These exact rational words test the convolution identity without assuming a binary product.
        word=[letters[(i*i+2*i+a)%5] for i in range(11)]
        coeff=lambda i:word[i] if 0<=i<len(word) else F(0)
        polynomial={0:F(1),a:F(1),t:letters[2],b:F(1),d:F(1)}
        out={}
        for i,x in polynomial.items():
            for j,y in enumerate(word):out[i+j]=out.get(i+j,F(0))+x*y
        for s in sites:
            z=pos(s);mask,kind=initial(s)
            if kind=="negative":assert z<0
            if kind=="before":assert z<t
            # Anchors encode normalization and unit saturation only for true binary products.
            if isinstance(kind,tuple):
                assert z=={"W.t":t,"0":0,"W.a":a,"W.b":b,"W.d":d,"W.a+W.t":a+t}[kind[0]]
        for s in centers:
            z=pos(s);neighbors=[pos(c) for c in layout(s)[1:]]
            assert neighbors==[z+t-p for p in offsets]
            mass=letters[2]*coeff(z)+sum(map(coeff,neighbors))
            assert mass==out.get(z+t,0)
            total+=1;negative+=z<0;above+=z>=len(word)
            prezero_live+=z<0 and mass!=0
    assert negative and above and collided and prezero_live
    return dict(unit_geometries=126,verified_rows=total,negative_centers=negative,
                centers_above_degree=above,aliased_geometries=collided,negative_centers_with_nonzero_output=prezero_live)


def measure():
    controls,cases=removed_witnesses()
    report=dict(cases=cases,seed_count=5*len(COUNTS),distinct_seed_parameter_sets=len({seed(s,k) for s in range(5) for k in COUNTS}),
                deletion_witnesses=len(controls),geometric_controls=integer_padding())
    return report,controls

if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--record",action="store_true")
    args=p.parse_args()
    report,controls=measure()
    for name,obj in [("controls.json", report),("deleted-rows.json",controls)]:
        path=ROOT/"evidence"/name
        data=(json.dumps(obj,ensure_ascii=False,sort_keys=True,separators=(",",":"))+"\n").encode()
        if args.record:path.write_bytes(data)
        if path.read_bytes()!=data:raise ValueError("Evidence mismatch: "+name)
    print(json.dumps(report,sort_keys=True))
