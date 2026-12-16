"""R31. Direct row polynomials and translations into reusable obstruction patterns."""
import json, math
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import permutations
from pathlib import Path
from coverage import E, ROOT, require, check as coverage_check

def read(s):
    return json.loads((E/"reviewer"/s).read_bytes())
def times(x,y):
    return tuple(sorted(x+y))
def real_rows(t):
    x,y=t['X'],t['Y']
    u,v=t['unitsX'],t['unitsY']
    require(x==sorted(set(x)) and y==sorted(set(y)) and min(x)==min(y)==0,"axes")
    require(len(u)==len(x) and len(v)==len(y) and set(u)==set(v)=={0,1},"masks")
    require(u[0]==u[-1]==v[0]==v[-1]==1,"endpoints")
    r=len(x)
    grid=defaultdict(list)
    for i,a in enumerate(x):
        for j,b in enumerate(y):
            grid[a+b].append((i,j))
    require(sorted(grid)==t["sums"],"support")
    result=[]
    for z in sorted(grid):
        row=[]
        for i,j in grid[z]:
            require((len(grid[z])==1)==bool(u[i] and v[j]),"unit test")
            row.append((() if u[i] else (i,))+(() if v[j] else (r+j,)))
        result.append(tuple(sorted(row)))
    require(all(u[i]==1 or (i,) in result[t['sums'].index(a)] for i,a in enumerate(x)),"left labels")
    return result

def put(d,k,v):
    d[k]=d.get(k,0)+v
    if not d[k]:del d[k]

def expand(rows,cert):
    # Expand against the original cells, never replacing a right unknown by a polynomial.
    poly={}
    for (k,m),a in cert.items():
        put(poly,m,-a)
        for term in rows[k]:put(poly,times(m,term),a)
    return poly

def matching(poly):
    plus=[];minus=[]
    for k,m in poly.items():(plus if m>0 else minus).extend([k]*abs(m))
    # A matching built afresh. Neither supplied matching indices nor input term order are used.
    mate={}
    def augment(i,seen):
        for j,b in enumerate(plus):
            if j not in seen and not (Counter(b)-Counter(minus[i])):
                seen.add(j)
                if j not in mate or augment(mate[j],seen):
                    mate[j]=i
                    return True
        return False
    require(plus and all(augment(i,set()) for i in range(len(minus))),"strict divisibility")
    pieces=[]
    for j,b in enumerate(plus):
        other=None
        if j in mate:
            other=tuple(sorted((Counter(minus[mate[j]])-Counter(b)).elements()))
            require(other,"cancelled equal terms")
        pieces.append((b,other))
    return pieces

def combination(t,w):
    result={}
    for mon,i,j in w["rows"]:
        require(i!=j and 0<=i<len(t['sums']) and 0<=j<len(t['sums']),"rank labels")
        put(result,(i,tuple(sorted(mon))),1)
        put(result,(j,tuple(sorted(mon))),-1)
    return result

def lift(t,w):
    # Push the residual multipliers down the triangular dependency graph.
    # A pole at y is the coefficient read at (0,y), and its true discrepancy
    # is subtracted with the negative of each earlier left multiplier.
    mirror=w["mirror"]
    def coords(k):return list(reversed(t[k])) if mirror else t[k]
    def exps(k):
        u=coords(k)
        return [u[0]-z for z in u] if mirror else u
    x,y,z=map(exps,("X","Y","sums"))
    a,b=coords("unitsX"),coords("unitsY")
    def var(i):return (len(x)-1-i if mirror else i,)
    def rank(i):return len(z)-1-i if mirror else i
    den=math.lcm(*(j for _,_,_,j in w['rows']))
    multipliers=defaultdict(dict)
    for exp,letter,h,j in w['rows']:
        require(exp in z and j>0 and all(0<=i<len(a) and not a[i] for i in letter),"polynomial certificate")
        require(exp not in y or b[y.index(exp)],"used a pivot as residual")
        m=tuple(sorted(var(i)[0] for i in letter))
        put(multipliers[exp],m,h*(den//j))
    result={}
    for k in reversed(range(len(z))):
        e=z[k]
        for m,v in multipliers[e].items():
            put(result,(rank(k),m),-v)
            for i in range(1,len(x)):
                u=e-x[i]
                if u in y and not b[y.index(u)]:
                    put(multipliers[u],m if a[i] else times(m,var(i)),-v)
    return den,result

def certified(t,rows,w,residual):
    if w:
        cert=combination(t,w)
        target=None
    else:
        target,cert=lift(t,residual)
    cert={k:v for k,v in cert.items() if rows[k[0]]!=((),)}
    letters={i for i,b in enumerate(t['unitsX']+t['unitsY']) if not b}
    require(all(set(m)<=letters for _,m in cert),"unit multiplier")
    p=expand(rows,cert)
    if w:matching(p)
    else:require(p=={():target},"original-row rational identity")
    # Drop a real positive cell from a used row, not just an index in the matching.
    k=next(iter(cert))[0]
    bad=rows.copy()
    bad[k]=bad[k][1:]
    require(expand(bad,cert)!=p,"dropped cell undetected")
    return cert,target

def key(row):
    return tuple(sorted(len(t) for t in row))

def permutations_to(src,dest,index):
    if not src:
        yield index
        return
    u=src[0]
    for j,v in enumerate(dest):
        if len(v)!=len(u):continue
        for trial in permutations(v):
            if not all(index.get(a,b)==b for a,b in zip(u,trial)):continue
            new=index.copy()
            new.update(zip(u,trial))
            if len(set(new.values()))<len(new):continue
            yield from permutations_to(src[1:],dest[:j]+dest[j+1:],new)

def occurrence(pattern,rows):
    choices=[[j for j,v in enumerate(rows) if key(r)==key(v)] for r in pattern]
    if not all(choices):return
    order=sorted(range(len(pattern)),key=lambda i:(len(choices[i]),-len(pattern[i])))
    used={}
    def search(k,mapping):
        if k==len(order):return mapping,[used[i] for i in range(k)]
        i=order[k]
        for j in choices[i]:
            if j in used.values():continue
            for ext in permutations_to(pattern[i],rows[j],mapping):
                used[i]=j
                ans=search(k+1,ext)
                if ans:return ans
                del used[i]
    return search(0,{})

def make_pattern(rows,cert,target):
    idx=sorted({j for j,_ in cert},key=lambda k:(key(rows[k]),k))
    letter={}
    def rename(term):
        return tuple(sorted(letter.setdefault(i,len(letter)) for i in term))
    pat=[tuple(sorted(rename(x) for x in rows[k])) for k in idx]
    abstract={(idx.index(i),rename(m)):v for (i,m),v in cert.items()}
    p=expand(pat,abstract)
    if target:require(p=={():target},"renamed polynomial")
    else:matching(p)
    return (pat,abstract,target)

def norm(v):
    return sorted(tuple(sorted(m)) for m in v)

def check_link(rows,t,pat,sub,indices):
    r=len(t['X'])
    mask=t['unitsX']+t['unitsY']
    require(all(0<=i<len(mask) and mask[i]==0 for i in sub.values()),"nonfractional letter")
    require(len(indices)==len(pat) and len(sub)>0,"bad dimensions")
    for r,k in zip(pat,indices):
        require(0<=k<len(rows) and norm([[sub[i] for i in m] for m in r])==norm(rows[k]),"wrong complete row")

def build():
    traversal=json.loads((E/"coverage.json").read_bytes())
    coverage_check(traversal)
    facts=[]
    short=[]
    for s in range(19,24):
        ts=[t for g in read(f"full{s}.json")["coverage"] for t in g["tables"]]
        ws=read(f"weighted{s}.json")
        more=read(f"extra{s}.json") if s>=22 else {}
        require(len(ts)==len(ws),"input alignment")
        for i,(t,w) in enumerate(zip(ts,ws)):
            require(len(t["sums"])==s,"size")
            rows=real_rows(t)
            cert,target=certified(t,rows,w,more.get(str(i)))
            facts.append((s,i,t,rows,cert,target))
    # A whole-row obstruction can occur even when the supplied certificate used different rows.
    lookup={}
    for s,i,t,rows,cert,target in sorted(facts,key=lambda o:(len({k for k,m in o[4]}),len(o[4]),o[0],o[1])):
        for j,(pat,a,b) in enumerate(short):
            match=occurrence(pat,rows)
            if match:break
        else:
            j=len(short)
            short.append(make_pattern(rows,cert,target))
            pat=short[j][0]
            match=occurrence(pat,rows)
        require(match is not None,"missing pattern")
        sub,indices=match
        check_link(rows,t,pat,sub,indices)
        lookup[s,i]=dict(s=s,i=i,pattern=j,ranks=indices,letters=[sub[k] for k in range(len(sub))],
                          method="identity" if target else "dominance",lifted_terms=len(cert))
    return short,dict(links=[lookup[k] for k in sorted(lookup)],
        patterns=[pat for pat,_,_ in short],dropped_cell_checks=len(facts))

if __name__=="__main__":
    seq,d=build()
    print("patterns",len(seq),"original tables",len(d["links"]))
    sizes=Counter(x["pattern"] for x in d["links"])
    for j,(pat,cert,den) in enumerate(seq):
        print(j,sizes[j],len(pat),len(cert),den,len(expand(pat,cert)))
