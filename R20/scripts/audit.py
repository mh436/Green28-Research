"""Generate all explicit public R20 declaration queries plus the prior interfaces used in the proofs."""
import re
from check import ROOT

HISTORY = """Green28.Poly Green28.Binary Green28.Nonneg Green28R17.Single Green28R17.units
Green28R17.fracs Green28R17.weightValues Green28R17.split_lowest
Green28R18.three_value_quadratic Green28R18.cofactor_integer_pairs
Green28R19.three_spectrum_and_sides Green28R19.three_value_support""".split()

def sources():
    return sorted((p for p in (ROOT/"lean").glob("*.lean") if p.stem!="AuditR20"), key=lambda p:p.name.casefold())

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
    (ROOT/"lean/AuditR20.lean").write_bytes(content())
