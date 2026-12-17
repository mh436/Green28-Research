"""Independent integer reconstruction of the axis and of all off-grid steps."""
from itertools import product
from pathlib import Path
import json
from check import ROOT,digest,require,save

BIT=(0,1)
def dot(cs,els):
    return sum(c*v for c,v in zip(cs,els))

def next_coords(k,m,cs,past,d):
    # Entries are (w,q,r), most recent first. The proposed discrepancy
    # affects q immediately and the quadratic coordinate one step later.
    dcol=[w-m*r for w,q,r in past]
    tcol=[q+k*r for w,q,r in past]
    r=dot(cs,tcol)
    q=d+dot(cs,dcol)
    return q,r,d+dot(cs,[q+k*r]+tcol)

def gap(k,m,cs):
    histories=[[]]
    for _ in cs:
        extended=[]
        for h in histories:
            q,r,look=next_coords(k,m,cs,h,0)
            if r not in BIT:continue
            options={(0,0):[0,1],(1,0):[1],(-1,0):[0],(1,1):[1],(0,1):[0]}
            require((q,r) in options,"uncovered earlier label")
            for w in options[(q,r)]:extended.append([(w,q,r)]+h)
        histories=extended
    tested=0
    for h in histories:
        for d in range(-sum(cs),2):
            q,r,future=next_coords(k,m,cs,h,d)
            tested+=1
            require(r not in BIT or future not in BIT or not d,"off-grid failure")
    return dict(k=k,m=m,cs=cs,histories=len(histories),trials=tested)

def axes():
    rows=[]
    for x,y,r,f in product(BIT,repeat=4):
        k=r-1-2*x
        m=2*y+1+x+k*r+x*(1+x+k)-f
        if m<0 or k+m<1:continue
        p=[(1,1,0),(1,0,0)]
        q2,r2,r3=next_coords(k,m,[1],p,x)
        p.insert(0,(1,q2,r2))
        q3,r3b,r4=next_coords(k,m,[1,x],p,y)
        require(r3==r3b==r and r4==f and x==0 and q2==r2==1,"axis mismatch")
        if r==1 and q3==0:
            reason="three coordinates imply linear bits"
        elif r==1:
            require((k,m,y,q3)==(0,3,1,-1),"unexpected third quadratic")
            for w3,d in product([-1,0],[-1,0,1]):
                q4,r4b,_=next_coords(k,m,[1,0,1],[(w3,q3,r)]+p,d)
                require(r4b==r4==0 and q4<0,"fourth value")
            reason="four distinct strict values"
        else:
            require((k,y)==(-1,1) and m in (2,3) and q3==2-m,"unexpected affine case")
            p.insert(0,(0,q3,r))
            options=[]
            for d in (-1,0,1):
                q4,r4b,r5=next_coords(k,m,[1,0,1],p,d)
                require(r4b==r4,"inconsistent pre-read")
                if r5 in BIT:options.append((d,q4,r4,r5))
            require(options==[(0,1,3-m,m-2)],"fourth axis")
            p.insert(0,(1,1,r4))
            for v5 in BIT:
                q5,r5,r6=next_coords(k,m,[1,0,1,0],p,v5)
                require(r5==m-2,"fifth pre-read")
                require(r6 not in BIT or (m,v5,q5,r5)==(2,1,-1,0),"fifth axis survives")
            reason="sixth pre-read or incompatible A5 and B5" if m==2 else "sixth pre-read"
        rows.append(dict(k=k,m=m,x=x,y=y,q3=q3,r3=r,r4=f,result=reason))
    return rows

def measure():
    gaps=[gap(0,0,[1])]
    for x,e in product(BIT,repeat=2):
        gaps.append(gap(e-1-2*x,0,[1,x]))
    for k,m in product((-1,0),(2,3)):
        gaps.append(gap(k,m,[1,0,1]))
    for m in (2,3):
        gaps.append(gap(-1,m,[1,0,1,0]))
    # Abstract signed inputs test both coordinate projections exactly.
    tests=0
    for k,m,l,w,q,r in product(range(-2,3),repeat=6):
        # a*(w-a*q+a²*r) reduced modulo the monic cubic
        out=(-l*r,m*r-w,-q-k*r)
        before=[0,w,-q,r]
        after=[out[0],-out[1],out[2],0]
        require([x-y for x,y in zip(before,after)]==[r*x for x in (l,m,k,1)],"division")
        tests+=1
    require(next_coords(0,0,[1],[(0,0,0)],1)==(1,0,2),"gap boundary")
    return dict(gaps=gaps,axis=axes(),projected=tests,nonbinary_r=[1,0,2],
                script_sha256={"controls.py":digest(Path(__file__).read_bytes())})

if __name__=="__main__":
    out=measure()
    p=ROOT/"evidence/controls.json"
    if p.is_file():require(json.loads(p.read_bytes())==out,"record differs")
    else:save(p,out)
    print(len(out["axis"]),"axes,",sum(g["trials"] for g in out["gaps"]),"gap tests,",out["projected"],"coordinate tests.")
