"""Write the cardinality case split using the symmetric and diameter-optimized inequalities."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
PAIRS=[(r,c) for r in range(3,7) for c in range(r,16-r) if c+2*r<=19]
def case(r,c):return f"Case{r:02}x{c:02}K17"
def content():
    head="\n".join("import "+case(r,c) for r,c in PAIRS if (r,c)!=(3,3))
    text=head+"""
import FoldGrid
import SupportSixteen

open Green28 Green28R03 Green28R06 Green28R16 Polynomial
namespace Green28R17

theorem seventeen_sizes {r c s : Nat} (G : Grid r c s) (order : r≤c) (cap : s≤17)
    (folded : c+2*r≤s+2) : False := by
  have low:=G.minRows
  have dims:=G.three_extra
  rcases (show r=3 ∨ r=4 ∨ r=5 ∨ r=6 by omega) with h|h|h|h
"""
    for r in range(3,7):
        cols=[c for a,c in PAIRS if a==r]
        text+="  · subst r\n    rcases (show "+" ∨ ".join("c="+str(c) for c in cols)+" by omega) with "+"|".join("h" for c in cols)+"\n"
        for c in cols:text+="    · subst c\n      exact "+("three_by_three G" if (r,c)==(3,3) else case(r,c)+".closed G cap")+"\n"
    return (text+"""
/-- All real binary products supported on at most seventeen powers are fair. -/
theorem fair_of_support_card_le_seventeen (F : Poly) (bits : Binary F) (cap : F.support.card≤17) : Fair F := by
  by_cases prior : F.support.card≤16
  · exact fair_of_support_card_le_sixteen F bits prior
  exact fair_from_folded_sizes 17 (fun G rc size folded=>seventeen_sizes G rc size folded) F bits cap

end Green28R17
""").encode()
if __name__=="__main__":(ROOT/"lean/SupportSeventeen.lean").write_bytes(content())
