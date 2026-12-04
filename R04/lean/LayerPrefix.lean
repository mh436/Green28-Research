import LayerCorners

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04
variable {A B : Poly} {h p s q : ℕ}

/-- All coefficients in the lower band of the shorter factor. -/
theorem layer_low_band (c : LayerFrame A B h p) (hh : 2≤h) (hp : 0<p)
    (g : LayerBands A B h p s q) (front : Fair (cut (A*B) (·≤h+2))) :
    ∀ j, j≤q → Bit (B.coeff j) := by
  by_cases qz : q=0
  · intro j hj
    exact Or.inr ((show j=0 by omega) ▸ c.b0)
  by_cases bigP : h≤p
  · exact layer_large_p c hh bigP (by omega) g
  by_cases bigQ : h≤q
  · have lo := layer_large_q c hh hp (by omega) bigQ g
    intro j jq
    simpa only [coeff_cut,if_pos jq] using lo j
  have budget := g.budget
  have pure (m : ℕ) (am : m<h+p) (bm : m<h+q) (enough : p+q≤m) :
      cut (A*B) (·≤m)=cut A (·≤p)*cut B (·≤q) := by
    apply cut_mul
    intro i j ai bj
    have aBand := g.aBand i ai
    have bBand := g.bBand j bj
    constructor <;> intro z <;> omega
  have lo : Binary (cut B (·≤q)) := by
    by_cases wide : 3≤p ∧ 3≤q
    · exact layer_prefix_from_cut c q (h+2) (pure _ (by omega) (by omega) budget)
        (Or.inl front)
    · exact layer_prefix_from_cut c q (p+q) (pure _ (by omega) (by omega) le_rfl)
        (Or.inr (by omega))
  intro j hj
  simpa only [coeff_cut,if_pos hj] using lo j

theorem layer_indices (c : LayerFrame A B h p) (hh : 2≤h) (hp : 0<p)
    (cross : LayerCrossing A B h) (front : Fair (cut (A*B) (·≤h+2))) :
    ∀ j, j<h → Bit (B.coeff j) := by
  obtain ⟨s,q,g⟩ := c.bands cross
  intro j hj
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  · have band := g.bBand j zero
    exact layer_low_band c hh hp g front j (by omega)

/-- The first central index when the two short end intervals do not already cover B. -/
theorem layer_center (c : LayerFrame A B h p) (hh : 2≤h) (hp : 0<p) (ps : p≤2)
    (cross : LayerCrossing A B h) (front : Fair (cut (A*B) (·≤h+2))) : Bit (B.coeff h) := by
  obtain ⟨s,q,g⟩ := c.bands cross
  by_cases zero : B.coeff h=0
  · exact Or.inl zero
  rcases g.bBand h zero with low|high
  · exact layer_low_band c hh hp g front h low
  · have db := c.db
    have noH : A.coeff h=0 := by
      by_contra nz
      have side := g.aBand h nz
      have pTwo : p=2 := by omega
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree h h c.a0 c.bt nz zero
        (by omega)
      omega
    have value := coeff_single_pair A B 0 h (by
      intro u v eq au bv
      have bb := g.bBand v bv
      have ne : u≠h := fun e => au (e ▸ noH)
      omega)
    simpa only [value,c.a0,one_mul] using c.bf (0+h)

/-- Reflection covers the opposite end; for positive p only h and its reflection
    can be missed. -/
theorem LayerFrame.crossing_binary {A B : Poly} {h p : ℕ} (c : LayerFrame A B h p) (hh : 2≤h)
    (cross : LayerCrossing A B h) (front : Fair (cut (A*B) (·≤h+2)))
    (back : Fair (down (A*B) (4*h+2))) : Binary B := by
  by_cases pz : p=0
  · subst p
    obtain ⟨s,q,g⟩ := c.bands cross
    exact layer_zero_deficit c hh g
  have pos : 0<p := by omega
  have cr := c.reflected_crossing cross
  have fr := c.reflected_prefix_fair back
  intro j
  by_cases nz : B.coeff j=0
  · exact Or.inl nz
  have jb := le_natDegree_of_ne_zero nz
  have db := c.db
  by_cases lower : j<h
  · exact layer_indices c hh pos cross front j lower
  have reverseIndex (value : Bit (B.reverse.coeff (B.natDegree-j))) : Bit (B.coeff j) := by
    rwa [coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-j)=j by omega] at value
  by_cases high : B.natDegree-j<h
  · exact reverseIndex (layer_indices c.reflected hh pos cr fr _ high)
  have small : p≤2 := by omega
  by_cases atCenter : j=h
  · exact atCenter ▸ layer_center c hh pos small cross front
  · have atReverse : B.natDegree-j=h := by omega
    exact reverseIndex (atReverse ▸ layer_center c.reflected hh pos small cr fr)

end Green28R04
