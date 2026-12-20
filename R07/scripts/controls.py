"""Negative controls for one actual cube identity and a missing profile blocker."""
from zipfile import ZipFile
import re
import subprocess


def check(lean, env, work, generated):
    word=(generated/"Words08x16.lean").read_text("utf8")
    word=word[:word.index("theorem leaf08x16_1")].replace("theorem leaf08x16_0","theorem wrong_weight")
    before,sep,after=word.partition("(positive := (1 : ℝ) *")
    if not sep:
        raise ValueError("Expected the archived first positive weight")
    # Preserve a correct strict-positivity proof under the new weight. Only the ring identity fails.
    changed=before+"(positive := (2 : ℝ) *"+after.replace("(0:ℝ)<1", "(0:ℝ)<2",1)+"\nend Green28R07\n"
    missing=("import Pair07x15\nopen Green28R06\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n"
             "example : (numeric Green28R07.Pair07x15.data).relabel (decode 7 15) = specification 7 15 [] := by rfl\n")
    cases=[("8x16 word 0, first positive weight doubled",changed,"unsolved goals"),
           ("7x15, all four profile-blocking clauses omitted",missing,"rfl")]
    record=[]
    for name,source,diagnostic in cases:
        proc=subprocess.run([str(lean),"--stdin"],input=source,cwd=work,env=env,encoding="utf8",
                            stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
        if not proc.returncode or diagnostic not in proc.stdout or proc.stdout.count("error:")!=1:
            raise ValueError(name+"\n"+proc.stdout[-3000:])
        error=next(line for line in proc.stdout.splitlines() if "error:" in line)
        record.append(name+"\n"+error)
    return "\n\n".join(record)+"\n"


def compare_trace(bundle, generated, rows):
    """Check order, IDs, signed conclusions and every antecedent against the original text."""
    records=[]
    header=re.compile(r"^private theorem h(\d+) .*? : Deny p \[([^\]]*)\] := by\n",re.M)
    with ZipFile(bundle) as archive:
        for row in rows:
            stem=f"{row['m']:02}-{row['n']:02}"
            text=(generated/(row["module"]+".lean")).read_text("utf8").split("theorem unsat :",1)[0]
            starts=list(header.finditer(text))
            original=[s.split() for s in archive.read(stem+".lrat").decode("ascii").splitlines()
                      if s.split()[1]!="d"]
            links=0
            for k,(start,fields) in enumerate(zip(starts,original,strict=True)):
                stop=starts[k+1].start() if k+1<len(starts) else len(text)
                hints=re.findall(r"\bh(\d+) hm\b",text[start.end():stop])
                split=fields.index("0",1)
                conclusion=start.group(2).split(",") if start.group(2) else []
                if (start.group(1),conclusion,hints)!=(fields[0],fields[1:split],fields[split+1:-1]):
                    raise ValueError(("Transcription differs",stem,fields[0]))
                links+=len(hints)
            if len(original)!=row["rup_additions"]:
                raise ValueError("Wrong number of original additions")
            records.append({"m":row["m"],"n":row["n"],"ordered_additions":len(starts),"ordered_hint_references":links})
    return records
