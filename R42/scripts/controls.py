"""Exact arithmetic controls. None of these finite examples are proof inputs."""
from itertools import product
from check import ROOT, digest, save, require
from check_norm import test, norm

def local_rows():
    count=0
    for k,m,L in product(range(-3,4),range(5),range(1,4)):
        N=1+k+m-L
        for h,v,b,c in product(range(4),repeat=4):
            for U,V in ((0,0),(1,0),(0,1)):
                for W,Q,R in ((0,0,0),(1,0,0),(1,1,0),(1-h,1-h+v,1),(1-b,2-b+c,2)):
                    const=U*W+L*V*R
                    linear=V*(W-m*R)-U*Q
                    quadratic=U*R-V*(Q+k*R)
                    P=W-Q+R
                    x,y=U*(R==1),U*(R==2)
                    charge=(U+V)*P
                    require(charge==const+linear+quadratic+N*V*R,"evaluation at one")
                    require(L*V*R<=const+(h-1)*x+(b-1)*y,"constant coefficient")
                    if v<=1 and c==0:
                        require(P in (0,1),"projected bit")
                        require(charge>=(1-v)*x+y+V*(R==2),"projected coefficient")
                    count+=1
    return count

def labels():
    count=0
    for r,h,v in product((1,2),range(20),range(20)):
        w=1-h
        q=r-h+v
        # Direct expansion of the real row in the basis (1,a,a²).
        require((w+h,-q-h+v+r,r-r)==(1,0,0),"saturated coordinate recovery")
        require(w-q+r==1-v,"first two projections")
        count+=1
    return count

def measure():
    require(__debug__,"Enable assertions")
    signed,masks=test()
    require(norm(-2,1,1,1)==0,"discriminant equality")
    return dict(signed=signed,masks=masks,row_checks=local_rows(),label_checks=labels(),
                equality_projection=[1,0,1,0,0,0,1,0,1],missing_endpoint_projection=[1,0,1],
                rejected_norm=dict(T=-2,b=1,x=1,y=1,value=0),
                script_sha256={k:digest((ROOT/"scripts"/k).read_bytes()) for k in
                               ("check_norm.py","controls.py")})

if __name__=="__main__":
    data=measure()
    save(ROOT/"evidence/controls.json",data)
    print(data)
