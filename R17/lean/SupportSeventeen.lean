import Case03x04K17
import Case03x05K17
import Case03x06K17
import Case03x07K17
import Case03x08K17
import Case03x09K17
import Case03x10K17
import Case03x11K17
import Case03x12K17
import Case04x04K17
import Case04x05K17
import Case04x06K17
import Case04x07K17
import Case04x08K17
import Case04x09K17
import Case04x10K17
import Case04x11K17
import Case05x05K17
import Case05x06K17
import Case05x07K17
import Case05x08K17
import Case05x09K17
import Case06x06K17
import Case06x07K17
import FoldGrid
import SupportSixteen

open Green28 Green28R03 Green28R06 Green28R16 Polynomial
namespace Green28R17

theorem seventeen_sizes {r c s : Nat} (G : Grid r c s) (order : r≤c) (cap : s≤17)
    (folded : c+2*r≤s+2) : False := by
  have low:=G.minRows
  have dims:=G.three_extra
  rcases (show r=3 ∨ r=4 ∨ r=5 ∨ r=6 by omega) with h|h|h|h
  · subst r
    rcases (show c=3 ∨ c=4 ∨ c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 ∨ c=12 by omega) with h|h|h|h|h|h|h|h|h|h
    · subst c
      exact three_by_three G
    · subst c
      exact Case03x04K17.closed G cap
    · subst c
      exact Case03x05K17.closed G cap
    · subst c
      exact Case03x06K17.closed G cap
    · subst c
      exact Case03x07K17.closed G cap
    · subst c
      exact Case03x08K17.closed G cap
    · subst c
      exact Case03x09K17.closed G cap
    · subst c
      exact Case03x10K17.closed G cap
    · subst c
      exact Case03x11K17.closed G cap
    · subst c
      exact Case03x12K17.closed G cap
  · subst r
    rcases (show c=4 ∨ c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 by omega) with h|h|h|h|h|h|h|h
    · subst c
      exact Case04x04K17.closed G cap
    · subst c
      exact Case04x05K17.closed G cap
    · subst c
      exact Case04x06K17.closed G cap
    · subst c
      exact Case04x07K17.closed G cap
    · subst c
      exact Case04x08K17.closed G cap
    · subst c
      exact Case04x09K17.closed G cap
    · subst c
      exact Case04x10K17.closed G cap
    · subst c
      exact Case04x11K17.closed G cap
  · subst r
    rcases (show c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 by omega) with h|h|h|h|h
    · subst c
      exact Case05x05K17.closed G cap
    · subst c
      exact Case05x06K17.closed G cap
    · subst c
      exact Case05x07K17.closed G cap
    · subst c
      exact Case05x08K17.closed G cap
    · subst c
      exact Case05x09K17.closed G cap
  · subst r
    rcases (show c=6 ∨ c=7 by omega) with h|h
    · subst c
      exact Case06x06K17.closed G cap
    · subst c
      exact Case06x07K17.closed G cap

/-- All real binary products supported on at most seventeen powers are fair. -/
theorem fair_of_support_card_le_seventeen (F : Poly) (bits : Binary F) (cap : F.support.card≤17) : Fair F := by
  by_cases prior : F.support.card≤16
  · exact fair_of_support_card_le_sixteen F bits prior
  exact fair_from_folded_sizes 17 (fun G rc size folded=>seventeen_sizes G rc size folded) F bits cap

end Green28R17
