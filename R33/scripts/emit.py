"""Transcribe each trimmed certificate to checked real clauses and kernel proof expressions."""
from pathlib import Path
import argparse,gzip,json
# Adapted from R17. The ordinary, unaugmented fragments retain exactly the R17 layout.
from sector_lean import proof_sources
from cone import recipe
SIMPLE={"04-12","04-13","05-11","06-09"}

def generate(file,out):
    data=json.loads(gzip.decompress(file.read_bytes()))
    r,c,K=[data[k] for k in ("r","c","K")]
    ns=f"Case{r:02}x{c:02}K{K:02}"
    extra=any(rule[0] in ("parallel","square") for _,rule,_ in data["base"])
    if extra:
        # Weaken each derived clause by ¬Mass. Mass is an ordinary formal
        # hypothesis, separately proved for the real grid, never a SAT oracle.
        m=len(data["names"])
        data["names"].append(["mass"])
        for _,rule,cl in data["base"]:
            if rule[0] in ("parallel","square"):cl.append(-m)
        for _,cl,_ in data["steps"]:cl.append(-m)
    names=data["names"]; ids={tuple(t):i for i,t in enumerate(names) if t}
    def atom(i):
        t,*k=names[i]
        if t=="mass":return "Green28R27.Mass G"
        if t in ("a","b"):return f"G.{t} {k[0]}=1"
        if t=="ge":
            a,b,h=k;return f"{h}≤Green28R33.level G (G.x {a}+G.y {b})"
        a,b,e,f=k;return f"G.x {a}+G.y {b}=G.x {e}+G.y {f}"
    head=f"namespace Green28R16.{ns}"
    tail=f"end Green28R16.{ns}"
    used={abs(x) for _,_,cl in data["base"] for x in cl}
    used.update(abs(x) for _,cl,_ in data["steps"] for x in cl)
    out.mkdir(exist_ok=True,parents=True)
    modules=[]; dep="SectorResolution"
    def save(name,items):
        nonlocal dep
        opts=["set_option linter.unusedVariables false","set_option maxRecDepth 6000"]
        raw="\n\n".join(["import "+dep,*opts,head,*items,tail,""])
        (out/(name+".lean")).write_bytes(raw.encode());dep=name;modules.append(name)
    atoms=[f"abbrev p{i} {{s : Nat}} (G : Grid {r} {c} s) : Prop := {atom(i)}" for i in sorted(used)]
    save(ns+"Atoms",atoms)
    quick=file.name[:5] not in SIMPLE
    lin={}
    if quick:
        for cid,rule,cl in data["base"]:
            if rule[0]!="lin":continue
            w,pairs=recipe(names,cl,r,c)
            if any(x>0 and abs(t)>1 for x,t in zip(cl,w)):continue
            numbers=[cid,len(cl),*cl]
            for x,t in zip(cl,w):numbers.extend([t,*names[abs(x)][1:]])
            for a,b in pairs:numbers.extend((a,b))
            lin[cid]=" ".join(map(str,numbers))
    slow=dict(proof_sources(dict(data,base=[row for row in data["base"] if row[0] not in lin and row[1][0] not in ("parallel","square","advance","nest","same","eqge","mateA","mateB","weight")]),roots_only=True))
    def rcpt(z,h,positive,cl):
        i,j=z; key=("ge",i,j,h)
        lit=ids.get(key,0)
        if lit:
            return "v"+str(cl.index(-lit if positive else lit))
        name="Green28R33.low" if positive else "Green28R33.high"
        return f"({name} (i:={i}) (j:={j}) (n:={h}) G"+("" if positive else " cap")+" (by decide) (by decide))"
    def fast(cid,rule,cl):
        t,*v=rule
        if t=="parallel":
            typ=" → ".join([f"(p{-x} G)" if x<0 else f"(¬p{x} G)" for x in cl]+["False"])
            vs=[f"v{k}" for k in range(len(cl)-1)]
            return (f"theorem h{cid} {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) :\n    {typ} :=\n  fun "+
                    " ".join(vs)+f" valid => Green28R27.mass_{r}_{c}_{v[1]} G valid "+" ".join(vs))
        if t in ("mateA","mateB","weight","square"):
            def table(i,j,other):
                rows=[]
                slots={lit:k for k,lit in enumerate(cl) if lit>0}
                for k in reversed(range(r)):
                    cols=[]
                    for l in reversed(range(c)):
                        if k==other or (k-i)*(l-j)>=0:cols.append("True.intro");continue
                        pair=sorted([(i,j),(k,l)])
                        lit=ids[("e",*pair[0],*pair[1])]
                        term="v"+str(slots[lit])
                        cols.append(term if (k,l)==pair[0] else "(Ne.symm "+term+")")
                    rows.append("⟨"+",".join(cols+["True.intro"])+"⟩")
                return "⟨"+",".join(rows+["True.intro"])+"⟩"
            typ=" → ".join([f"(p{-x} G)" if x<0 else f"(¬p{x} G)" for x in cl]+["False"])
            lead=f"theorem h{cid} {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) :\n    {typ} :=\n  fun "+" ".join(f"v{k}" for k in range(len(cl)))+" => "
            if t=="square":
                flip=v[0]; terms=[]
                for ix,(a,b,k,l) in enumerate([(0,1,1,0),(0,2,2,0),(2,2,3,1),(1,5,3,2)]):
                    if flip:a,b,k,l=r-1-a,c-1-b,r-1-k,c-1-l
                    pair=sorted([(a,b),(k,l)])
                    lit=ids[("e",*pair[0],*pair[1])]
                    arg="v"+str(cl.index(-lit))+(".symm" if (a,b)==pair[0] else "")
                    terms.append(f"  have e{ix}:=v{len(cl)-1}.pair (i:={a}) (j:={b}) (k:={k}) (l:={l})"+" (by decide)"*5+" ⟨"+arg+", "+table(a,b,k)+"⟩")
                terms += [f"  have aend : G.a {r-1}=1:=G.aLast",f"  have bend : G.b {c-1}=1:=G.bLast","  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at e0 e1 e2 e3",
                          f"  have pos:=mul_pos (G.aPos (i:={2 if flip else 1}) (by decide)) (sub_pos.mpr (lt_of_le_of_ne (G.bLe _) v{len(cl)-2}))",
                          f"  have nn:=mul_nonneg (G.aPos (i:={1 if flip else 2}) (by decide)).le (sub_nonneg.mpr (G.bLe {c-3 if flip else 2}))",
                          "  linarith only [pos,nn,e0,e1,e2,e3]"]
                return lead+"by\n"+"\n".join(terms)
            if t!="weight":
                i,j=v
                return lead+f"missing_partner (i:={i}) (j:={j}) G (by decide) (by decide) (Or."+("inl" if t=="mateA" else "inr")+" v0) "+table(i,j,i)
            i,j,k,l,u,w=v
            app=f"G.two (i:={i}) (j:={j}) (k:={k}) (l:={l}) (u:={u}) (v:={w})"+" (by decide)"*6+" v0 v1 v2 v3 (by decide) (by decide)"
            for pos,other in [(4,(k,j)),(5,(u,j))]:
                app+=f" v{pos}"+("" if tuple(names[abs(cl[pos])][1:3])==other else ".symm")
            for col,other in [(l,k),(w,u)]:
                app+=f" (only_from_excluded (i:={i}) (j:={col}) (other:={other}) G (by decide) (by decide) "+table(i,col,other)+")"
            return lead+app
        if t not in ("advance","nest","same","eqge"):return slow[cid]
        typ=" → ".join([("" if x<0 else "¬ ")+f"p{abs(x)} G" for x in cl]+["False"])
        # Parenthesize every negation: its scope is one assumption.
        typ=" → ".join([f"(p{-x} G)" if x<0 else f"(¬p{x} G)" for x in cl]+["False"])
        lead=f"theorem h{cid} {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) :\n    {typ} :=\n  fun "+" ".join(f"v{k}" for k in range(len(cl)))+" => "
        if t=="nest":
            z,h=v; app=f"level_nest (n:={h}) "+rcpt(z,h+1,True,cl)+" "+rcpt(z,h,False,cl)
        elif t=="advance":
            z,w,h=v;i,j=z;k,l=w
            if i==k:lt=f"Nat.add_lt_add_left (G.yStrict (i:={j}) (j:={l}) (by decide) (by decide)) _"
            else:lt=f"Nat.add_lt_add_right (G.xStrict (i:={i}) (j:={k}) (by decide) (by decide)) _"
            lt=f"(Green28R33.step (i:={i}) (j:={j}) (k:={k}) (l:={l}) G (by decide) (by decide) (by decide))"
            app=f"level_step (n:={h}) {lt} "+rcpt(z,h,True,cl)+" "+rcpt(w,h+1,False,cl)
        elif t=="eqge":
            e,z,w,h=v;forward=tuple(names[e][1:3])==tuple(z)
            app=f"Green28R33.ident (n:={h}) G "+("v0" if forward else "v0.symm")+" "+rcpt(z,h,True,cl)+" "+rcpt(w,h,False,cl)
        else:
            e,z,w,h=v;i,j=z;k,l=w
            app=f"Green28R33.separate (i:={i}) (j:={j}) (k:={k}) (l:={l}) (n:={h}) G (by decide) (by decide) v0"
            for p in (z,w):app+=" "+rcpt(p,h,True,cl)+" "+rcpt(p,h+1,False,cl)
        return lead+app
    base=[];actions=[]
    for i,rule,cl in data["base"]:
        if i in lin:continue
        t,*arg=rule
        if not quick or t not in ("advance","nest","unitneq","eqge","same"):
            base.append(fast(i,rule,cl));continue
        def slot(z,h,pos):
            v=ids.get(("ge",*z,h),0)
            return cl.index(-v if pos else v)+1 if v else 0
        if t=="unitneq":
            z,w=arg
            plan=[5 if z[0]<w[0] else 6,*z,*w,0]
        elif t=="advance":
            z,w,h=arg
            plan=[1,*z,*w,h,slot(z,h,True),slot(w,h+1,False)]
        elif t=="nest":
            z,h=arg;plan=[0,*z,0,0,h,slot(z,h+1,True),slot(z,h,False)]
        elif t=="eqge":
            e,z,w,h=arg
            plan=[2 if z[0]<w[0] else 3,*z,*w,h,slot(z,h,True),slot(w,h,False)]
        else:
            e,z,w,h=arg
            plan=[4,*z,*w,h,slot(z,h,True),slot(z,h+1,False),slot(w,h,True),slot(w,h+1,False)]
        actions.append(" ".join(map(str,[i,len(cl),*cl,*plan])))
    for k in range(0,len(actions),80):
        base.append(f"packed_roots {r} {c} {K} "+json.dumps("\n".join(actions[k:k+80])))
    programs=list(lin.values())
    for k in range(0,len(programs),40):
        base.append(f"integer_roots {r} {c} {K} "+json.dumps("\n".join(programs[k:k+40])))
    width=240
    for j in range(0,len(base),width):
        if j==0:
            # A direct finite product of exclusions replaces search through a disjunction.
            # Import this auxiliary theorem only in sectors using that representation.
            content=base[j:j+width];name=ns+"Base"+str(j//width);prev=dep
            save(name,content);p=out/(name+".lean");p.write_bytes(p.read_bytes().replace(("import "+prev+"\n").encode(),("import "+prev+"\nimport ExclusionTerms\n").encode(),1))
        else:save(ns+"Base"+str(j//width),base[j:j+width])
    facts={i:cl for i,t,cl in data["base"]};lines=[]
    for i,cl,hints in data["steps"]:
        slots={-v:k+1 for k,v in enumerate(cl)}; num=len(cl)
        plan=[" ".join(map(str,[i,*cl]))]
        for k,h in enumerate(hints):
            row=facts[h]; assert all(v not in slots for v in row)
            rest=[v for v in row if -v not in slots]
            assert len(rest)<=1
            miss=rest[0] if rest else 0
            inds=[0 if v==miss else slots[-v] for v in row]
            plan.append(" ".join(map(str,[miss,h,*inds])))
            if not miss:
                assert k+1==len(hints);break
            num+=1;slots[miss]=num
        else:raise ValueError("missing conflict")
        lines.append(";".join(plan));facts[i]=cl
    for j in range(0,len(lines),1600):
        batch=lines[j:j+1600];commands=[]
        for k in range(0,len(batch),48):
            commands.append(f"direct_rup {r} {c} {K} "+json.dumps("\n".join(batch[k:k+48])))
        if j+1600>=len(lines):
            tail_type="Green28R27.Mass G → False" if extra else "False"
            commands.append(f"theorem closed {{s : Nat}} (G : Grid {r} {c} s) (cap : s≤{K}) : {tail_type} := h{data['steps'][-1][0]} G cap")
            save(ns,commands)
        else:save(ns+"Rup"+str(j//1600),commands)
    return modules
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("out",type=Path);p.add_argument("cert",type=Path,nargs="+")
    q=p.parse_args()
    for path in q.cert:generate(path,q.out)
