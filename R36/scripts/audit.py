"""Generate R36 types, definitions and transitive axiom checks, including selected earlier bridges."""
import re
from check import ROOT,require

PROOFS = """Cancel36 Descent36 Split36 Recover36 Positive36 Integral36 Linear36
Matching36 Local36 Jump36 Mass36 Half36 Oriented36 Cubic36 Mirror36 Both36
Main36 Early36 Endpoint36 Eight36""".split()
HISTORY = """Green28R21.factor_integral Green28R32.degree_three
Green28R35.project Green28R35.rays Green28R35.stripZ Green28R35.powersFull
Green28R35.detect Green28R35.integralPart Green28R35.bitAt Green28R35.signs
Green28R35.strictDegree Green28R35.realCoordinates""".split()
DEFS = """Green28.Poly Green28.Nonneg Green28.Binary Green28R06.Normalized
Green28R29.strictPositions Green28R29.strictValues Green28R30.coeffSpan
Green28R30.coeffField Green28R32.Line Green28R32.Below""".split()
DEFS += ["Green28R35."+s for s in
         "Ends Boundary powers Top Form label track Z Ray".split()]
DEFS += ["Green28R36."+s for s in
         """RationalPoly Split IntegerPoly Large Jump mass Obstruction FactorData width
         NoRationalPart Mild Envelope word""".split()]


def group(modules):
    result = []
    for n in modules:
        code = (ROOT/"lean"/(n+".lean")).read_text(encoding="utf8")
        tail = re.findall(r"^theorem ([^\s(]+)",code,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",code)),"unindexed proof "+n)
        result.extend("Green28R36."+s for s in tail)
    require(len(result)==len(set(result)),"repeated proof")
    return result


def names():
    return group(PROOFS+["Prefix36"])


def content():
    return ("import Eight36\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
            "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+group(PROOFS))).encode()


def appendix():
    return ("import AuditR36\nimport Prefix36\n\n#print Green28R36.Cut\n"+
            "".join(f"#check {s}\n#print axioms {s}\n" for s in group(["Prefix36"]))).encode()


if __name__=="__main__":
    for key,source in [("AuditR36",content()),("AuditPrefix36",appendix())]:
        f=ROOT/"lean"/(key+".lean")
        if f.is_file():require(source==f.read_bytes(),"different audit input "+key)
        else:f.write_bytes(source)
    print(len(names()),"new and",len(HISTORY),"prior axiom queries")
