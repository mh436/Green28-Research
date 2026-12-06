"""Generate all explicit public R25 declaration queries plus the prior interfaces used in the proofs."""
import re
from check import ROOT

HISTORY = [
    "Green28.Poly", "Green28.Nonneg", "Green28.Binary",
    "Green28R17.Single", "Green28R17.fracs", "Green28R17.units", "Green28R17.weightValues",
    "Green28R17.Single.least_unit_contact", "Green28R18.reverse_values",
    "Green28R21.unitMask", "Green28R21.normalize_single", "Green28R21.normalized_degree_ge_four",
    "Green28R21.opposite_zero", "Green28R22.Rep", "Green28R22.side_exists",
    "Green28R22.first_tower", "Green28R22.second_tower", "Green28R22.fractional_rep",
    "Green28R22.degrees_and_leads", "Green28R22.short_quartic_shape",
    "Green28R23.corrected_row", "Green28R23.short_quartic_gap",
    "Green28R24.short_quartic_three", "Green28R24.Grid.witnesses",
    "Green28R24.series_actual", "Green28R24.series_coeff", "Green28R24.polynomial_unique",
    "Green28R24.ternary_middle", "Green28R24.ternary_resonance", "Green28R24.three_column_spectrum",
    "Green28R24.single_fraction_spectrum_bound", "Green28R24.normalized_nine",
]

PROJECTIONS = ["Green28R25." + name for name in (
    "Window.S", "Window.ap", "Window.I", "Window.L", "Window.K", "Window.inv", "Window.mask",
    "Window.l0", "Window.flip", "Window.k0", "Trio.S", "Trio.mask", "Trio.dim", "Trio.rd",
    "Trio.late", "Trio.nonres", "Trio.Index.cap", "Trio.Index.entry", "Trio.Index.higher",
)]

def sources():
    return sorted((p for p in (ROOT/"lean").glob("*.lean") if p.stem!="AuditR25"), key=lambda p:p.name.casefold())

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
    (ROOT/"lean/AuditR25.lean").write_bytes(content())
