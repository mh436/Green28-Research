"""Enumerate both unique corners by allowed interior bits; no solver or exponent fitting."""
import argparse
from collections import Counter
import json


def boundary_cases():
    fixtures=[
        ("sharp", [0,2,5],[0,1,4],1,True,True),
        ("two_long_side_terms",[0,4],[0,1,3],0,True,True),
        ("short_corner_collision",[0,1,4],[0,1],0,True,False),
        ("critical_residues_extra_lifts",[0,1,5,9,12],[0,4,8],2,True,True),
    ]
    result={}
    for name,X,Y,surplus,long,short in fixtures:
        d,e=max(X),max(Y)
        reps=Counter(x+y for x in X for y in Y)
        sums=set(reps)
        observed=len(sums)-(len(X)+2*len(Y)-2)
        assert (observed,reps[d]==1,reps[e]==1)==(surplus,long,short)
        lower=sorted(z for z in sums if z+d in sums)
        if name=="critical_residues_extra_lifts":
            residues={z%d for z in sums}
            assert len(residues)==len(X)-1+len(Y)-1 and set(lower)>set(Y)
        result[name]=dict(X=X,Y=Y,s=len(sums),surplus=surplus,long_unique=long,short_unique=short,lower_lifts=lower)
    return result


def enumerate_diameters(start=3,stop=15):
    rows=[]
    cases=Counter()
    witnesses={}
    for D in range(start,stop+1):
        row=Counter()
        for E in range(1,D):
            for interior in range(1<<(E-1)):
                Y=(1<<E)|(interior<<1)|1
                c=Y.bit_count()
                allowed=[x for x in range(1,D) if not ((Y>>(D-x))&1)
                         and not (x<=E and ((Y>>(E-x))&1))]
                def visit(i,chosen,new):
                    for j in range(i,len(allowed)):
                        x=allowed[j]
                        Q=new|(Y<<x)
                        pts=chosen+[x]
                        r=2+len(pts)
                        surplus=Q.bit_count()-(r+2*c-2)
                        if surplus<1:raise ValueError((D,E,pts,Y,surplus))
                        mode="trimming" if pts[-1]>E or D-pts[0]>E else "middle"
                        row["cases"]+=1
                        row[mode]+=1
                        row["sharp"]+=int(surplus==1)
                        if surplus==1:
                            key=("at_least_three" if c>=3 else "two_columns")+"_"+mode
                            if key not in witnesses:witnesses[key]=dict(X=[0,*pts,D],Y=[j for j in range(E+1) if Y>>j&1],s=Q.bit_count(),surplus=surplus)
                        visit(j+1,pts,Q)
                visit(0,[],Y|(Y<<D))
        cases.update(row)
        rows.append(dict(D=D,**row))
    return dict(range_inclusive=[start,stop],min_long=3,min_short=2,counts=dict(cases),
                by_diameter=rows,sharp_examples=witnesses,boundaries=boundary_cases())


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--start",type=int,default=3)
    p.add_argument("--stop",type=int,default=15)
    p.add_argument("--record",action="store_true")
    a=p.parse_args()
    data=enumerate_diameters(a.start,a.stop)
    if a.record:
        from check import ROOT,save
        save(ROOT/"logs/strict-controls.json",data)
    print(json.dumps(data,indent=2))
