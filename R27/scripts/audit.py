"""Generate the R27 type and transitive axiom queries."""
from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1]
HISTORY=[
    "Green28R16.reduce_normalized","Green28R16.gridOf","Green28R16.Grid.three_extra",
    "Green28R16.three_by_three","Green28R16.fair_of_support_card_le_sixteen",
    "Green28R17.unique_zero_card","Green28R17.Single.first_weight",
    "Green28R17.Single.last_weight","Green28R17.Single.least_unit_contact",
    "Green28R22.near_double","Green28R26.normalized_ten"]
SECTORS=["04-"+str(c).zfill(2) for c in range(7,13)]
def names():
    local=[n for path in sorted((ROOT/"lean").glob("*.lean")) if path.name!="AuditR27.lean"
           for n in re.findall(r"^(?:theorem|def|structure) (\w+)",path.read_text(encoding="utf8"),re.M)]
    return HISTORY+["Green28R16.Case"+c.replace("-","x")+"K18.closed" for c in SECTORS]+[
        "Green28R27."+("Fold." if n in ("overlap","folded_overlap","diameter_bound","normalized_diameter") else "")+n for n in local]
def content():
    return ("import Reduce18\nimport Twenty27\n\n"+
        "#print Green28R27.TailSize\n#print Green28R27.TailClosed\n"+
        "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR27.lean").write_bytes(content())
    print(len(names()),"queries including",len(HISTORY),"historical declarations")
