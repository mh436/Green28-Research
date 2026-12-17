"""Independent exact arithmetic and finite local controls for R41."""
from itertools import product
from check import ROOT, digest, save, require
from exact import test_four, test_survivors, test_prefix, test_late, gram

def gaps():
    cases = []
    for stage in (1, 2):
        for ux, wx, uy, wy, vz, eps in product(range(2), repeat=6):
            if ux*wx or (stage==1 and (uy or wy or eps)):
                continue
            if stage==1:
                d = vz-ux
                q,r,next_r = d+wx,0,2*d+wx
            else:
                if wx and not wy:
                    continue
                if not wx and wy and (uy or ux):
                    continue
                d = vz-uy-eps*ux
                q,r = d+wy+eps*wx,wx
                if r and q!=1+eps:
                    continue
                next_r = 2*d+wy if not wx else None
            if not r and q not in (0,1):
                continue
            if d:
                require((d,vz,q,r,next_r)==(1,1,1,0,2),"jump misclassified")
            cases.append((stage,d))
    return len(cases),sum(d for _,d in cases)

def late():
    count=0
    # Upper envelope for a positive z with 1/2 < a < 3/5.
    # a(1-a) is in (6/25,1/4] so each summand is bounded separately.
    for y,h,d,r in product(range(7),range(7),range(7),range(-6,8)):
        if r in (0,1) or y+r<0:
            continue
        for e in range(-9,2-y-h):
            q=r+d-h
            if 100*(e+h)-40*h-50*d-(24*r if r>0 else 25*r)<=0:
                continue
            require(gram((e,-q,r),1,-1,2)[2]<=0,"late loss")
            count+=1
    return count

def measure():
    require(__debug__,"Enable assertions")
    n,j=gaps()
    test_late()
    return dict(gaps=n,local_jumps=j,late_envelope=late(),prefixes=test_prefix(),
                interpolation=test_four(),survivors=list(map(list,test_survivors())),
                rejected_threshold_example=dict(p=2,j=3),
                script_sha256={k:digest((ROOT/"scripts"/k).read_bytes())
                               for k in ("exact.py","controls.py")})

if __name__=="__main__":
    data=measure()
    save(ROOT/"evidence/controls.json",data)
    print(data)
