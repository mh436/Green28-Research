"""R38 exact controls, not imported by Lean. Python standard library only."""
import json
from collections import Counter
from itertools import combinations_with_replacement, permutations
from pathlib import Path
from rows import compute,require,ROOT
from hashlib import sha256
zero=(0,0,0)
unit=(1,0,0)
a=(0,1,0)
H=(1,-1,0)
J=(-1,0,2)
K=(0,0,1)
def add(w,t): return (w[0]+t[0],w[1]+t[1],w[2]+t[2])
def mul(w,t):
    # schoolbook, reduce high degrees by X^3=1-X^2
    s=[0]*5
    for i,x in enumerate(w):
        for j,y in enumerate(t): s[i+j]+=x*y
    for i in (4,3):
        s[i-3]+=s[i];s[i-1]-=s[i]
    return tuple(s[:3])

def other_rows(i,doc):
    cells=[mul(x,y) for x in (unit,a) for y in (unit,H,J,K if i==4 else add(K,H))]
    # second strictly positive functional, prove an independent finite length
    d=[50*x+38*y+29*z for x,y,z in cells]
    require(min(d)>0,'nonpositive score')
    bound=50//min(d)
    result=[]
    for size in range(1,bound+1):
        for word in combinations_with_replacement(range(8),size):
            if sum(d[j] for j in word)!=50: continue
            v=zero
            for j in word:v=add(v,cells[j])
            if v==unit:result.append([word.count(j) for j in range(8)])
    require(sorted(result)==sorted(doc['rows']),'row list differs')
    for x,b,c,t,y,f,g,h in result:
        S=2*(b+f)+c+g
        if i==5:require(x+y+t+h<=1 and S>=2*y+3*h,'fifth inequality')
        else:require(x+y<=1 and S>=2*y and 2*x+2*y+t+h+f==2,'fourth inequality')
    return dict(count=len(result),cost=d,proved_limit=bound,lengths=dict(sorted(Counter(str(sum(r)) for r in result).items())))

def frontier(p,shift=True):
    # Use no row catalogue. Compute products of actual triples at each
    # coefficient. Branch on both new letters, adding the interior terms first.
    A=(zero,unit,a);B=(zero,unit,H,J,K)
    mult={(x,y):mul(x,y) for x in A for y in B}
    nextPair={}
    for i,x in enumerate(A):
        for j,y in enumerate(B):
            for target in (unit,zero):
                rem=tuple(t-m-n for t,m,n in zip(target,x,y))
                nextPair.setdefault(rem,[]).append((i,j))
    limit=4*p+1
    count=[0]*(limit+1)
    visits=[0]*(limit+1)
    left=[unit];right=[unit];best=[]
    def check():
        n=len(left)
        visits[n]+=1
        # forced04 is necessary. Retain any witness of the short gap.
        if n==p and (left.count(unit)<3 or right.count(unit)<2):return
        if n==2*p-1:
            # Missing i implies i>m-p and d=m+p-i<2p; the d=2p-1
            # coefficient may still be undecided so we test this one step later.
            if not any(left[m]==a and right[m]==H and unit in right[1:2*p-m]
                       for m in range(p+1,2*p-1)):return
        if n==2*p and shift:
            if not any(left[m]==a and right[m]==H and left[i]==unit and left[p+i]!=a
                       and right[m+p-i]==H and right[y]==unit and left[i+p-y]==a
                       for m in range(p+1,2*p-1) for i in range(m-p+1,p) for y in range(1,i+p-m+1)):return
        count[n]+=1
        if n>len(best):best[:]=[[A.index(x),B.index(y)] for x,y in zip(left,right)]
        if n==limit:return
        z=zero
        for k in range(1,n):
            z=add(z,mult[left[k],right[n-k]])
        for i,j in nextPair.get(z,()):
            if (n<p and i==2) or (n==p and i!=2):continue
            left.append(A[i]);right.append(B[j])
            check()
            left.pop();right.pop()
    check()
    require(not count[-1],'not exhausted at the proposed stopping length')
    return dict(p=p,postfilter=count,prefilter=visits,longest=len(best),example=best)

def measure():
    raw=compute()
    init=json.loads((ROOT/'evidence/first-read.json').read_bytes())
    require(init['rows']==raw,'first read')
    src=json.loads((ROOT/'evidence/source.json').read_bytes())
    require(src['row04']==[-1,0,1,-1,0,2,0,0,1] and src['row05']==[-1,0,1,-1,0,2,1,-1,1]
            and src['matched']==36 and src['source_R34']==init['history']['evidence/remaining36.json'],'catalogue rows')
    other={str(i):other_rows(i,raw[str(i)]) for i in (4,5)}
    counter=[0,0,0,1,0,0,0,1]
    require(counter in raw['4']['rows'] and counter not in raw['5']['rows'],'invalid counter-row')
    w=raw['4']['word']
    pairs=lambda a,b,t:[[i,j] for i,x in enumerate(w) for j,y in enumerate(w) if x in a and y in b and i+j==t]
    p=w.index('*');n=w.index('*',p+1)
    uh=pairs('0u','h*',n+p);vh=pairs('a*','h*',n+2*p);vk=pairs('a*','x',n+2*p)
    require(len(uh)==len(vh)==2 and len(vk)==1,'shift witness')
    feasible={}
    for r in range(4,7):
        # e=n-p. These are just the small inequalities used by spacing.
        feasible[str(r)]=[[u,v,y,e] for u,v,y,e in permutations(range(1,r),4)
            if u<v and y+e<r and u+y not in (v,r,r+e) and v+y not in (r,r+e)]
    require(not feasible['4'] and not feasible['5'] and len(feasible['6'])==2,'spacing')
    scripts={n:sha256((ROOT/'scripts'/n).read_bytes()).hexdigest() for n in ('rows.py','controls.py','cover.py')}
    return dict(script_sha256=scripts,rows=other,capacity_counter=counter,
                shift=dict(p=p,n=n,UH=uh,VH=vh,VK=vk),spacing=feasible,
                prefixes=[frontier(r) for r in range(6,13)])
if __name__=='__main__':print(json.dumps(measure(),sort_keys=True,indent=2))
