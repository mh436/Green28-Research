import GridControls
import CornerPacking
import Case03x04K16
import Case03x05K16
import Case03x06K16
import Case03x07K16
import Case03x08K16
import Case03x09K16
import Case03x10K16
import Case03x11K16
import Case03x12K16
import Case04x04K16
import Case04x05K16
import Case04x06K16
import Case04x07K16
import Case04x08K16
import Case04x09K16
import Case04x10K16
import Case04x11K16
import Case05x05K16
import Case05x06K16
import Case05x07K16
import Case05x08K16
import Case05x09K16
import Case05x10K16
import Case06x06K16
import Case06x07K16
import Case06x08K16
import Case06x09K16
import Case07x07K16
import Case07x08K16

open Green28
namespace Green28R16

/-- Fairness for arbitrary nonnegative real monic factorizations, bounded solely by output support. -/
theorem fair_of_support_card_le_sixteen (F : Poly) (bits : Binary F) (cap : F.support.card≤16) : Fair F := by
  apply fair_of_grids 16 _ F bits cap
  intro r c s rc hs G
  have hr := G.minRows
  have dim := G.two_extra
  have cap16 : s≤16 := by omega
  rcases (show r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 by omega) with h|h|h|h|h
  · subst r
    rcases (show c=3 ∨ c=4 ∨ c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 ∨ c=12 by omega) with h|h|h|h|h|h|h|h|h|h
    · subst c
      exact three_by_three G
    · subst c
      exact Case03x04K16.closed G cap16
    · subst c
      exact Case03x05K16.closed G cap16
    · subst c
      exact Case03x06K16.closed G cap16
    · subst c
      exact Case03x07K16.closed G cap16
    · subst c
      exact Case03x08K16.closed G cap16
    · subst c
      exact Case03x09K16.closed G cap16
    · subst c
      exact Case03x10K16.closed G cap16
    · subst c
      exact Case03x11K16.closed G cap16
    · subst c
      exact Case03x12K16.closed G cap16
  · subst r
    rcases (show c=4 ∨ c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 by omega) with h|h|h|h|h|h|h|h
    · subst c
      exact Case04x04K16.closed G cap16
    · subst c
      exact Case04x05K16.closed G cap16
    · subst c
      exact Case04x06K16.closed G cap16
    · subst c
      exact Case04x07K16.closed G cap16
    · subst c
      exact Case04x08K16.closed G cap16
    · subst c
      exact Case04x09K16.closed G cap16
    · subst c
      exact Case04x10K16.closed G cap16
    · subst c
      exact Case04x11K16.closed G cap16
  · subst r
    rcases (show c=5 ∨ c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 by omega) with h|h|h|h|h|h
    · subst c
      exact Case05x05K16.closed G cap16
    · subst c
      exact Case05x06K16.closed G cap16
    · subst c
      exact Case05x07K16.closed G cap16
    · subst c
      exact Case05x08K16.closed G cap16
    · subst c
      exact Case05x09K16.closed G cap16
    · subst c
      exact Case05x10K16.closed G cap16
  · subst r
    rcases (show c=6 ∨ c=7 ∨ c=8 ∨ c=9 by omega) with h|h|h|h
    · subst c
      exact Case06x06K16.closed G cap16
    · subst c
      exact Case06x07K16.closed G cap16
    · subst c
      exact Case06x08K16.closed G cap16
    · subst c
      exact Case06x09K16.closed G cap16
  · subst r
    rcases (show c=7 ∨ c=8 by omega) with h|h
    · subst c
      exact Case07x07K16.closed G cap16
    · subst c
      exact Case07x08K16.closed G cap16

end Green28R16
