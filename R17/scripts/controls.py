"""Exact independent controls on the terminal tables, the singular matrix and the 17-term boundary."""
from collections import Counter
from fractions import Fraction
import gzip
import json
from pathlib import Path

from frontier import module
ROOT = Path(__file__).resolve().parents[1]
if not __debug__:
    raise SystemExit("Run the exact controls with Python assertions enabled.")


def rank(rows):
    basis = {}
    for row in rows:
        v = list(map(Fraction, row))
        for i in sorted(basis):
            c = v[i]
            if c:
                v = [x-c*y for x,y in zip(v,basis[i])]
        i = next((i for i,x in enumerate(v) if x),None)
        if i is not None:
            basis[i] = [x/v[i] for x in v]
    return len(basis)


def singular_control():
    # (a,b) encodes a+b*u for u^2=1-u. The ten-cycle is indexed modulo 10.
    def add(x,y): return x[0]+y[0], x[1]+y[1]
    def mul_u(x): return x[1], x[0]-x[1]
    def matrix(x): return [add(mul_u(c),add(x[i-1],x[(i+1)%10])) for i,c in enumerate(x)]
    one = (1,0)
    zero = (0,0)
    v = (1,-1)
    neg_u = (0,-1)
    null_vector = [zero,one,neg_u,neg_u,one,zero,(-1,0),(0,1),(0,1),(-1,0)]
    assert matrix(null_vector)==[zero]*10 and any(x!=zero for x in null_vector)
    assert matrix([v]*10)==[one]*10
    return {"matrix":"u I + adjacency(C10)", "relation":"u^2 + u - 1 = 0, 0 < u < 1",
            "equal_endpoint_weights":"1-u","nonzero_kernel_vector":null_vector}


def check():
    reference=module(ROOT/"baseline/R16/review/Green28-R16-support-check.py","review_frontier")
    structure=module(ROOT/"review/Green28-R17-structure-check.py","review_structure")
    expected=json.loads((ROOT/"review/Green28-R17-structure-evidence.json").read_bytes())
    assert json.loads(json.dumps(structure.main()))==expected
    summary=json.loads((ROOT/"evidence/frontier-summary.json").read_bytes())
    cert=json.loads(gzip.decompress((ROOT/"evidence/frontier17.json.gz").read_bytes()))
    realizations=[]
    for rows, proof in cert:
        if "gaps" in proof:
            gaps=proof["gaps"]
            reference.verify_gaps(16,rows,gaps)
            rk=rank([reference.eqrow(16,t) for t in rows])
            assert rk==15 and min(gaps)==1
            realizations.append({"equations":len(rows),"rank":rk,"variables":16,"primitive_gaps":gaps})
        else:
            reference.verify_dual(16,rows,proof["dual"])
    assert len(realizations)==2
    first,second=summary["tables"]
    for axis in ["X","Y"]:
        assert second[axis]==[first[axis][-1]-k for k in reversed(first[axis])]
    controls=[]
    for t,required in zip((first,second),[[(3,[(0,3),(3,0)]),(8,[(3,5),(5,3)])],
                                            [(17,[(2,15),(7,10)]),(14,[(2,12),(4,10)])]]):
        rows=[(n,[(x,y) for x in t["X"] for y in t["Y"] if x+y==n])
              for n in [t["sums"][rank_index] for rank_index in t["two_classes"]]]
        assert rows==required
        assert len(set(x+y for x in t["X"] for y in t["Y"]))==17
        controls.append({"X":t["X"],"Y":t["Y"],"complete_classes":rows})
    # Only a real realization with positive gaps, or a nonzero nonnegative row, is admissible.
    (eqs,w)=next((q,v) for q,v in cert if "dual" in v)
    try: reference.verify_dual(16,eqs,[])
    except ValueError: pass
    else: raise ValueError("Accepted empty infeasibility evidence")
    try: reference.verify_gaps(16,[],[0]*16)
    except ValueError: pass
    else: raise ValueError("Accepted zero gaps")
    positive=[]
    for scale,shift in [(2,0),(19,13),(1009,43)]:
        support={shift+i*scale for i in range(16)}|{shift+16*scale+1}
        assert len(support)==17
        positive.append({"scale":scale,"shift":shift,"card":len(support),"degree":max(support)})
    counts=Counter()
    for group in summary["sizes"]:counts.update(group["counts"])
    return {"handoff_replayed":True,"fold":expected["fold"]["counts"],"cyclic":expected["cyclic"],
            "diameter_sizes":{k:[v["r16_size_pairs"],v["with_fold_size_pairs"],v["admissible_diameter_orientations"]]
                              for k,v in expected["cap_sizes"].items()},
            "terminal_uses":sum(counts[k] for k in ["dual","realizable"]),"frontier_totals":dict(counts),
            "terminal_systems":len(cert),"primitive_shapes":realizations,"full_classes":controls,
            "negative_controls":["empty dual rejected","zero gaps rejected"],"seventeen_positive_examples":positive,
            "singular_matrix_example":singular_control(),"triangle_example_support_size":expected["weights"]["odd_cycle_support_size"]}


if __name__=="__main__": print(json.dumps(check(),indent=2))
