"""Exact occupied-support calculation for Green-28 (up to 16 output terms).

Replay uses standard Python. Generation alone optionally imports z3 to find
integer witnesses. The checker verifies their content with integer arithmetic.
"""
import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import combinations, product
import json
from math import gcd
from pathlib import Path
import sys
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

BOUND = 16
def require(truth,message):
    if not truth: raise ValueError(message)
def encoded(value): return (json.dumps(value,ensure_ascii=False,separators=(",",":"))+"\n").encode()
def digest(raw): return sha256(raw).hexdigest()
def flags(n):
    for interior in product((0,1),repeat=n-2):
        if 0 in interior: yield (1,)+interior+(1,)
def eqrow(dim,trip):
    u,v,s=trip
    return [int(k<s)-int(k<u)-int(k<v) for k in range(dim)]

def direct(dim,triples,explain=False):
    """Each row annihilates positive rank gaps. Optional mode tracks coefficients on input rows."""
    basis=[]
    for pos,t in enumerate(triples):
        x=eqrow(dim,t)
        if explain: x.extend(int(i==pos) for i in range(len(triples)))
        for j,prev in basis:
            if x[j]:
                f,g=x[j],prev[j]
                x=[g*v-f*w for v,w in zip(x,prev)]
                d=gcd(*x)
                if d>1:x=[v//d for v in x]
        vals=x[:dim]
        if not any(vals):continue
        if min(vals)>=0 or max(vals)<=0:
            if not explain:return True
            sign=1 if min(vals)>=0 else -1
            proof=[[i,sign*w] for i,w in enumerate(x[dim:]) if w]
            verify_dual(dim,triples,proof)
            return proof
        j=next(i for i,v in enumerate(vals) if v)
        if x[j]<0:x=[-w for w in x]
        basis.append((j,x))
    return False

direct_cached=lru_cache(maxsize=90000)(direct)
def verify_dual(dim,triples,proof):
    row=[0]*dim; seen=set()
    for i,w in proof:
        require(type(i) is int and type(w) is int and 0<=i<len(triples) and i not in seen and w,"invalid multiplier")
        seen.add(i)
        for k,v in enumerate(eqrow(dim,triples[i])):row[k]+=w*v
    require(min(row)>=0 and sum(row)>0,"combination does not contradict positive gaps")
def verify_gaps(dim,triples,gaps):
    require(len(gaps)==dim and all(type(x) is int and x>0 for x in gaps),"invalid positive realization")
    pos=[0]
    for g in gaps:pos.append(pos[-1]+g)
    require(all(pos[u]+pos[v]==pos[s] for u,v,s in triples),"invalid realized sums")
    return pos

def generate_witness(z3,dim,triples):
    M=[eqrow(dim,t) for t in triples]
    y=z3.RealVector("multiplier",len(M))
    dual=z3.Solver()
    sums=[z3.Sum([y[i]*row[j] for i,row in enumerate(M) if row[j]]) for j in range(dim)]
    dual.add(*[e>=0 for e in sums],z3.Sum(sums)>=1)
    verdict=dual.check()
    if verdict==z3.sat:
        from math import lcm
        co=[dual.model().eval(v,model_completion=True) for v in y]
        scale=lcm(*(v.denominator_as_long() for v in co))
        entries=[[i,v.numerator_as_long()*(scale//v.denominator_as_long())] for i,v in enumerate(co) if v.numerator_as_long()]
        verify_dual(dim,triples,entries)
        return {"dual":entries}
    require(verdict==z3.unsat,"solver returned unknown")
    x=z3.IntVector("gap",dim)
    sol=z3.Solver()
    sol.add(*[v>0 for v in x],*[z3.Sum([v*w for v,w in zip(x,row) if w])==0 for row in M])
    for span in range(dim,22):
        sol.push();sol.add(z3.Sum(x)<=span)
        if sol.check()==z3.sat:
            result=[sol.model().eval(v).as_long() for v in x]
            verify_gaps(dim,triples,result)
            return {"gaps":result}
        sol.pop()
    raise ValueError("unresolved metric class")

def domination(a,b,rows):
    """Look for two two-cell classes giving x+y=1 and x*v+u*y=1 with all four weights fractional."""
    for ia,C in enumerate(rows):
        if len(C)!=2:continue
        left=next(((i,j) for i,j in C if not a[i] and b[j]),None)
        right=next(((i,j) for i,j in C if a[i] and not b[j]),None)
        if left is None or right is None:continue
        i,j=left[0],right[1]
        for ib,D in enumerate(rows):
            if len(D)!=2:continue
            if any(first[0]==i and not b[first[1]] and second[1]==j and not a[second[0]]
                   for first,second in (D,tuple(reversed(D)))):
                return (ia,ib)
    raise ValueError("real-weight branch unclosed")
def full_realization(a,b,rows,witness):
    where={cell:n for n,group in enumerate(rows) for cell in group}
    p=[witness[where[i,0]] for i in range(len(a))]
    q=[witness[where[0,j]] for j in range(len(b))]
    actual=sorted({x+y for x in p for y in q})
    require(actual==witness and all(witness[rank]==p[i]+q[j] for (i,j),rank in where.items()),"rank table geometry mismatch")
    unit=[[(i,j) for i,j in group if a[i] and b[j]] for group in rows]
    require(all(bool(un)==(len(group)==1) for un,group in zip(unit,rows)),"unit/singleton rule")
    lo,hi=domination(a,b,rows)
    return {"A":p,"B":q,"A_unit_flags":a,"B_unit_flags":b,"sumset":actual,"two_equation_ranks":[lo,hi],"two_equation_exponents":[actual[lo],actual[hi]]}

def run(bound,witnesses,solver=None,frontier_cuts=False):
    counts=Counter(); used=set(); survivors=[];sizes=[]
    for nr in range(3,(bound+1)//2+1):
        for nc in range(nr,bound+2-nr):
            start=counts.copy()
            for a,b in product(flags(nr),flags(nc)):
                # There are |U|*|V| distinct singleton ranks plus at least one fractional pair.
                if sum(a)*sum(b)+1>bound:continue
                counts["mask_pairs"]+=1
                if frontier_cuts and a.count(0)<=2 and b.count(0)<=2:
                    counts["masks_removed_by_fraction_count"]+=1
                    continue
                contacts=()
                if frontier_cuts:
                    first=frozenset(((a.index(0),0),(0,b.index(0))))
                    last=frozenset(((nr-1-a[::-1].index(0),nc-1),(nr-1,nc-1-b[::-1].index(0))))
                    contacts=(first,last)
                end=(nc,)*nr
                def next_steps(state,left):
                    if not left:return
                    if any(nr-i+nc-j-1>left for i,j in enumerate(state) if j<nc):return
                    edge=[i for i,j in enumerate(state) if j<nc and (not i or j<state[i-1])]
                    uni=[i for i in edge if a[i] and b[state[i]]]
                    fr=[i for i in edge if not(a[i] and b[state[i]])]
                    choices=[(i,) for i in uni]
                    choices.extend(v for n in range(2,len(fr)+1) for v in combinations(fr,n))
                    for choice in choices:
                        if contacts:
                            cells=frozenset((i,state[i]) for i in choice)
                            if any(cells & contact and cells!=contact for contact in contacts):continue
                        nxt=list(state)
                        for i in choice:nxt[i]+=1
                        yield choice,tuple(nxt)
                @lru_cache(None)
                def completable(state,left):
                    if state==end:return True
                    return any(completable(nxt,left-1) for _,nxt in next_steps(state,left))
                def visit(state,left,ar,br,eqs,groups):
                    counts["visited_metric_prefixes"]+=1
                    n=bound-left
                    if state==end:
                        key=(n-1,eqs)
                        if key not in witnesses:
                            require(solver is not None,"missing terminal proof")
                            witnesses[key]=generate_witness(solver,*key)
                        w=witnesses[key];used.add(key)
                        if "dual" in w:
                            verify_dual(*key,w["dual"])
                            counts["terminal_signed_obstructions"]+=1
                        else:
                            pts=verify_gaps(*key,w["gaps"])
                            survivors.append(full_realization(a,b,groups,pts))
                            counts["terminal_weight_contradictions"]+=1
                        return
                    for sub,nxt in next_steps(state,left):
                        if not completable(nxt,left-1):continue
                        cells=tuple((i,state[i]) for i in sub)
                        ax=list(ar);bx=list(br);new=set()
                        for i,j in cells:
                            if i==0:bx[j]=n
                            if j==0:ax[i]=n
                            if i*j:
                                u,v=sorted((ar[i],br[j]))
                                require(0<u<=v<n,"axis rank is unassigned or nonpreceding")
                                new.add((u,v,n))
                        eq=eqs+tuple(sorted(new))
                        if new and direct_cached(n,eq):
                            counts["prefix_signed_obstructions"]+=1
                            continue
                        visit(nxt,left-1,ax,bx,eq,groups+(cells,))
                empty=(0,)*nr
                if completable(empty,bound):visit(empty,bound,[-1]*nr,[-1]*nc,(),())
                completable.cache_clear()
            sizes.append({"r":nr,"c":nc,"counts":dict(counts-start)})
    if not frontier_cuts:require(used==set(witnesses),"unexpected stored witness")
    return {**dict(counts),"unique_terminal_systems":len(used),"by_factor_sizes":sizes,
            "realizable_flag_tables":survivors}

def read_zip(path):
    with ZipFile(path) as z:
        require(sorted(z.namelist())==["summary.json","terminal-witnesses.json"],"archive inventory")
        expected=json.loads(z.read("summary.json"));rows=json.loads(z.read("terminal-witnesses.json"))
    proofs={(d,tuple(tuple(v) for v in eq)):w for d,eq,w in rows}
    require(len(rows)==len(proofs),"duplicate terminal systems")
    return proofs,expected
def pack(path,summary,proofs):
    rows=[[k[0],k[1],v] for k,v in sorted(proofs.items())]
    with ZipFile(path,"w") as z:
        for name,value in [("summary.json",summary),("terminal-witnesses.json",rows)]:
            zi=ZipInfo(name,(1980,1,1,0,0,0));zi.create_system=3;zi.external_attr=0o100644<<16
            z.writestr(zi,encoded(value),compress_type=ZIP_DEFLATED,compresslevel=9)
    path.with_suffix(path.suffix+".sha256").write_bytes((digest(path.read_bytes())+"  "+path.name+"\n").encode())
def controls(summary):
    a=[0,5,7,8,9];b=[0,5,7,8,10,11]
    rev=lambda s:[s[-1]-i for i in reversed(s)]
    positive=summary["realizable_flag_tables"]
    require(len(positive)==2 and {(tuple(row["A"]),tuple(row["B"])) for row in positive}==
            {(tuple(a),tuple(b)),(tuple(rev(a)),tuple(rev(b)))},"16-term sharp flag control")
    # Swap the two adjacent classes 9 and 10: the grid order still passes but the equations exclude the new order.
    actual=sorted({i+j for i in a for j in b})
    swapped=list(actual);swapped[4:6]=reversed(swapped[4:6])
    ranks={(i,j):swapped.index(x+y) for i,x in enumerate(a) for j,y in enumerate(b)}
    require(all(ranks[i,j]<ranks[i+1,j] for i in range(len(a)-1) for j in range(len(b)))
            and all(ranks[i,j]<ranks[i,j+1] for i in range(len(a)) for j in range(len(b)-1)),"swapped table must pass product order")
    def triples(t):
        return tuple(sorted({(*sorted((t[i,0],t[0,j])),t[i,j]) for i in range(1,len(a)) for j in range(1,len(b))},key=lambda v:(v[2],v[0],v[1])))
    # A positive combination must be checked before use; a zero multiplier vector must fail.
    eq=triples(ranks)
    dual=[[eq.index((1,5,9)),-1],[eq.index((1,4,10)),1]]
    verify_dual(len(actual)-1,eq,dual)
    try:verify_dual(len(actual)-1,eq,[])
    except ValueError:pass
    else:raise ValueError("empty dual unexpectedly accepted")
    for M in (7,61,1000):
        A=(0,1,4,6); B=(0,M,2*M+1,3*M+4)
        target=Counter(i+j for i in A for j in B)
        require(len(target)==16 and set(target.values())=={1} and max(target)==3*M+10,"binary model")
        shifted=Counter({k+9:w for k,w in target.items()})
        require(len(shifted)==16 and shifted[0]==0,"zero-constant model")
if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("certificate",type=Path)
    cli.add_argument("--generate-with-z3",type=Path,metavar="MODULE_DIRECTORY",help="generate terminal witnesses, then write the ZIP")
    cli.add_argument("--frontier-cuts",action="store_true",help="replay with the two proven fractional-end contacts and the <=2 fractional-weights cut from the research brief")
    args=cli.parse_args()
    solver=None
    if args.generate_with_z3:
        require(not args.frontier_cuts,"generate the full independent archive first")
        sys.path.insert(0,str(args.generate_with_z3));import z3 as solver
        stored={};expected=None
    else:
        side=args.certificate.with_suffix(args.certificate.suffix+".sha256")
        if side.exists():require(side.read_text().split()==[digest(args.certificate.read_bytes()),args.certificate.name],"outer digest")
        stored,expected=read_zip(args.certificate)
    result=run(BOUND,stored,solver,args.frontier_cuts)
    normalized=json.loads(encoded(result));controls(normalized)
    if expected is None:pack(args.certificate,normalized,stored)
    elif args.frontier_cuts:
        require(expected["realizable_flag_tables"]==normalized["realizable_flag_tables"],"optimized and full search disagree on terminals")
    else: require(expected==normalized,"summary differs on independent replay")
    print(json.dumps({k:v for k,v in normalized.items() if k!="by_factor_sizes"},indent=2))
