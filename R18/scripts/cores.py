"""Translate the nine contact cores into checked integer-indexed local row deductions."""
from itertools import product
from scalars import ROOT, coefficient_pair, param, survivors

LETTERS=[".zero",".one",".u",".v",".w"]
ZERO=(0,0,0,0)
BASIS=tuple(tuple(int(i==j) for i in range(4)) for j in range(4))
CONTACT=(-1,1,0,0)

def layout(s):
    return (s,)+tuple(tuple(x-y for x,y in zip(s,e)) for e in BASIS)

def initial(s):
    if s==ZERO:return 8,("W.t","W.atT")
    if s==BASIS[0]:return 2,("0","W.atZero")
    for index,point in enumerate(BASIS[1:]):
        if point==s:return 1,("W."+["a","b","d"][index],"W.at"+["A","B","D"][index])
    if s==CONTACT:return 4,("W.a+W.t","W.atContact")
    n,m,i,j=s
    def negative(form):return max(form)<=0 and min(form)<0
    if negative((1-n,1-n-m,i+j,j)):return 1,"negative"
    if negative((-n,-n-m,i+j,j)):return 3,"before"
    return 31,None

def rows_for(p):
    return [r for r in product(range(5),repeat=5)
            if coefficient_pair(p,r[0],r[1:]) in [(0,0),(p[0]*p[3],0)]]

def build(index,p,centers):
    rows=rows_for(p)
    points=sorted({s for c in centers for s in layout(c)})
    idx={s:i for i,s in enumerate(points)}
    scopes=[[idx[s] for s in layout(c)] for c in centers]
    table=",\n  ".join("⟨"+",".join(LETTERS[x] for x in r)+"⟩" for r in rows)
    src=[f"""import Candidates
import LocalTable

namespace Green28R18.Core{index}
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def data : Params := {param(p)}
private def recorded : List Tile := [
  {table}]
private theorem table_exact : data.table=recorded := by decide

/-- Each site uses the same actual coefficient at every occurrence. -/
theorem exclude {{u w : ℝ}} (alpha : Alphabet u w) (R : Realizes {param(p)} u w) (W : FourWord u w) : False := by
  have hp:=W.positive
  have ha:=W.left
  have hb:=W.right
  have hd:=W.last"""]
    masks=[];names=[]
    for j,s in enumerate(points):
        mask,kind=initial(s); masks.append(mask);names.append(f"h{j}")
        src.append(f"  let e{j} : Site := {param(s)}")
        term=f"W.atSite e{j}"
        start=f"  have h{j} : allowed {mask} ({term})=true :="
        if kind is None:
            src.append(start+" full_mask _")
        elif isinstance(kind,tuple):
            target,lemma=kind
            src.extend([start+" by",f"    have place : W.loc e{j}={target} := by simp only [FourWord.loc,e{j}];ring",
                        f"    rw [FourWord.atSite,place,{lemma}]; decide"])
        else:
            target,op=("0","negative") if kind=="negative" else ("W.t","before")
            src.extend([start+" by",f"    have low : W.loc e{j}<{target} := by dsimp [FourWord.loc,e{j}];omega",
                        "    unfold FourWord.atSite"])
            if kind=="negative":src.append("    rw [W.negative _ low]; decide")
            else:src.append("    rcases W.before _ low with v|v <;> (rw [v]; decide)")
    for i,c in enumerate(centers):
        j=idx[c]
        src.extend([f"  have row{i} : W.tile e{j}∈recorded := by",
                    f"    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e{j}"])
    nodes=0;serial=0
    def visit(dom,proofs,depth):
        nonlocal nodes,serial
        nodes+=1
        pad="  "*depth
        while True:
            changed=False
            for i,scope in enumerate(scopes):
                box=[dom[s] for s in scope]
                legal=[r for r in rows if all((1<<v)&mask for mask,v in zip(box,r))]
                finer=[sum(1<<v for v in {r[j] for r in legal}) for j in range(5)]
                if box==finer:continue
                changed=True
                serial+=1
                name=f"fit{serial}"
                src.append(pad+f"have {name} : fits ({param(box)}:Masks) (W.tile e{idx[centers[i]]})=true :=")
                src.append(pad+"  fits_of "+" ".join(proofs[s] for s in scope))
                if not legal:
                    src.append(pad+f"exact empty_box row{i} {name} (by decide)")
                    return
                for j,(site,m,old) in enumerate(zip(scope,finer,box)):
                    if m==old:continue
                    var=f"r{serial}_{j}"
                    src.append(pad+f"have {var} : allowed {m} (W.atSite e{site})=true :=")
                    src.append(pad+f"  project row{i} {name} {LETTERS[j]} {m} (by decide)")
                    dom[site]=m;proofs[site]=var
            if not changed:break
        options=[(mask.bit_count(),j) for j,mask in enumerate(dom) if mask.bit_count()>1]
        if not options:raise ValueError("A local assignment survived")
        _,site=min(options);mask=dom[site];left=mask&-mask;right=mask^left
        serial+=1;mark=serial
        src.append(pad+f"rcases split_mask {proofs[site]} {left} {right} (by decide) with branch{mark}|branch{mark}")
        for subset in (left,right):
            d=dom.copy();d[site]=subset;pr=proofs.copy();pr[site]=f"branch{mark}"
            src.append(pad+"·");visit(d,pr,depth+1)
    visit(masks,names,1)
    # Lean's unused-local linter checks proof-local lets. Domain facts never consumed
    # by the replay need not appear in the emitted proof.
    import re
    used="\n".join(src)
    keep=[]
    cursor=0
    while cursor<len(src):
        ln=src[cursor]
        found=re.match(r"  have (h[0-9]+) :",ln)
        if found and len(re.findall(r"\b"+found.group(1)+r"\b",used))==1:
            cursor+=1
            while cursor<len(src) and src[cursor].startswith("    "):cursor+=1
        else:keep.append(ln);cursor+=1
    s="\n".join(keep)
    # Unused projected facts still record a valid deduction. Prefixing local names
    # with an underscore lets the same generator emit a partial or a full propagation.
    s=re.sub(r"\br([0-9]+_[0-9]+)\b",r"_r\1",s)
    for name in ["hp","ha","hb","hd"]:
        s=s.replace("have "+name+":=","have _"+name+":=")
    return s+f"\nend Green28R18.Core{index}\n",nodes

def files():
    out={};stats=[]
    for i,(p,centers) in enumerate(survivors()):
        source,nodes=build(i,p,centers)
        out["Contact"+str(i)]=source
        stats.append((len(centers),len(rows_for(p)),nodes))
    return out,stats

if __name__=="__main__":
    out,stats=files()
    for name,source in out.items():(ROOT/"generated"/(name+".lean")).write_bytes(source.encode())
    print("Each core (equations, allowed ordered rows, binary split nodes):",stats)
