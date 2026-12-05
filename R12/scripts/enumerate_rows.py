"""Exhaust exact occupancy patterns with row-pair bitsets and compare the supplied evidence."""
import argparse
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]

def admissible(p,q,r,u):
    return q<=u and p+u+r<=5 and p+q!=0 and p+r!=0

def positions(p,q,r,u):
    aa=[(m,e) for m in range(4) for e in range(11)
        if (m==0 and e<=p) or (m==1 and p+r<=e and e+u<=5) or
        (m==2 and 5<=e+u and e+q<=5) or (m==3 and 5<=e<=5+p)]
    bb=[(m,e) for m in range(3) for e in range(6)
        if (m==0 and e<=q) or (m==1 and q<=e and e+p+r<=5) or
        (m==2 and 5<=e+p+r and e+p<=5)]
    return aa,bb

def all_masks(size,fixed):
    fixed_mask=sum(1<<k for k in fixed)
    free=((1<<size)-1)^fixed_mask
    subset=free
    while True:
        yield fixed_mask|subset
        if not subset: break
        subset=(subset-1)&free

def pairs_bitset(a,b,width):
    return sum(b<<(i*width) for i in range(a.bit_length()) if (a>>i)&1)

def single_shape(p,q,r,u):
    aa,bb=positions(p,q,r,u)
    width=len(bb)
    af=[aa.index(k) for k in ((0,0),(1,p+r),(2,5-q),(3,5+p))]
    bf=[bb.index(k) for k in ((0,0),(1,u),(2,5-p))]
    fibres=defaultdict(int)
    for i,(m,e) in enumerate(aa):
        for j,(n,f) in enumerate(bb):
            fibres[m+n,e+f] |= 1<<(i*width+j)
    banned=0
    for (m,e),mask in fibres.items():
        if (m==2 and e>5) or (m==3 and e<5): banned|=mask
    total=Counter()
    supports=[]
    for am in all_masks(len(aa),af):
        for bm in all_masks(width,bf):
            total["inputs"]+=1
            present=pairs_bitset(am,bm,width)
            if present&banned: continue
            total["gap_pass"]+=1
            au,bu=(1<<af[0])|(1<<af[-1]),(1<<bf[0])|(1<<bf[-1])
            mixed=[]
            for fibre in fibres.values():
                diag=present&fibre
                if not diag: continue
                if diag&(diag-1): mixed.append(diag)
                else:
                    i,j=divmod(diag.bit_length()-1,width)
                    au|=1<<i; bu|=1<<j
            marked=pairs_bitset(au,bu,width)
            if any(marked&multi for multi in mixed): continue
            total["saturation_pass"]+=1
            if mixed: raise ValueError("A survivor has a mixed diagonal")
            total["all_diagonals_unique"]+=1
            a=[11*m+e for i,(m,e) in enumerate(aa) if am>>i&1]
            b=[11*m+e for i,(m,e) in enumerate(bb) if bm>>i&1]
            assert p in (1,3) and len(b)==3 and [j for j in b if q<j and r<max(b)-j]==[11+u]
            supports.append((p,q,r,u,tuple(a),tuple(b)))
    assert total["inputs"]==2**(10-q-r)
    return dict(p=p,q=q,qr=r,u=u,**total),supports

def controls():
    examples=[]
    for g in (6,7,16,101,1000003):
        a=[0,g+1,2*g+5,3*g+6]; b=[0,g+2,2*g+4]
        f=Counter(i+j for i in a for j in b)
        d=2*g+5; shift=3*g+5
        assert len(f)==12 and all(v==1 and (n<=d or n>=shift) for n,v in f.items())
        assert d in f and shift in f
        width=lambda a: d-max(i for i in a if i<=d)
        assert (width(a),width([max(a)-i for i in a]))==(0,0) and 0<g+2<max(b)
        examples.append({"g":g,"A":a,"B":b,"central":g+2})
    # Both inner block endpoints are occupied in this equality-boundary example.
    g,p,q,r=6,1,3,5
    d,shift=2*g+5,3*g+5
    a,b={0,12,14,24},{0,3,11,16}
    sums=Counter(i+j for i in a for j in b)
    width=lambda xx:d-max(i for i in xx if i<=d)
    assert (width(a),width({max(a)-i for i in a}))==(q,r)
    assert max(a)==shift+p and max(b)+p==d and p+r==g and q<=5
    assert all(j<=q or max(b)-j<=r for j in b)
    assert d in sums and shift in sums and any(i<=d and i+max(b)>=shift for i in a)
    assert len(sums)==16 and all(v==1 and (n<=d or n>=shift) for n,v in sums.items())
    low=Counter(i+j for i in a if i<=p for j in b if j<=q)
    assert sums[g+5]==1 and low[g+5]==0
    return examples,dict(g=g,p=p,q=q,r=r,A=sorted(a),B=sorted(b),F=sorted(sums),
                         last=g+5,actual=sums[g+5],truncated=low[g+5])

def confirm_tree_partition(winners):
    import generate
    counts=Counter()
    accepted=set()
    boxes=[]
    def walk(sh,node,a,b,x,y):
        op=node[0]
        if op=="mark":
            return walk(sh,node[-1],a,b,x,y)
        if op in ("sa","sb"):
            k=node[1]
            if op=="sa":
                assert k in a-x
                walk(sh,node[2],a-{k},b,x,y)
                walk(sh,node[3],a,b,x|{k},y)
            else:
                assert k in b-y
                walk(sh,node[2],a,b-{k},x,y)
                walk(sh,node[3],a,b,x,y|{k})
            return
        counts[op]+=2**(len(a-x)+len(b-y))
        if op=="done":
            assert b==y
            extra=sorted(a-x)
            boxes.append(dict(shape=sh,optional_A_codes=extra))
            for bits in range(1<<len(extra)):
                aa=x|{k for i,k in enumerate(extra) if bits>>i&1}
                accepted.add((*sh,tuple(sorted(aa)),tuple(sorted(y))))
    for sh in generate.shapes():
        vals=generate.setup(sh)
        walk(sh,generate.trace(*vals),*vals[:4])
    assert sum(counts.values())==34368 and accepted==set(winners) and len(boxes)==8
    return dict(by_terminal_rule=dict(counts),successful_terminal_boxes=boxes)

def main():
    cli=argparse.ArgumentParser(description=__doc__); cli.add_argument("--out",type=Path); args=cli.parse_args()
    source=ROOT/"review/central-certificate.json"
    assert sha256(source.read_bytes()).hexdigest()=="911ddbd95ebafcb1a7766b92807b51448f8bd88f780dd1181f9c6feae91d29ed"
    ref=json.loads(source.read_bytes())
    table=[]; winners=[]
    for sh in product(range(6),repeat=4):
        if admissible(*sh):
            row,sups=single_shape(*sh); table.append(row); winners.extend(sups)
    assert table==ref["by_parameter"]
    assert set(winners)=={(*s["shape"],tuple(s["A"]),tuple(s["B"])) for s in ref["flagged_survivors"]}
    totals={k:sum(row.get(k,0) for row in table) for k in ref["totals"]}
    assert totals==ref["totals"] and len(table)==90 and len(winners)==16
    examples,contact=controls()
    summary=dict(method="ordered row and offset sums, bitsets of Cartesian-product pairs",parameters=len(table),
                 totals=totals,all_by_parameter_counts_match=True,all_flagged_supports_match=True,
                 integer_family=examples,window_contact=contact,certificate_partition=confirm_tree_partition(winners))
    if args.out: args.out.write_bytes((json.dumps(summary,indent=2)+"\n").encode())
    print(json.dumps(dict(parameters=len(table),totals=totals,window_contact=contact)))

if __name__=="__main__": main()
