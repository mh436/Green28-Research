"""Exact finite checks of the general signed factor lemma. No Lean dependency."""
from itertools import product
from itertools import zip_longest
from rows import require

def mul(x,y):
    z=[0]*(len(x)+len(y)-1)
    for i,t in enumerate(x):
        for j,u in enumerate(y):
            z[i+j]+=t*u
    return tuple(z)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def add(*xs):return tuple(map(sum,zip_longest(*xs,fillvalue=0)))
def rev(x,m):
    require(len(x)<=m+1,'width')
    return (0,)*(m+1-len(x))+x[::-1]
def check_patch(m,f,g,h,t):
    D,R,P,Q=mul(f,g),mul(h,t),mul(f,h),mul(g,t)
    z=add(mul(f,rev(h,m)),mul(t,rev(g,m)))
    pair=lambda x,y:mul(x,rev(y,2*m))
    # Complete polynomial identity, including trailing zero coefficients.
    require(add(pair(z,z),(0,)*(4*m+1))==
            add(pair(D,R),pair(R,D),pair(P,P),pair(Q,Q),(0,)*(4*m+1)),'cross products')
    require(sum(z)==sum(P)+sum(Q) and dot(z,z)==dot(P,P)+dot(Q,Q)+2*dot(D,R),'energy')
    require(dot(z,z)>=sum(z),'integer lower bound')
def family(n,alph):
    return [x+(1,) for k in range(n+1) for x in product(alph,repeat=k)]
def results():
    signed=list(product((-1,0,1),repeat=2))
    tested=0
    for f,g,h,t in product(signed,repeat=4):
        for m in (1,3):
            check_patch(m,f,g,h,t);tested+=1
    bits=family(6,[0,1])
    images={mul(p,q) for p in bits for q in bits}
    pool=family(5,[-1,0,1,2])
    matches=negative_entries=eq=zero_inner_signed=positive_inner_signed=0
    witness=None
    for x,y in product(pool,repeat=2):
        # D(1)R(1)=P(1)Q(1) is positive in this particular test set.
        if sum(x)*sum(y)<=0 or mul(x,y) not in images: continue
        matches+=1
        rows=mul(x,y[::-1])
        require(min(rows)>=0 and dot(x,y)>=0,'inner product or translated form')
        eq+=int(dot(x,y)==0)
        if min(x+y)<0:
            negative_entries+=1
            zero_inner_signed+=int(dot(x,y)==0)
            positive_inner_signed+=int(dot(x,y)>0)
            if dot(x,y)==0 and witness is None:witness=[list(x),list(y)]
    require(negative_entries and eq and witness,'missing signed boundary')
    bad=(1,-1,3,1),(1,3,0,1)
    nonbit=mul(*bad)
    require(min(nonbit)>=0 and max(nonbit)>1 and dot(*bad)==-1,'relaxed hypothesis')
    return dict(patch_identities=tested,binary_images=len(images),candidate_pairs=len(pool)**2,
                matching_pairs=matches,orthogonal_pairs=eq,signed_pairs=negative_entries,
                orthogonal_signed=zero_inner_signed,strict_signed=positive_inner_signed,
                equality_example=witness,relaxation=dict(factors=list(map(list,bad)),product=list(nonbit),dot=-1))
if __name__=='__main__':
    import json
    print(json.dumps(results(),indent=2))
