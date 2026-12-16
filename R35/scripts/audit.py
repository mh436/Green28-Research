"""Generate R35 types, definitions and transitive axiom checks, including selected earlier bridges."""
import re
from check import ROOT,require

PROOFS = """Ends35 Powers35 Project35 Rays35 Tags35 Columns35 Slope35 ReadBit35
Pure35 Filling35 Gap35 Turn35 Separation35 Base35 Offset35 Extra35 Main35
Secants35 IntegerGap35 Contacts35 Triple35 Visible35""".split()
HISTORY = """Green28R17.split_lowest Green28R21.factor_integral Green28R29.strict_eq
Green28R30.common_field Green28R30.field_le_stable Green28R30.power_eq_field
Green28R32.affine_line Green28R32.coordinate Green28R32.degree_three
Green28R32.degree_le_values Green28R32.span_shift Green28R32.right_rank""".split()
DEFS = """Green28.Poly Green28.Nonneg Green28.Binary Green28R06.Normalized
Green28R29.strictPositions Green28R29.strictValues Green28R30.coeffSpan
Green28R30.coeffField Green28R32.Line Green28R32.Below""".split()
DEFS += ["Green28R35."+s for s in
         "Ends Boundary powers Top Form label track Z Ray Tag levels gain Offset usable useful".split()]


def names():
    result = []
    for n in PROOFS:
        code = (ROOT/"lean"/(n+".lean")).read_text(encoding="utf8")
        tail = re.findall(r"^theorem ([^\s(]+)",code,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",code)),"unindexed proof "+n)
        result.extend("Green28R35."+s for s in tail)
    require(len(result)==len(set(result)),"repeated proof")
    return result


def content():
    return ("import Visible35\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
            "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()


if __name__=="__main__":
    (ROOT/"lean/AuditR35.lean").write_bytes(content())
    print(len(names()),"new and",len(HISTORY),"prior axiom queries")
