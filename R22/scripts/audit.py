"""Generate all explicit public R22 declaration queries plus the prior interfaces used in the proofs."""
import re
from check import ROOT

HISTORY = """Green28.Poly Green28.Nonneg Green28.Binary Green28R17.Single Green28R17.fracs Green28R17.weightValues
Green28R17.Single.least_unit_contact Green28R21.normalize_single Green28R21.orient_single
Green28R21.normalized_masks Green28R21.zero_trace_early_impossible Green28R21.single_fraction_degree
Green28R21.single_fraction_trace_coefficients Green28R21.single_fraction_lt_half""".split()

def sources():
    return sorted((p for p in (ROOT/"lean").glob("*.lean") if p.stem!="AuditR22"), key=lambda p:p.name.casefold())

def names():
    public=[]
    for source in sources():
        scope=[]
        for line in source.read_text(encoding="utf8").splitlines():
            if line.startswith("namespace "):
                scope.append(line.split()[1])
            elif line.startswith("end ") and scope and line.split()[1]==scope[-1]:
                scope.pop()
            else:
                decl=re.match(r"^(?:noncomputable )?(?:theorem|lemma|def|structure|inductive|abbrev) ([\w.']+)",line)
                if decl:
                    public.append(".".join([*scope,decl[1]]))
        if scope:
            raise ValueError(f"Unclosed namespace in {source.name}")
    if not public or len(public)!=len(set(public)):
        raise ValueError("Unexpected declaration inventory")
    return public+HISTORY

def content():
    targets=names()
    commands=["import "+p.stem for p in sources()]+[""]
    commands.extend("#check "+n for n in targets)
    commands.append("")
    commands.extend("#print axioms "+n for n in targets)
    return ("\n".join(commands)+"\n").encode()

if __name__=="__main__":
    (ROOT/"lean/AuditR22.lean").write_bytes(content())
