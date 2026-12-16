"""Generate explicit Lean proof terms from a trimmed, ordinary RUP certificate.
Each propositional atom denotes a real unit weight or an equality of occupied
integer sums. The search and the RUP transcription are outside the trust base.
"""
from itertools import combinations
from pathlib import Path
import argparse
import gzip
import json

def proof_sources(data,roots_only=False):
    r,c,K=data["r"],data["c"],data["K"]
    ns=f"Case{r:02}x{c:02}K{K:02}"
    names=data["names"]
    def atom(v):
        tag,*args=names[abs(v)]
        if tag in ("a","b"):
            return f"G.{tag} {args[0]} = 1"
        if tag=="ge":
            i,j,h=args
            return f"{h} ≤ G.rank (G.x {i} + G.y {j})"
        i,j,k,l=args
        return f"G.x {i} + G.y {j} = G.x {k} + G.y {l}"
    def prop(v):
        return ("(" if v>0 else "(¬ (")+atom(v)+(")" if v>0 else "))")
    def branch(id,cl):
        return f"theorem h{id} {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) :\n    "+" → ".join([prop(-v) for v in cl]+["False"])+" := by"
    def name(i):return "v"+str(i)
    def interval_cases(i,sequence):
        if not sequence: return "omega"
        if len(sequence)==1:return f"rw [show t={sequence[0]} by omega]; assumption"
        return 'rcases (show '+' ∨ '.join(f't={k}' for k in sequence)+' by omega) with '+'|'.join('h' for k in sequence)+' <;> subst t <;> assumption'
    def firstclose(tag,cl,args):
        i,j=args; head=tag=="first"
        aa=list(range(1,i)) if head else list(range(i+1,r-1))
        bb=list(range(1,j)) if head else list(range(j+1,c-1))
        ca=([0]+aa) if head else (aa+[r-1]);cb=([0]+bb) if head else (bb+[c-1])
        def side(block,size,letters):
            edge="Zero" if head else "Last"
            start=f"    have ed : G.{block} {0 if head else size-1}=1 := G.{block}{edge}"
            return "\n".join([("    intro t ht" if head else "    intro t ht hb"),start,"    "+interval_cases(0,letters)])
        lines=["  have equal := G."+("first_contact" if head else "last_contact")+f" (i:={i}) (j:={j}) (by decide) (by decide) v0 v1 (by",
              side("a",r,ca)+") (by",side("b",c,cb)+")"]
        if head:lines+=["  have equal' : G.x 0+G.y "+str(j)+"=G.x "+str(i)+"+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]"]
        lines += [f"  exact v{len(cl)-1} "+("equal'" if head else "equal")]
        return lines
    def thebase(id,tag,cl):
        kind,*args=tag
        ret=[branch(id,cl),"  intro "+" ".join(name(i) for i in range(len(cl)))]
        if kind=="unit":
            side,i=names[args[0]]
            edge="Zero" if i==0 else "Last"
            ret.append(f"  exact v0 G.{side}{edge}")
        elif kind=="frac":
            side=args[0]; size=r if side=="a" else c
            ret.extend([f"  obtain ⟨t,ht,hbad⟩ := G.{side}Frac",
                        f"  have lo := G.{side}Zero",f"  have hi : G.{side} {size-1}=1 := G.{side}Last",
                        "  apply hbad","  "+interval_cases(0,list(range(size)))])
        elif kind=="unitneq":
            (i,j),(k,l)=args
            rev=(i>k)
            ret.extend([f"  have no := G.unique (i:={i}) (j:={j}) (k:={k}) (l:={l}) (by decide) (by decide) (by decide) (by decide) v0 v1 v2"+("" if rev else ".symm"),
                        "  exact (by decide : "+str(k)+"≠"+str(i)+") no.1"])
        elif kind in ("first","last"):ret+=firstclose(kind,cl,args)
        elif kind in ("mateA","mateB"):
            i,j=args
            ret+= [f"  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:={i}) (j:={j}) (by decide) (by decide) (Or."+("inl" if kind=="mateA" else "inr")+" v0)",
                    f"  have where_ := G.cross (i:={i}) (j:={j}) (by decide) (by decide) hk hl ki e"]
            cells=[]
            for pos,lit in enumerate(cl[1:],1):
                _,a,b,d,f=names[lit];other=(a,b) if (d,f)==(i,j) else (d,f)
                cells.append((pos,other,(a,b)==other))
            if not cells:ret.append("  omega")
            else:
                e=" ∨ ".join(f"(k={a} ∧ l={b})" for _,(a,b),_ in cells)
                ret.append("  rcases (show "+e+" by omega) with "+"|".join("h" for _ in cells))
                for pos,_,as_is in cells:
                    ret+=["  · obtain ⟨rfl,rfl⟩ := h",f"    exact v{pos} e"+("" if as_is else ".symm")]
        elif kind=="capdist":
            (i,j),(k,l)=args
            for idx,(a,b) in enumerate([(i,j),(k,l)]):
                ret.append(f"  obtain ⟨lo{idx},hi{idx}⟩ := G.rank_window (i:={a}) (j:={b}) (by decide) (by decide)")
            ret+=["  have same := congrArg G.rank v0","  omega"]
        elif kind in ("nest","advance","eqge","same"):
            if kind=="nest":zs=[args[0]]
            elif kind=="advance":zs=args[:2]
            else:zs=args[1:3]
            for idx,(i,j) in enumerate(zs):
                ret.append(f"  obtain ⟨lo{idx},hi{idx}⟩ := G.rank_window (i:={i}) (j:={j}) (by decide) (by decide)")
            if kind=="advance":
                (i,j),(k,l)=zs
                if i==k:cmp=f"Nat.add_lt_add_left (G.yStrict (i:={j}) (j:={l}) (by decide) (by decide)) _"
                else:cmp=f"Nat.add_lt_add_right (G.xStrict (i:={i}) (j:={k}) (by decide) (by decide)) _"
                ret.append(f"  have o := G.strict (i:={i}) (j:={j}) (k:={k}) (l:={l}) (by decide) (by decide) (by decide) (by decide) ({cmp})")
            if kind=="eqge":ret.append("  have eq := congrArg G.rank v0")
            if kind=="same":
                _,i,j,k,l=names[args[0]]
                ret+=["  apply v0",f"  apply equal_of_rank G (i:={i}) (j:={j}) (k:={k}) (l:={l}) (by decide) (by decide) (by decide) (by decide)"]
            ret.append("  omega")
        elif kind=="lin":
            for side,N in [("x",r),("y",c)]:
                indices=sorted(set(z for v in cl for z in (names[abs(v)][1::2] if side=="x" else names[abs(v)][2::2])))
                for i,j in zip(indices,indices[1:]):
                    ret.append(f"  have {side}{i}_{j} := G.{side}Strict (i:={i}) (j:={j}) (by decide) (by decide)")
            ret.append("  omega")
        elif kind=="weight":
            i,j,k,l,u,v=args
            ret+= [f"  apply G.two (i:={i}) (j:={j}) (k:={k}) (l:={l}) (u:={u}) (v:={v}) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide)"]
            for pos,other in [(4,(k,j)),(5,(u,j))]:
                _,a,b,d,f=names[abs(cl[pos])]
                ret.append(f"  · exact v{pos}"+("" if (a,b)==other else ".symm"))
            for t,w in [(l,k),(v,u)]:
                ret+=["  · intro m n hm hn eq",f"    by_cases same : m={i}","    · exact Or.inl same",
                      f"    have loc := G.cross (i:={i}) (j:={t}) (by decide) (by decide) hm hn same eq",f"    right","    by_contra ne"]
                cells=[]
                for pos,lit in enumerate(cl[6:],6):
                    _,a,b,d,f=names[abs(lit)]
                    if (a,b)==(i,t) and d!=w:cells.append((pos,(d,f),False))
                    if (d,f)==(i,t) and a!=w:cells.append((pos,(a,b),True))
                if not cells:ret+=["    omega"];continue
                e=" ∨ ".join(f"(m={a} ∧ n={b})" for _,(a,b),_ in cells)
                ret+=["    rcases (show "+e+" by omega) with "+"|".join("h" for _ in cells)]
                for pos,_,as_is in cells:ret+=["    · obtain ⟨rfl,rfl⟩ := h",f"      exact v{pos} eq"+("" if as_is else ".symm")]
        elif kind=="pigeon":
            reps=list(map(tuple,args[0]))
            indexed={tuple(names[v][1:]):i for i,v in enumerate(cl)}
            L="["+",".join(f"({a},{b})" for a,b in reps)+"]"
            ret+=["  have bound := G.packing "+L+" (by",
                  "    intro z hz","    simp only [List.mem_cons,List.mem_singleton, List.not_mem_nil, or_false] at hz",
                  "    rcases hz with "+"|".join("rfl" for _ in reps)+" <;> decide) (by",
                  "    simp only [List.pairwise_cons,List.mem_cons,List.mem_nil_iff,or_false,",
                  "      forall_eq_or_imp,forall_eq,not_false_eq_true,forall_const,List.pairwise_nil,and_true,Prod.fst,Prod.snd]",
                  "    repeat' apply And.intro"]
            # Avoid pairwise proof order assumptions; handle each remaining goal by positivity or a listed disequality.
            for side,N in [("x",r),("y",c)]:
                for a in range(N-1):
                    ret.insert(1,f"  have {side}{a} := G.{side}Strict (i:={a}) (j:={a+1}) (by decide) (by decide)")
            ret+=["    all_goals first | assumption | exact Ne.symm (by assumption) | omega)","  change "+str(len(reps))+"≤s at bound","  omega"]
        else:raise ValueError(tag)
        return "\n".join(ret)
    if roots_only:
        for i,tag,cl in data["base"]:
            yield i,thebase(i,tag,cl)
        return
    facts={int(i):cl for i,t,cl in data["base"]}
    decl=[thebase(i,tag,cl) for i,tag,cl in data["base"]]
    for i,cl,hints in data["steps"]:
        ret=[branch(i,cl)]
        if cl:ret.append("  intro "+" ".join(name(k) for k in range(len(cl))))
        known={-v:name(k) for k,v in enumerate(cl)}
        for j,h in enumerate(hints):
            row=facts[h]
            left=[v for v in row if -v not in known]
            assert all(v not in known for v in row) and len(left)<=1
            miss=left[0] if left else None
            term=f"h{h} G cap"+"".join(" "+("a" if v==miss else known[-v]) for v in row)
            if miss is None:
                assert j==len(hints)-1;ret+=["  exact "+term];break
            w="w"+str(j);known[miss]=w
            expr=("Classical.byContradiction (fun a => "+term+")" if miss>0 else "fun a => "+term)
            ret.append(f"  have {w} : {prop(miss)} := {expr}")
        else:raise ValueError("RUP not conflicting")
        facts[i]=cl;decl.append("\n".join(ret))
    last=data["steps"][-1][0]
    decl.append(f"theorem closed {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) : False := h{last} G cap")
    width=180
    for ix,start in enumerate(range(0,len(decl),width)):
        mod=ns+("Part"+str(ix) if start+width<len(decl) else "")
        dep=ns+"Part"+str(ix-1) if ix else ("RankRules" if any(x and x[0]=="ge" for x in names) else "EqualityRules")
        out=[f"import {dep}","set_option linter.unusedVariables false", "set_option maxRecDepth 4000",
             f"namespace Green28R16.{ns}",*decl[start:start+width],f"end Green28R16.{ns}",""]
        yield mod,"\n\n".join(out)

def generate(source,out):
    data=json.loads(gzip.decompress(source.read_bytes()))
    out.mkdir(exist_ok=True,parents=True)
    for mod,text in proof_sources(data):(out/(mod+".lean")).write_bytes(text.encode())
if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("out",type=Path);cli.add_argument("certificates",type=Path,nargs="+")
    args=cli.parse_args()
    for source in args.certificates:generate(source,args.out)
