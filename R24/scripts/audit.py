"""Generate all explicit public R24 declaration queries plus the prior interfaces used in the proofs."""
import re
from check import ROOT

HISTORY = [
    "Green28.Poly", "Green28.Nonneg", "Green28.Binary",
    "Green28R17.Single", "Green28R17.fracs", "Green28R17.units", "Green28R17.weightValues",
    "Green28R17.Single.least_unit_contact", "Green28R21.normalize_single", "Green28R21.unitMask",
    "Green28R21.normalized_degree_ge_four", "Green28R21.single_fraction_trace_coefficients",
    "Green28R22.Rep", "Green28R22.rep_unique", "Green28R22.fractional_rep", "Green28R22.degrees_and_leads",
    "Green28R22.first_tower", "Green28R22.second_tower", "Green28R22.side_exists",
    "Green28R22.single_fraction_spectrum", "Green28R22.quartic_last_small",
    "Green28R23.reciprocal_contact_hole", "Green28R23.eight_fractional_values",
    "Green28R23.single_quartic_restrictions", "Green28R23.third_band_unique",
]

PROJECTIONS = ["Green28R24." + name for name in (
    "Columns.evals", "Columns.degree_eq", "Columns.top", "Columns.reps", "Columns.double",
    "Frame.inv", "Frame.band", "Grid.inv", "Grid.long", "TernaryRows.row"
)]

def sources():
    return sorted((p for p in (ROOT/"lean").glob("*.lean") if p.stem!="AuditR24"), key=lambda p:p.name.casefold())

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
                decl=re.match(r"^(?:@\[[^\]]+\]\s*)*(?:noncomputable )?(?:theorem|lemma|def|structure|inductive|abbrev) ([\w.']+)",line)
                if decl:
                    public.append(".".join([*scope,decl[1]]))
        if scope:
            raise ValueError(f"Unclosed namespace in {source.name}")
    if not public or len(public)!=len(set(public)):
        raise ValueError("Unexpected declaration inventory")
    return public+PROJECTIONS+HISTORY

def content():
    targets=names()
    commands=["import "+p.stem for p in sources()]+[""]
    commands.extend("#check "+n for n in targets)
    commands.append("")
    commands.extend("#print axioms "+n for n in targets)
    return ("\n".join(commands)+"\n").encode()

if __name__=="__main__":
    (ROOT/"lean/AuditR24.lean").write_bytes(content())
