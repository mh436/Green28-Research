"""Translate true rows into compressed obstructions and produce proofs, adapted from R31."""
import json
from collections import Counter
from rows import (ROOT, E, require, real_rows, certified, occurrence, make_pattern, check_link, expand, matching)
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

def previous():
    doc=json.loads((E/"R31-index.json").read_bytes())
    require(len(doc["patterns"])==25,"previous catalogue size")
    ref={(z["s"],z["i"]):z for z in doc["links"]}
    out=[]
    for s in range(20,24):
        groups=json.loads((E/f"prior{s}.json").read_bytes())
        sizes={(r,c) for r in range(4,11) for c in range(r,24)
               if 2*r+c<=s+2 and r+c>=(11 if s==20 else 12)}
        require(sizes<={(r,c)for r,c,_ in groups},"previous size coverage")
        i=count=live=0
        for r,c,tables in groups:
            for t in tables:
                link=ref[s,i]
                i+=1
                require(len(t["X"])==r and len(t["Y"])==c and len(t["sums"])==s,"prior table")
                check_link(real_rows(t),t,doc["patterns"][link["pattern"]],
                           dict(enumerate(link["letters"])),link["ranks"])
                if (r,c) in sizes and min(t["unitsX"].count(0),t["unitsY"].count(0))>=2:
                    count+=1
        out.append(dict(s=s,shapes=len(sizes),total=i,needed=count))
    return doc["patterns"],out

def build():
    prior,legacy=previous()
    short=[(pat,None,None) for pat in prior]
    facts=[]
    skipped=[]
    kinds=Counter()
    for s in (24,25):
        for i,z in enumerate(json.loads((ROOT/"external"/f"proof{s}.json").read_bytes())):
            t=z["table"]
            require(len(t["sums"])==s,"size")
            rows=real_rows(t)
            w=z["formula"]
            cert,target=certified(t,rows,None if "mirror"in w else w,w)
            kinds[z["kind"]]+=1
            skip=min(t["unitsX"].count(0),t["unitsY"].count(0))==1
            require(z["already_r29"]==skip,"wrong single tag")
            if skip:
                skipped.append([s,i])
            else:
                facts.append((s,i,t,rows,cert,target))
    links=[]
    for s,i,t,rows,cert,target in sorted(facts,key=lambda o:(len({k for k,m in o[4]}),len(o[4]),o[0],o[1])):
        for j,(pat,_,_) in enumerate(short):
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
        links.append(dict(s=s,i=i,pattern=j,ranks=indices,letters=[sub[k] for k in range(len(sub))]))
    require(len(facts)==642 and len(skipped)==36 and len(short)==58,"inventory")
    return short,dict(legacy=legacy,initial_kinds=dict(kinds),skipped=skipped,dropped_cell_checks=len(facts)+len(skipped),
            patterns=[pat for pat,_,_ in short],links=sorted(links,key=lambda z:(z["s"],z["i"])))

BATCHES={"Simple37":range(25,39),"Medium37":range(39,45),"StageA37":[45,46,47],
         "StageB37":[48,49,50],"StageC37":[51,53],"StageD37":[54,55],
         "LargeA37":[52],"LargeB37":[56],"LargeC37":[57]}

def generate():
    seq,data=build()
    indices=sorted(i for group in BATCHES.values() for i in group)
    require(indices==list(range(25,len(seq))),"batch ranges")
    files={}
    end="\nend Green28R37\n"
    for file,idx in BATCHES.items():
        text="import Words31\n\nopen Green28R31\nnamespace Green28R37\nset_option maxRecDepth 8192\n"
        text+="set_option maxHeartbeats 12000000\n\n"
        files["lean/"+file+".lean"]=(text+"\n".join(lemma(i,seq[i]) for i in idx)+end).encode()
    text="import Catalog31\n"+"".join("import "+n+"\n" for n in BATCHES)
    text+="\nopen Green28R31\nnamespace Green28R37\n\ndef extra : List Pattern :=\n  ["+",".join(name(i) for i in indices)+"]\n\n"
    text+="theorem extra_closed {p : Pattern} (hp : p∈extra) : Impossible p := by\n"
    text+="  simp only [extra,List.mem_cons,List.not_mem_nil,or_false] at hp\n"
    text+="  rcases hp with "+"|".join("rfl" for _ in indices)+"\n"
    text+="".join("  · exact "+neg(i)+"\n" for i in indices)
    files["lean/Catalog37.lean"]=(text+end).encode()
    files["evidence/links.json"]=(json.dumps(data,sort_keys=True,separators=(",",":"))+"\n").encode()
    return files

if __name__=="__main__":
    for n,s in generate().items():
        f=ROOT/n
        if f.is_file():require(f.read_bytes()==s,"existing generated input differs "+n)
        else:f.write_bytes(s)
        print(n,len(s))
