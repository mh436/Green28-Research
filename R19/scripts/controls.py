"""Recompute the three independent handoff checks plus two exact boundary controls."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
import subprocess
import sys

from check import ROOT, require, save


def replay(filename):
    output = subprocess.check_output([sys.executable, "-I", "-S", "-B", str(ROOT/"review"/filename)])
    return json.loads(output)


def norm_boundary():
    # Coefficients in the basis 1,u with u^2=1-2u.
    h, k, z, r, s, m = 6, 2, 2, 7, 3, 3
    d, j = z+s+m, s-r+k*m
    constant, slope = h*d-j, d-j*(h-k)
    require((d,j,constant,slope)==(8,2,46,0), "Boundary mass")
    require(min(z,r,s,m)>=2 and h==2*(k+1), "Boundary multiplicities")
    return dict(h=h,K=k,counts=[z,r,s,m],J=j,product_at_one=[constant,slope],
                scope="relaxed multiplicities and total mass")


def two_site_control(balanced=False):
    # Golden u satisfies u^2=1-u. Every coefficient is an integer pair.
    t, left, top = 100, 200000, 500000
    units = [0,40,99,101,1000,10000] if balanced else [0,99,101,1000,10000,100000]
    zero, one, u, v, w = (0,0),(1,0),(0,1),(1,-1),(-1,2)
    a = {p:one for p in units}
    a[t] = u
    b = {0:one,top:one,left:w,left+1:w}
    def set_at(at,value):
        require(at not in b or b[at]==value, "Conflicting assignments")
        b[at] = value
    isolated=[x for x in units if abs(x-t)!=1]
    for p in isolated:
        for q in [q for q in isolated[:3] if q!=p][:2]:
            set_at(left+p-q,v)
            set_at(left+p-q+1,v)
    for origin,values in [(left+99,[v,u,u,v]),(left+99-1000,[v,zero,zero,v])]:
        for delta,value in enumerate(values):
            set_at(origin+delta,value)
    if balanced:
        first=units[1]
        reverse_t=units[-1]-t
        reverse_first=units[-1]-units[-2]
        for at,weight in [(t,v),(t+first,u),(top-reverse_t,v),(top-reverse_t-reverse_first,u)]:
            set_at(at,weight)
    f = defaultdict(lambda: [0,0])
    for p,(i,j) in a.items():
        for n,(k,l) in b.items():
            f[p+n][0] += i*k+j*l
            f[p+n][1] += i*l+j*k-j*l
    shadow=sorted({n+p for n,value in b.items() if value==w for p in a})
    require(len(shadow)==12 and all(tuple(f[n])==one for n in shadow), "Complete w rows")
    require(not set(units)&{x+1 for x in units}, "Unit shifts")
    record=dict(t=t,third_sites=[left,left+1],unit_sites=units,checked_full_product_rows=shadow,
                all_checked_rows=[1,0],scope="local rows only")
    if balanced:
        contacts=[t,t+first,top+units[-1]-reverse_t,top+units[-1]-reverse_t-reverse_first]
        require(all(tuple(f[n])==one for n in contacts),"Two endpoint contacts on either side")
        require(sum(x<t for x in units)==sum(x>t for x in units)==3,"Three units on each side")
        for center,step,entry in [(t,first,lambda n:b.get(n,zero)),
                                  (reverse_t,reverse_first,lambda n:b.get(top-n,zero))]:
            require(all(entry(n) in (zero,one) for n in range(center)),"Early binary band")
            require(entry(center+step)==u and all(entry(center+j)==(v if entry(j)==one else zero)
                    for j in range(step)),"Early lifts and first contact")
        require(tuple(f[t+2*first])==u,"Away from the third weight and contacts")
        record.update(endpoint_rows=contacts,unit_side_counts=[3,3],failed_degree=t+2*first,
                      failed_coefficient=f[t+2*first],early_bands=[t+first,reverse_t+reverse_first])
    else:
        require(tuple(f[t])==u,"Outside-row coefficient")
        record.update(failed_degree=t,failed_coefficient=f[t])
    return record


def measure():
    cases = replay("Green28-R19-five-units-check.py")
    sides = replay("Green28-R19-five-side-controls.py")
    algebra = replay("r19_structural_check.py")
    for result,name in [(cases,"five-units"),(sides,"five-side")]:
        recorded=json.loads((ROOT/"review"/("Green28-R19-"+name+"-evidence.json")).read_bytes())
        require(result==recorded, name+" handoff replay")
    require((cases["alphabets"],cases["total_deletions"])==(6,37),"Finite cases")
    a=algebra["arithmetic"]
    require((a["quadratic_roots"],a["weights"],a["three_rows_with_partner"],a["after_earliest_weight"])==
            (133,8246,25,24),"Bounded algebra control")
    return dict(five_units=cases,side_samples=sides,structural=algebra,
                norm_boundary=norm_boundary(),two_site_shadow=two_site_control(),
                balanced_shadow_with_contacts=two_site_control(balanced=True))

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--save",action="store_true")
    args=p.parse_args()
    result=measure()
    if args.save:
        save(ROOT/"evidence"/"controls.json",result)
    print(json.dumps(result,sort_keys=True,indent=2))
