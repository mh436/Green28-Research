import FourthLocal

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R06

namespace Green28R08
variable {A B : Poly} {g h p q z : ℕ}

/-- Reflection of a given cover, independent of the choice of an actual crossing. -/
theorem reverse_cover (degree : B.natDegree=g+q+z)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) :
    ∀ j, B.reverse.coeff j≠0 → j≤z ∨ g+z≤j := by
  intro j nz
  have bound := (le_natDegree_of_ne_zero nz).trans B.reverse_natDegree_le
  rw [coeff_reverse,revAt_le bound] at nz
  have loc := band _ nz
  omega

theorem join_binary_ends (degree : B.natDegree=g+q+z)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j)
    (low : ∀ j, j≤q → Bit (B.coeff j)) (high : Binary (cut B.reverse (·≤z))) : Binary B := by
  intro j
  by_cases absent : B.coeff j=0
  · exact Or.inl absent
  rcases band j absent with lo | hi
  · exact low j lo
  have last := le_natDegree_of_ne_zero absent
  have keep : B.natDegree-j≤z := by omega
  simpa only [coeff_cut,if_pos keep,reflected_entry B last] using high (B.natDegree-j)

theorem linear_prefix_bits (c : BandFrame A B g h p) (degree : B.natDegree=g+q+z)
    (sep : z<g) (small : q≤1) (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) :
    ∀ j, j≤q → Bit (B.coeff j) := by
  intro j hj
  rcases (show j=0 ∨ j=1 by omega) with rfl | rfl
  · exact Or.inr c.b0
  exact separated_linear_end_bit ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩ (z:=z) (by omega)
    (by intro i bi; have loc := band i bi; omega)

theorem first_A_band (c : BandFrame A B g h p) (i : ℕ) (ai : A.coeff i≠0) :
    i≤p ∨ g+p≤i := by
  have db := c.db
  have loc := c.incl i B.natDegree ai (c.bt ▸ one_ne_zero)
  omega

/-- At equal deficit a binary coefficient at the band interface isolates a
    complete prefix. The argument also allows a missing edge. -/
theorem equal_edge_prefix (c : BandFrame A B g 4 g) (hg : 5≤g) (small : q≤4)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) (edge : Bit (B.coeff (g+q))) :
    Binary (cut B (·≤q)) := by
  rcases edge with zero | unit
  · apply rectangle_prefix c (·≤g+q) small (r:=g)
    apply cut_mul
    intro i j ai bj
    have h := first_A_band c i ai
    have b := band j bj
    have ne : j≠g+q := fun e => bj (e ▸ zero)
    omega
  · apply rectangle_prefix c (·<g+q) small (r:=g)
    apply cut_mul
    intro i j ai bj
    have h := first_A_band c i ai
    have b := band j bj
    constructor
    · omega
    · rintro ⟨ig,jq⟩
      by_contra! ex
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 (g+q) i j c.a0 unit ai bj (by omega)
      omega

private theorem equal_small_side (c : BandFrame A B g 4 g) (hg : 5≤g) (small : q≤1)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary B := by
  let z := 4-q
  have deg : B.natDegree=g+q+z := by have := c.db; dsimp [z]; omega
  have low := linear_prefix_bits c deg (by dsimp [z]; omega) small band
  have edge : Bit (B.reverse.coeff (g+z)) := by
    rw [coeff_reverse,revAt_le (by omega),show B.natDegree-(g+z)=q by omega]
    exact low q le_rfl
  exact join_binary_ends deg band low (equal_edge_prefix c.reflected hg
    (by dsimp [z]; omega) (reverse_cover deg band) edge)

/-- All five width allocations and all holes at equal deficit. -/
theorem fourth_equal (c : BandFrame A B g 4 g) (hg : 5≤g) (small : q≤4)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary B := by
  by_cases narrow : q≤1
  · exact equal_small_side c hg narrow band
  by_cases balanced : q=2
  · subst q
    exact (Green28ReviewR07.fourth_balanced_ends c (by omega) band).2
  have deg : B.natDegree=g+q+(4-q) := by have := c.db; omega
  exact (bit_reflect B _).1 (equal_small_side c.reflected hg (by omega : 4-q≤1)
    (reverse_cover deg band))

end Green28R08
