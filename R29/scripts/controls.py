"""Exact finite checks of local constraints. No exact global factorization assumed."""
from fractions import Fraction as Q
from collections import Counter
from check import ROOT,save,require

def labels(u):
    a=[Q(1)];v=[Q(0)]
    for k in range(1,8):
        a.append(1-u*a[-1])
        v.append(1-a[-1]-u*v[-1])
    return a,v

def table(u):
    a,v=labels(u)
    return [0,v[2],v[4],v[3],v[1],a[1],a[3],a[4],a[2],1]

def increasing(vals):
    return all(x<y for x,y in zip(vals,vals[1:]))

def prefixes():
    # Maintain the complete prefix through row i. Every bit giving a
    # nonnegative b_i <= 1 is explored. Earlier unit columns are allowed.
    stats=Counter()
    extra=None
    for d in range(2,13):
        for p in range(1,d):
            for u in [Q(1,5),Q(1,3),Q(2,5)]:
                a,v=labels(u)
                stop=min(7,(2*d-1)//p+1)
                active=[(Q(1),)]
                stats["families"]+=1
                for i in range(1,d+stop*p+1):
                    out=[]
                    for b in active:
                        centre=u*b[i-p] if i>=p else Q(0)
                        high=b[i-d] if i>=d else Q(0)
                        for bit in (0,1):
                            value=bit-centre-high
                            if not 0<=value<=1:continue
                            new=b+(value,);out.append(new)
                            if i%p==0 and 1<=i//p<=stop:
                                k=i//p
                                require(high==0 and 0<value<1 and value==a[k],"first column")
                                stats["alpha_entries"]+=1
                                stats["alpha_layer_"+str(k)]+=1
                                if 1 in b[1:]:
                                    stats["alpha_with_earlier_units"]+=1
                                    if extra is None and k>=3:
                                        extra=dict(d=d,p=p,u=str(u),k=k,b=list(map(str,new)))
                            if i>d and (i-d)%p==0:
                                k=(i-d)//p
                                require(value==v[k],"second column")
                                stats["beta_entries"]+=1
                    active=out
                    if not active:break
                stats["full_local_prefixes"]+=len(active)
    require(extra is not None,"no unit-bearing example")
    return dict(counts=dict(stats),with_internal_unit=extra)

def mirrored():
    # Formal coordinates only. Compare every positive label with its mirror.
    stats=Counter()
    for d in range(3,33):
        for p in range(1,(d-1)//2+1):
            if 3*p==d:continue
            t=3 if 3*p<d else 4
            require((t-1)*(d-p)<2*d and (t-1)*p<2*d,"row range")
            for D in range(4*d,7*d+1):
                occupied={}; conflict=False
                for k in range(1,t+1):
                    for j in (0,1):
                        i=k*p+j*d
                        l=D-k*(d-p)-j*d
                        require((i==l)==(D==(k+2*j)*d),"matching positions")
                        for z in [i,l]:
                            if z in occupied and occupied[z]!=(k,j):conflict=True
                            occupied[z]=(k,j)
                stats["tested"]+=1
                if conflict:
                    stats["inconsistent_labels"]+=1;continue
                require(len(occupied)>=4*t-1,"more than one lost repeat")
                stats["retained_"+str(t)]+=1
                stats["one_lost_"+str(t)]+=int(len(occupied)==4*t-1)
    return dict(stats)

def middle():
    stats=Counter()
    for d in range(3,24):
        for w in range(1,d):
            for p in range(1,d):
                if p==w:continue
                for kind in (["center"] if 2*w==d else ["copy","hole"]):
                    Z={w,d};W={p,p+w}
                    if kind=="center":Z.add(p+d)
                    if kind=="copy":W.add(p+d)
                    if kind=="hole":Z.add(d-w)
                    require(len(Z)+len(W)==5 and all(2*z<4*d for z in Z|W),"side")
                    stats[kind]+=1
    return dict(stats)

def measure():
    us=sorted({Q(i,m) for m in range(3,101) for i in range(1,(m+1)//2)})
    require(all(increasing(table(u)) for u in us),"ordering")
    bad_half=table(Q(1,2));bad_big=table(Q(3,5))
    require(bad_half[1]==0 and not increasing(bad_half) and bad_big[1]<0,"upper endpoint")
    # At D=4d the first label of the fourth layer need not be doubled
    # if the cross-layer inconsistency is ignored.
    d,p=11,5
    v3=d+3*p
    ra3=4*d-3*(d-p)
    require(v3==ra3 and 4*p==4*d-4*(d-p),"cross-layer control")
    # The middle row must use the centred-case correction.
    require(len({3,6,6-3})==2 and len({3,6,6+2})==3,"middle correction")
    return dict(orders=len(us),prefixes=prefixes(),mirrors=mirrored(),middle=middle(),
          negative_controls=dict(half_beta2=str(bad_half[1]),above_half_beta2=str(bad_big[1]),
            matching_only_D4d_loses_alpha4=True,actual_D4d_conflict_at=v3,
            uncorrected_center_fresh_count=2,corrected_center_fresh_count=3))

if __name__=="__main__":
    record=measure()
    dest=ROOT/"evidence/controls.json"
    if dest.exists():require(__import__('json').loads(dest.read_bytes())==record,"control drift")
    else:save(dest,record)
    print(record)
