"""Generate the 34 new finite cases from the fixed R02 archive and the R06 transcriber."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
from zipfile import ZipFile

from words import ActualWord, contraction, identification, identity

ROOT=Path(__file__).resolve().parents[1]
DIGEST="26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4"
TOTALS={22:(11,3653,6),23:(11,4359,6),24:(12,4902,22)}


def write(path,data):
    path.parent.mkdir(exist_ok=True,parents=True)
    path.write_text(data,encoding="utf8",newline="\n")


def word_source(m,n,words,certificates,old,encoding):
    label=f"{m:02}x{n:02}"
    src=["import R07Identity","noncomputable section\nopen Polynomial Green28 Green28R03 Green28R06",
         "namespace Green28R07"]
    details=[]
    for i,word in enumerate(words):
        ds=contraction(word)
        if ds:
            proof=old.leaf_theorem(m,n,i,word,ds)
            record={"method":"two diagonals","degrees":list(ds)}
        else:
            actual=ActualWord(m,n,i,word,old)
            proof,record=identification(actual,i) if (m,n)==(5,19) else identity(actual,certificates,encoding)
        src.append(proof)
        details.append({"index":i,"words":word,**record})
    src.append(f"def profiles{label} : List Profile :=\n  "+old.list_of(old.profile(w) for w in words))
    split=" | ".join(["rfl"]*len(words))
    src.append(f"theorem excludes{label} {{A B : Poly}} (c : Normalized A B)\n"
               f"    (da : A.natDegree={m}) (db : B.natDegree={n}) :\n"
               f"    ∀ w∈profiles{label}, ¬(Matches A w.1 ∧ Matches B w.2) := by\n  intro w hw\n"
               f"  simp only [profiles{label}, List.mem_cons, List.not_mem_nil, or_false] at hw\n"
               f"  rcases hw with {split}\n"+"\n".join(f"  · exact leaf{label}_{i} c da db" for i in range(len(words))))
    return "\n\n".join(src+["end Green28R07\n"]),details


def solved(label,profiles,indent):
    if not profiles:
        return [indent+"exact solves_empty Pair"+label+".covered"]
    return [indent+"intro A B c da db",
            indent+f"exact normalized_fair_pair c da db profiles{label} (excludes{label} c da db) Pair{label}.covered"]


def by_total(total,rows):
    names=["import Final"]
    if total==22:
        names.append("import R07Pilot")
    for row in rows:
        label=row["module"][4:]
        names.append("import "+row["module"])
        if row["profiles"]:
            names.append("import Words"+label)
    body=[*names,"","open Green28R06","namespace Green28R07","",
          f"theorem total_{total} (m n : Nat) (pos : 0<m) (le : m≤n) (size : m+n={total}) : Solves m n := by",
          "  have cases_m : "+" ∨ ".join(f"m={r['m']}" for r in rows)+" := by omega",
          "  rcases cases_m with "+" | ".join(["rfl"]*len(rows))]
    for row in rows:
        label=row["module"][4:]
        body += [f"  · have value : n={row['n']} := by omega","    subst n"]
        body += ["    exact pilot_seven_fifteen"] if label=="07x15" else solved(label,row["profiles"],"    ")
    return "\n".join(body+["","end Green28R07",""])


def generate(release,out):
    from collections import Counter
    sys.path.insert(0,str(release/"R06/scripts"))
    sys.path.insert(0,str(release/"R02/repro"))
    import resolution_proofs as rup
    import leaf_proofs as old
    import finite_encoding as encoding
    archive=release/"R02/evidence/finite32-certificates.zip"
    if sha256(archive.read_bytes()).hexdigest()!=DIGEST:
        raise ValueError("Wrong certificate package")
    out.mkdir(parents=True,exist_ok=True)
    all_rows=[]
    with ZipFile(archive) as z:
        certificates=json.loads(z.read("algebra.json"))
        for total in TOTALS:
            current=[]
            for m in range(1,total//2+1):
                n=total-m
                row=rup.emit(release,z,m,n,out)
                pair=out/(row["module"]+".lean")
                code=pair.read_text("utf8")
                # The ordered RUP terms and decoder equality are the R06 transcriber's output.
                code=code.replace("namespace Green28R06.Pair","open Green28R06\n\nnamespace Green28R07.Pair")
                code=code.replace("end Green28R06.Pair","end Green28R07.Pair")
                privates=re.findall(r"^private theorem (h\d+)\b",code,re.M)
                extra="\n".join("#print axioms "+name for name in privates)
                code=code.replace("#print axioms covered",extra+"\n#print axioms unsat\n#print axioms decoded\n#print axioms covered")
                write(pair,code)
                stem=f"{m:02}-{n:02}"
                words=json.loads(z.read(stem+".json"))
                row["lrat_sha256"]=sha256(z.read(stem+".lrat")).hexdigest()
                row["source_sha256"]=sha256(pair.read_bytes()).hexdigest()
                row["private_theorems"]=len(privates)
                row["leaves"]=[]
                if words:
                    src,row["leaves"]=word_source(m,n,words,certificates,old,encoding)
                    write(out/("Words"+row["module"][4:]+".lean"),src)
                row["total"]=total
                current.append(row)
            check=(len(current),sum(r["rup_additions"] for r in current),sum(r["profiles"] for r in current))
            if check!=TOTALS[total]:
                raise ValueError((total,check))
            write(out/f"Total{total}.lean",by_total(total,current))
            all_rows.extend(current)
    methods=Counter(leaf["method"] for r in all_rows for leaf in r["leaves"])
    if methods!={"two diagonals":26,"four diagonals":2,"level-0 rational identity":6}:
        raise ValueError(methods)
    return all_rows


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--release",type=Path,default=ROOT/"release/candidate")
    ap.add_argument("--out",type=Path,default=ROOT/"generated")
    ap.add_argument("--inventory",type=Path,default=ROOT/"logs/degree-pairs.json")
    args=ap.parse_args()
    rows=generate(args.release.resolve(),args.out)
    write(args.inventory,json.dumps(rows,indent=2)+"\n")
    print(f"{len(rows)} new degree pairs; {sum(r['rup_additions'] for r in rows)} RUP steps")
