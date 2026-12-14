"""Link every non-linear root in the retained RUP files to the actual real grid."""
from pathlib import Path
import gzip, json
from patterns import pattern

ROOT=Path(__file__).resolve().parents[1]

def theorem(d,num,rule,cl):
    r,c=d["r"],d["c"]
    atoms=d["names"]
    tag,*args=rule
    ids={tuple(k):i for i,k in enumerate(atoms) if k}
    def atom(v):
        k,*z=atoms[abs(v)]
        if k in ("a","b"):return f"G.{k} {z[0]}=1"
        i,j,u,w=z
        return f"G.x {i}+G.y {j}=G.x {u}+G.y {w}"
    def index(i,j,k,l):return ids["e",*((i,j,k,l) if i<k else (k,l,i,j))]
    def equality(i,j,k,l):
        return "v"+str(cl.index(-index(i,j,k,l)))+(".symm" if i<k else "")
    def forbidden(i,j,other):
        rows=[]
        for k in reversed(range(r)):
            col=[]
            for l in reversed(range(c)):
                if (i-k)*(j-l)>=0 or k==other:
                    col.append("True.intro")
                else:
                    var="v"+str(cl.index(index(i,j,k,l)))
                    col.append(var if k<i else "(Ne.symm "+var+")")
            rows.append("⟨"+",".join([*col,"True.intro"])+"⟩")
        return "⟨"+",\n      ".join([*rows,"True.intro"])+"⟩"
    name=f"mass_{r}_{c}_{num}"
    out=[f"theorem {name} {{s}} (G : Grid {r} {c} s)"+(" (H : Mass G)" if tag=="parallel" else "")]
    for j,v in enumerate(cl):
        out.append(f"    (v{j} : "+(f"¬({atom(v)})" if v>0 else atom(v))+")")
    out[-1]+=" : False := by"
    if tag=="parallel":
        flip,=args
        pairs,three=pattern(r,c,flip)
        for n,(i,j,k,l) in enumerate(pairs):
            out.append(f"  have e{n}:=H.pair (i:={i}) (j:={j}) (k:={k}) (l:={l})"+" (by decide)"*5+
                "\n    ⟨"+equality(i,j,k,l)+",\n    "+forbidden(i,j,k)+"⟩")
        i,j,k,l,m,h=three
        out.append(f"  have strict:=H.strict (i:={i}) (j:={j}) (k:={k}) (l:={l}) (m:={m}) (n:={h})\n   "+
                     " (by decide)"*9+" "+equality(i,j,k,l)+" "+equality(i,j,m,h))
        out.append(f"  have aend : G.a {r-1}=1:=G.aLast")
        out.append(f"  have bend : G.b {c-1}=1:=G.bLast")
        out.append("  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at "+
                   " ".join(f"e{i}" for i in range(len(pairs)))+" strict")
        if r==4:
            row=1 if flip else 2
            out.append(f"  have eq:=parallel_cancel (G.aPos (i:={row}) (by decide)) e0 e1")
            out.append("  linarith only [eq,e2,strict]")
        else:
            j,k=(7,9) if flip else (3,1)
            out.append("  have eq:=parallel_cancel (G.aPos (i:=1) (by decide)) e4 e5")
            out.append(f"  have same : G.b {j}=G.b {k}:=by linarith only [eq,e0,e1,e2,e3]")
            out.append("  rw [same] at strict")
            out.append("  exact (ne_of_lt strict) e6")
    else:
        i,j,k,l,u,v=args
        out.append(f"  exact G.two (i:={i}) (j:={j}) (k:={k}) (l:={l}) (u:={u}) (v:={v})"+
                   " (by decide)"*6+" v0 v1 v2 v3 (by decide) (by decide) "+
                   equality(i,l,k,j)+" "+equality(i,v,u,j))
        for y,other in [(l,k),(v,u)]:
            out.append(f"    (only_from_excluded (i:={i}) (j:={y}) (other:={other}) G (by decide) (by decide)\n      "+forbidden(i,y,other)+")")
    # The R16 proof needs no explicit exclusion for the already fixed partner row.
    # Keep such hypotheses to match the exact signed clause, marking the unused binders.
    import re
    source="\n".join(out)
    for j in range(len(cl)):
        if len(re.findall(rf"\bv{j}\b",source))==1:
            source=source.replace(f"(v{j} :",f"(_v{j} :")
    return name,source

def generate():
    items=[]
    for sector in ("03-11","04-08","04-09","05-06","05-07"):
        d=json.loads(gzip.decompress((ROOT/"evidence"/(sector+"-k18.json.gz")).read_bytes()))
        for row in d["base"]:
            if row[1][0] in ("parallel","weight"):items.append(theorem(d,*row))
    header="import CellMass27\n\nopen Green28R16\nnamespace Green28R27\nset_option maxRecDepth 4096"
    return [n for n,_ in items],"\n\n".join([header,*[s for _,s in items],"end Green28R27",""]).encode()

if __name__=="__main__":
    names,raw=generate()
    (ROOT/"lean/Parallel27.lean").write_bytes(raw)
    print(*names)
