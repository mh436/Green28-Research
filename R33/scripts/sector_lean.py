"""Explicit R16-style root terms for unit facts, contacts and short arithmetic clauses."""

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
        elif kind=="capdist":
            (i,j),(k,l)=args
            for idx,(a,b) in enumerate([(i,j),(k,l)]):
                ret.append(f"  obtain ⟨lo{idx},hi{idx}⟩ := G.rank_window (i:={a}) (j:={b}) (by decide) (by decide)")
            ret+=["  have same := congrArg G.rank v0","  omega"]
        elif kind=="lin":
            for side,N in [("x",r),("y",c)]:
                indices=sorted(set(z for v in cl for z in (names[abs(v)][1::2] if side=="x" else names[abs(v)][2::2])))
                for i,j in zip(indices,indices[1:]):
                    ret.append(f"  have {side}{i}_{j} := G.{side}Strict (i:={i}) (j:={j}) (by decide) (by decide)")
            ret.append("  omega")
        else:raise ValueError(tag)
        return "\n".join(ret)
    if not roots_only:raise ValueError("only explicit root terms")
    for i,tag,cl in data["base"]:
        yield i,thebase(i,tag,cl)
