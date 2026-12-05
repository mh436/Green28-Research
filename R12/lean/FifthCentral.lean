import CentralGeometry
import CentralRoster
import FifthWide

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R09 Green28R11

namespace Green28R12
open private ends_positive reverse_member from BandPacking

variable {A B : Poly} {g p : Nat}

/-- A single occupied central site forces every nonzero convolution diagonal
to consist of just one positive ordered pair, for every g ≥ 6. -/
theorem fifth_central_single_sums (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (central : ∃ j, 0<B.coeff j ∧ actualWidth A (2*g+5)<j ∧
      actualWidth A.reverse (2*g+5)<B.natDegree-j) : SingleSums A B := by
  obtain ⟨j,pos,left,right⟩ := central
  obtain ⟨s,q,f⟩ := c.bands cross
  obtain ⟨sr,r,v⟩ := c.reflected.bands (c.reflected_crossing cross)
  rw [geometry_width f (by omega)] at left
  rw [geometry_width v (by omega)] at right
  have nz := ne_of_gt pos
  have jb := le_natDegree_of_ne_zero nz
  have db := c.db
  have front := f.bBand j nz
  have back := v.bBand _ (reverse_member B nz)
  let u := j-g
  have idx : j=g+u := by dsimp [u]; omega
  have qu : q≤u := by omega
  have room : u+p+r≤5 := by omega
  exact geometry_single_sums c f v hg qu room (idx ▸ nz)
    (certified_all p q r u qu room (ends_positive c f (by decide)) (ends_positive c.reflected v (by decide)))

theorem fifth_central (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (central : ∃ j, 0<B.coeff j ∧ actualWidth A (2*g+5)<j ∧
      actualWidth A.reverse (2*g+5)<B.natDegree-j) : Binary A ∧ Binary B :=
  binary_of_single_sums ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩ (fifth_central_single_sums c cross hg central)

/-- Combine the R11 and R12 results. The conclusion imposes no bound p < g. -/
theorem fifth_remaining_support (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (fail : ¬(Binary A ∧ Binary B)) :
    actualWidth A (2*g+5)<g ∧ actualWidth A.reverse (2*g+5)<g ∧
    ∀ j, B.coeff j≠0 → j≤actualWidth A (2*g+5) ∨ B.natDegree-j≤actualWidth A.reverse (2*g+5) := by
  constructor
  · by_contra! wide
    exact fail (fifth_wide_either c cross hg (Or.inl wide))
  constructor
  · by_contra! wide
    exact fail (fifth_wide_either c cross hg (Or.inr wide))
  intro j nz
  by_contra! central
  exact fail (fifth_central c cross hg ⟨j,lt_of_le_of_ne (c.hb j) nz.symm,central.1,central.2⟩)

end Green28R12
