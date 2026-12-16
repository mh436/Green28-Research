import Pairs37
import Nineteen33

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37

/-- Discrete R31 matching at sizes 20--23; nineteen is no longer a premise. -/
def Prior : Prop := ∀ s : ℕ, 20≤s → s≤23 → CoverAt s

/-- The new matching conditions refer to exactly 24 and 25 occupied sums. -/
def Extension : Prop := Covers 24 ∧ Covers 25

theorem through25 (old : Prior) (new : Extension) (F : Poly) (bits : Binary F)
    (cap : F.support.card≤25) : Fair F := by
  by_cases h : F.support.card≤19
  · exact Green28R33.fair_of_support_card_le_nineteen F bits h
  by_cases b : F.support.card≤23
  · exact fair_of_cover_at F bits b (old _ (by omega) b)
  apply fair_at F bits (by omega) cap
  rcases (show F.support.card=24 ∨ F.support.card=25 by omega) with e|e
  · rw [e];exact new.1
  rw [e];exact new.2

end Green28R37
