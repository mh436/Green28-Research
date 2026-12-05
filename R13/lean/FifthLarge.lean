import FiveEnd
import LargeOffsets
import OffsetOne
import OffsetTwo
import FifthCentral

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R09

namespace Green28R13
variable {A B : Poly} {g a u z p : Nat}

/-- All 21 ordered covers, including missing coefficients at either edge. -/
theorem fifth_with_ends (e : Ends A B g a u z) : Binary B := by
  by_cases large : 3≤a
  · exact large_offsets e large
  have w := e.widths
  rcases (show a=0 ∨ a=1 ∨ a=2 by omega) with rfl | rfl | rfl
  · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 ∨ u=5 by omega) with rfl | rfl | rfl | rfl | rfl | rfl
    · have eq : z=5 := by omega
      subst z
      exact equal_zero_five e
    · have eq : z=4 := by omega
      subst z
      exact (bit_reflect B _).1 (equal_four_one e.flip)
    · have eq : z=3 := by omega
      subst z
      exact equal_two_three e
    · have eq : z=2 := by omega
      subst z
      exact (bit_reflect B _).1 (equal_two_three e.flip)
    · have eq : z=1 := by omega
      subst z
      exact equal_four_one e
    · have eq : z=0 := by omega
      subst z
      exact (bit_reflect B _).1 (equal_zero_five e.flip)
  · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl | rfl | rfl
    · have eq : z=4 := by omega
      subst z
      exact (bit_reflect B _).1 (one_quartic e.flip)
    · have eq : z=3 := by omega
      subst z
      exact (bit_reflect B _).1 (one_cubic e.flip)
    · have eq : z=2 := by omega
      subst z
      exact one_balanced e
    · have eq : z=1 := by omega
      subst z
      exact one_cubic e
    · have eq : z=0 := by omega
      subst z
      exact one_quartic e
  · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl | rfl
    · have eq : z=3 := by omega
      subst z
      exact (bit_reflect B _).1 (two_cubic e.flip)
    · have eq : z=2 := by omega
      subst z
      exact (bit_reflect B _).1 (two_quadratic e.flip)
    · have eq : z=1 := by omega
      subst z
      exact two_quadratic e
    · have eq : z=0 := by omega
      subst z
      exact two_cubic e

/-- Every actual fifth-layer crossing with deficit at least the gap has
two binary real factors. No finite-degree or fairness input is required. -/
theorem fifth_large_deficit (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (large : g≤p) : Binary A ∧ Binary B := by
  obtain ⟨s,q,f⟩ := c.bands cross
  have budget := f.budget
  have frame : BandFrame A B g 5 (g+(p-g)) := by rwa [show g+(p-g)=p by omega]
  have e : Ends A B g (p-g) q (g+5-(p+q)) := ⟨frame,hg,by omega,f.bBand⟩
  have bb := fifth_with_ends e
  exact ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf,bb⟩

/-- Combined necessary conditions on any remaining nonbinary actual crossing. -/
theorem fifth_remaining (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (fail : ¬(Binary A ∧ Binary B)) :
    p<g ∧ actualWidth A (2*g+5)<g ∧ actualWidth A.reverse (2*g+5)<g ∧
    ∀ j, B.coeff j≠0 → j≤actualWidth A (2*g+5) ∨ B.natDegree-j≤actualWidth A.reverse (2*g+5) := by
  refine ⟨?_,Green28R12.fifth_remaining_support c cross hg fail⟩
  by_contra! large
  exact fail (fifth_large_deficit c cross hg large)

end Green28R13
