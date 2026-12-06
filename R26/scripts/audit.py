"""Generate all explicit public R26 declaration queries plus the prior interfaces used in the proofs."""
import re
from check import ROOT

HISTORY = [
    "Green28.Poly", "Green28.Nonneg", "Green28.Binary", "Green28R17.fracs", "Green28R17.units",
    "Green28R17.weightValues", "Green28R17.Single", "Green28R17.Single.least_unit_contact",
    "Green28R18.reverse_values", "Green28R21.unitMask", "Green28R21.normalize_single",
    "Green28R21.normalized_degree_ge_four", "Green28R22.side_exists", "Green28R22.quartic_cofactor",
    "Green28R22.quartic_trace_and_second", "Green28R22.short_quartic_shape", "Green28R22.quartic_last_small",
    "Green28R23.reciprocal_contact_hole", "Green28R23.third_band_unique", "Green28R23.single_fraction_quartic_gap",
    "Green28R24.InverseAt", "Green28R24.norm_flip_row", "Green28R24.first_departure",
    "Green28R24.Grid.witnesses", "Green28R24.grid_count_exact", "Green28R24.tag_bound",
    "Green28R24.quartic_minus_one", "Green28R24.short_quartic_three",
    "Green28R25.short_quartic_hole", "Green28R25.short_quartic_ten_of_hole",
    "Green28R25.normalized_three_columns", "Green28R25.single_fraction_three_columns"
]

PROJECTIONS = ["Green28R26.Reads." + name for name in
               ("toWindow", "au", "least", "pal", "deep")]

def sources():
    return sorted((p for p in (ROOT/"lean").glob("*.lean") if p.stem!="AuditR26"), key=lambda p:p.name.casefold())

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
    (ROOT/"lean/AuditR26.lean").write_bytes(content())
