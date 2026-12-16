"""Emit small algebra lemmas directly from full support classes."""
import json
from proofdata import ROOT, E, expand, matching, build, require
BATCHES={"Basic31":list(range(17)),"Weighted31":[17,18,19,21],
         "IdentityA31":[20,22],"IdentityB31":[23],"IdentityC31":[24]}
def name(i):
    return "shape"+str(i).zfill(2)
def neg(i):
    return "exclude"+str(i).zfill(2)
def product(m):
    return "*".join("w "+str(i) for i in m) or "1"
def both(m):
    require(len(m)>0,"positive term")
    part=f"(hw {m[0]})"
    for i in m[1:]:part=f"(strict_times {part} (hw {i}))"
    return part
def positivity(d):
    out=[]
    for small,tail in matching(d):
        a=both(small)+".1" if small else "(show (0:ℝ)<1 from zero_lt_one)"
        out.append(a if tail is None else f"(strict_factor {a} {both(tail)}.2)")
    value=out[-1]
    for h in out[-2::-1]:value=f"(add_pos {h} {value})"
    return value
def lin(cert):
    byrow={}
    for (k,m),v in sorted(cert.items()):
        a=product(m)
        val=str(abs(v)) if not m else a if abs(v)==1 else str(abs(v))+"*"+a
        byrow[k]=byrow.get(k,"")+("+" if v>0 else "-")+val
    return " +\n      ".join("("+v.lstrip("+")+")*e"+str(k) for k,v in byrow.items())
def lemma(i,entry):
    pat,cert,den=entry
    result=f"def {name(i)} : Pattern := "+json.dumps(pat,separators=(',',':'))+"\n\n"
    result+=f"theorem {neg(i)} : Impossible {name(i)} := "
    if i==0:
        require(pat==[((0,),(1,)),((0,2),(1,3))],"sample")
        return result+"sample\n"
    result+="by\n  intro w "+("_" if den else "hw")+" h\n"
    result+="  simp only ["+name(i)+",holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,\n"
    result+="    List.prod_nil,List.sum_nil,mul_one,add_zero] at h\n"
    result+="  obtain ⟨"+",".join("e"+str(k) for k in range(len(pat)))+",_⟩:=h\n"
    if den:
        result+=f"  have absurdity : ({den}:ℝ)=0:=by\n    linear_combination "+lin(cert)+"\n"
        result+=f"  exact (by norm_num : ({den}:ℝ)≠0) absurdity\n"
    else:
        result+="  have pos:="+positivity(expand(pat,cert))+"\n  apply pos.ne'\n  linear_combination "+lin(cert)+"\n"
    return result
def modules(seq):
    end="\nend Green28R31\n"
    for file,idx in BATCHES.items():
        text="import Words31\n\nnamespace Green28R31\nset_option maxRecDepth 4096\n"
        text+="set_option maxHeartbeats 4000000\n\n"
        yield file,(text+"\n".join(lemma(i,seq[i]) for i in idx)+end).encode()
    text="".join("import "+n+"\n" for n in BATCHES)
    text+="\nnamespace Green28R31\n\ndef catalog : List Pattern :=\n  ["+",".join(name(i) for i in range(len(seq)))+"]\n\n"
    text+="theorem catalog_closed {p : Pattern} (hp : p∈catalog) : Impossible p := by\n"
    text+="  simp only [catalog,List.mem_cons,List.not_mem_nil,or_false] at hp\n"
    text+="  rcases hp with "+"|".join("rfl" for _ in seq)+"\n"
    text+="".join("  · exact "+neg(i)+"\n" for i in range(len(seq)))
    yield "Catalog31",(text+end).encode()
def make():
    seq,data=build()
    require(len(seq)==25 and sorted(sum(BATCHES.values(),[]))==list(range(25)),"catalogue")
    files={"lean/"+m+".lean":s for m,s in modules(seq)}
    files["evidence/patterns.json"]=(json.dumps(data,sort_keys=True,separators=(",",":"))+"\n").encode()
    return files
if __name__=="__main__":
    for n,s in make().items():
        (ROOT/n).write_bytes(s)
        print(n,len(s))
