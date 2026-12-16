"""R37. Bind both traversals to the same complete rows. No compiler or external solver."""
from collections import Counter
from itertools import product
from math import gcd
import json
from check import ROOT,digest,require,save

D=ROOT/"external"
E=ROOT/"evidence"

def read(path):
    return json.loads(path.read_bytes())

def bounds(s):
    return [(r,c) for r in range(4,10) for c in range(r,20) if r+c>=12 and 2*r+c<=s+2]

def profiles(k):
    # A bit denotes a unit. f,l are the numbers of initial and terminal units.
    for z in range(1,1<<(k-1),2):
        a=z|(1<<(k-1))
        if a.bit_count()>k-2:continue
        gaps=(1<<k)-1-a
        yield a,a.bit_count(),(gaps&-gaps).bit_length()-1,k-gaps.bit_length()

def masks(r,c):
    # Closed form for maximum number of non-units along an increasing path.
    left=tuple(profiles(r))
    result=[[] for _ in left]
    for b,n,g,t in profiles(c):
        for i,(a,m,f,l) in enumerate(left):
            singles=m*n
            chain=r+c-1-min(f,g)-min(l,t)
            if singles+r*c>=48 and singles+chain<=25:
                result[i].append((a,b))
    return [q for batch in result for q in batch]

def request(r,c,flags):
    return (f"{r} {c} {len(flags)}\n"+"".join(f"{a} {b}\n" for a,b in flags)).encode()

def independent_rank(x,y,levels):
    # Linear equalities in all the nonzero original coordinates. Reduction
    # modulo a prime gives a lower bound on the rank over Q.
    n=len(x)+len(y)-2
    ref={}
    basis={}
    for k,h in enumerate(levels):
        i,j=divmod(k,len(y))
        v=[0]*n
        if i:v[i-1]=1
        if j:v[len(x)+j-2]=1
        if h not in ref:
            ref[h]=v
            continue
        row=[(a-b)%1009 for a,b in zip(v,ref[h])]
        while any(row):
            a=next(j for j,w in enumerate(row) if w)
            if a not in basis:
                inv=pow(row[a],-1,1009)
                basis[a]=[(inv*u)%1009 for u in row]
                break
            row=[(b-row[a]*c)%1009 for b,c in zip(row,basis[a])]
    return len(basis)

def toint(v):
    return sum(x<<k for k,x in enumerate(v))

def signature(t,rank_check=True):
    x,y,a,b,z=[t[k] for k in ("X","Y","unitsX","unitsY","sums")]
    r,c=len(x),len(y)
    require(len(a)==r and len(b)==c and set(a)==set(b)=={0,1},"mask length")
    require(x==sorted(set(x)) and y==sorted(set(y)) and x[0]==y[0]==0,"axis order")
    require(a[0]==b[0]==a[-1]==b[-1]==1,"unit ends")
    occ=[i+j for i in x for j in y]
    require(z==sorted(set(occ)),"sumset")
    order={v:i for i,v in enumerate(z)}
    lv=tuple(order[q] for q in occ)
    cnt=Counter(lv)
    require(all((cnt[k]==1)==bool(u*v) for (u,v),k in zip(product(a,b),lv)),"singleton")
    i,j=a.index(0),b.index(0)
    require(x[i]==y[j] and cnt[order[x[i]]]==2,"first contact")
    i=r-1-a[::-1].index(0)
    j=c-1-b[::-1].index(0)
    require(x[i]+y[-1]==x[-1]+y[j] and cnt[order[x[i]+y[-1]]]==2,"last contact")
    if rank_check:require(independent_rank(x,y,lv)==r+c-3,"rank not certified")
    return (len(z),toint(a),toint(b),*lv)

def lines(path):
    v=path.read_bytes().decode("ascii").splitlines()
    require(v[-1].startswith("S ") and all(q.startswith("T ") for q in v[:-1]),"missing footer")
    return [list(map(int,q.split()[1:])) for q in v]

def parsed(r,c,q,pivot):
    s,n,a,b,*v=q
    require(s in (24,25) and n>=1 and a<2**r and b<2**c,"raw flags")
    if pivot:
        require(len(v)==r*c+s,"raw rank length")
        grid,z=v[:r*c],v[r*c:]
        require(set(grid)==set(range(s)),"ranks")
        x=[z[grid[i*c]] for i in range(r)]
        y=[z[k] for k in grid[:c]]
    else:
        require(len(v)==r+c,"raw rays")
        x,y=v[:r],v[r:]
        z=sorted({i+j for i in x for j in y})
        require(len(z)==s,"ray levels")
    t=dict(X=x,Y=y,unitsX=[(a>>i)&1 for i in range(r)],unitsY=[(b>>j)&1 for j in range(c)],
           sums=z,dimension=n)
    key=signature(t,pivot)
    if pivot:require(list(key[3:])==grid,"grid does not realize the asserted equalities")
    return t,key

def old():
    doc=read(E/"R31-scan.json")
    require(digest((D/"ranks31.c").read_bytes())==doc["source_sha256"],"old traversal")
    groups={(v["r"],v["c"]):v for v in doc["cases"]}
    require(len(groups)==len(doc["cases"])==81,"old records")
    output=[]
    for s in range(20,24):
        records=read(E/f"prior{s}.json")
        require([(r,c)for r,c,_ in records]==[(r,c)for r,c in sorted(groups) if r+c<s],"legacy range")
        total=0
        for r,c,ts in records:
            z=groups[r,c]
            require(z["visits"]==1+z["tests"]-z["equality_or_gap_cuts"] and z["leaves"]==len(z["tables"]),"legacy count")
            have=sorted((a,u,v,*l)for a,dim,u,v,*l in z["tables"]if a==s)
            require(have==sorted(signature(t) for t in ts),"old ranks")
            total+=len(ts)
        output.append([s,len(records),total])
    return output

def check():
    doc=read(D/"small25.json")
    records=doc["cases"]
    require([(v["r"],v["c"])for v in records]==bounds(25),"group list")
    expected={}
    certificates={}
    for s in (24,25):
        whole=read(D/f"full{s}.json")
        require(whole["s"]==s and [(q["r"],q["c"]) for q in whole["coverage"]]==bounds(s),"exact size groups")
        for q in whole["coverage"]:
            expected[s,q["r"],q["c"]]=q["tables"]
        certificates[s]=read(D/f"proof{s}.json")
    stream={24:[],25:[]}
    stats={24:Counter(),25:Counter()}
    checks=Counter()
    sizes=[]
    for v in records:
        r,c=v["r"],v["c"]
        name=f"case{r:02}-{c:02}"
        for folder,arm,f in [("rank25","a","ranks25.c"),("rays25","b","rays25.c")]:
            path=D/folder/(name+".txt")
            require(v[arm]==read(path.with_suffix(".json")) and digest(path.read_bytes())==v[arm]["raw"] and
                    digest((D/f).read_bytes())==v[arm]["c"],"unbound output")
        *A,f=lines(D/"rank25"/(name+".txt"))
        *B,g=lines(D/"rays25"/(name+".txt"))
        require(f==v["pivots"] and len(f)==12 and f[:3]==[r,c,25] and len(A)==f[10] and
                f[3]==1+f[4]-f[7] and 0<f[11]<2**23,"first footer")
        flags=masks(r,c)
        require(digest(request(r,c,flags))==v["b"]["flags"],"flag generation")
        require(g==v["rays"] and len(g)==11 and g[:3]==[r,c,len(flags)] and len(B)==g[7] and
                len(g)==11 and 0<=g[9]<2**24 and 0<=g[10]<=384 and len(flags)<=448,"second footer")
        require(g[3]-(g[4]-g[5]) in (0,1,2),"invalid root count")
        left=set()
        right=[]
        retained=[]
        for q in A:
            t,k=parsed(r,c,q,True)
            s=k[0]
            if (r,c) not in bounds(s):continue
            require(k not in left,"duplicate in dictionary")
            left.add(k)
            retained.append(t)
            d=gcd(*t["X"],*t["Y"])
            deg=t["sums"][-1]//d
            count=stats[s]
            count["retained"]+=1
            count["rank_one_dimension"]+=1
            count["primitive_max"]=max(count["primitive_max"],deg)
            count["primitive_gt45"]+=int(deg>45)
            count["max_fiber"]=max(count["max_fiber"],max(Counter(k[3:]).values()))
            if k[1].bit_count()<=r-2 and k[2].bit_count()<=c-2:
                count["both"]+=1
                require((k[1],k[2]) in flags,"mask filter loses table")
        for q in B:
            t,k=parsed(r,c,q,False)
            require(k[0] in (24,25) and (r,c) in bounds(k[0]) and (k[1],k[2]) in flags,"ray mask")
            right.append(k)
        require(sorted(right)==sorted(k for k in left if k[1].bit_count()<=r-2 and k[2].bit_count()<=c-2),"two traversals")
        forms=read(D/"short25"/(name+".json")) if retained else []
        require(len(forms)==len(retained),"certificate length")
        for i,(t,w) in enumerate(zip(retained,forms)):
            stream[len(t["sums"])].append(([r,c,i],t,w))
        for s in (24,25):
            require([t for t in retained if len(t["sums"])==s]==expected.get((s,r,c),[]),"explicit coverage")
        sizes.append([r,c,len(flags),len(A),len(B)])
        checks["visits_A"]+=f[3]
        checks["visits_B"]+=g[3]
        checks["masks"]+=len(flags)
    for s in (24,25):
        require(stream[s]==[(z["case"],z["table"],z["formula"]) for z in certificates[s]],"joint index")
        require(stats[s]["both"]==doc["totals"][str(s)]["matched"],"agreed count")
    require(checks["visits_A"]==doc["pivots"] and checks["visits_B"]==doc["rays"],"visit totals")
    return dict(legacy=old(),arm_counts=sizes,checks=dict(checks),
                results={str(s):dict(stats[s]) for s in stats})

if __name__=="__main__":
    z=check()
    save(E/"geometry.json",z)
    print(z["results"],z["checks"])
