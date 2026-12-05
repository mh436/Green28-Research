import GridControls
import CornerPacking
import Case03x04K16
import Case03x05K16
import Case03x06K16
import Case04x04K16
import Case04x05K16

open Green28
namespace Green28R16

/-- Fairness for arbitrary nonnegative real monic factorizations, bounded solely by output support. -/
theorem fair_of_support_card_le_ten (F : Poly) (bits : Binary F) (cap : F.support.card≤10) : Fair F := by
  apply fair_of_grids 10 _ F bits cap
  intro r c s rc hs G
  have hr := G.minRows
  have dim := G.two_extra
  have cap16 : s≤16 := by omega
  rcases (show r=3 ∨ r=4 by omega) with h|h
  · subst r
    rcases (show c=3 ∨ c=4 ∨ c=5 ∨ c=6 by omega) with h|h|h|h
    · subst c
      exact three_by_three G
    · subst c
      exact Case03x04K16.closed G cap16
    · subst c
      exact Case03x05K16.closed G cap16
    · subst c
      exact Case03x06K16.closed G cap16
  · subst r
    rcases (show c=4 ∨ c=5 by omega) with h|h
    · subst c
      exact Case04x04K16.closed G cap16
    · subst c
      exact Case04x05K16.closed G cap16

end Green28R16
