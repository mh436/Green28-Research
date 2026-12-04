import FourthLayerSeed

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06

namespace Green28R08
variable {A B : Poly}

theorem normalized_reverse (c : Normalized A B) : Normalized A.reverse B.reverse := by
  refine ⟨monic_reflect_unit _ _ le_rfl c.a0, monic_reflect_unit _ _ le_rfl c.b0,
    fun i => (coeff_reverse A i).symm ▸ c.ha _, fun i => (coeff_reverse B i).symm ▸ c.hb _,
    ?_, ?_, ?_⟩
  · rw [← reverse_mul_of_domain]
    exact (bit_reflect _ _).2 c.bits
  · simpa only [coeff_zero_reverse] using c.ma.leadingCoeff
  · simpa only [coeff_zero_reverse] using c.mb.leadingCoeff

/-- A single low nonconstant position opposite a separated band of any width.
    No gap in the product or degree bound on the other factor is required. -/
theorem separated_linear_end_bit (c : Normalized A B) {z : ℕ} (sep : 2*z < B.natDegree)
    (band : ∀ j, B.coeff j ≠ 0 → j ≤ 1 ∨ B.natDegree ≤ j+z) : Bit (B.coeff 1) := by
  by_cases bit : Bit (B.coeff 1)
  · exact bit
  have nz : B.coeff 1 ≠ 0 := fun e => bit (Or.inl e)
  have pos := lt_of_le_of_ne (c.hb 1) nz.symm
  have frac := lt_of_le_of_ne (c.ub 1) (fun e => bit (Or.inr e))
  have occupied (i : ℕ) (hi : i ≤ z) : A.coeff i ≠ 0 := by
    induction i with
    | zero => exact c.a0 ▸ one_ne_zero
    | succ i ih =>
      intro absent
      have previous := ih (by omega)
      have single := coeff_single_pair A B i 1 (by
        intro u v sum au bv
        have loc := band v bv
        by_cases v0 : v=0
        · have eq : u=i+1 := by omega
          exact False.elim (au (eq ▸ absent))
        · omega)
      have positive := mul_pos (lt_of_le_of_ne (c.ha i) previous.symm) pos
      have upper : A.coeff i * B.coeff 1 < 1 := calc
        _ ≤ 1 * B.coeff 1 := mul_le_mul_of_nonneg_right (c.ua i) (c.hb 1)
        _ < 1 := by simpa using frac
      rcases c.bits (i+1) with f | f <;> rw [single] at f <;> linarith
  apply thin_ends_binary A B c.ma c.mb c.ha c.hb c.bits c.a0 c.b0 1 0 (by decide) _ 1
  intro j bj
  rcases band j bj with lo | hi
  · exact Or.inl lo
  right
  have bound := le_natDegree_of_ne_zero bj
  have uniq := unit_pair_unique A B c.ha c.hb c.bits 0 B.natDegree (B.natDegree-j) j
    c.a0 c.mb.coeff_natDegree (occupied _ (by omega)) bj (by omega)
  omega

private theorem quartic_first (c : Normalized A B) (deg : B.natDegree=4) : Bit (B.coeff 1) := by
  have mid : Bit (B.coeff 2) := by
    simpa [deg] using Green28ReviewR07.second_end_bit c (by omega)
  rcases mid with absent | unit
  · apply separated_linear_end_bit c (z:=1) (by omega)
    intro j bj
    have ne : j≠2 := fun e => bj (e ▸ absent)
    omega
  by_cases nz : B.coeff 1=0
  · exact Or.inl nz
  have hole : A.coeff 1=0 := by
    by_contra na
    have ex := unit_pair_unique A B c.ha c.hb c.bits 0 2 1 1 c.a0 unit na nz (by decide)
    omega
  have eq := coeff_single_pair A B 0 1 (by
    intro i j ij ai _
    have ne : i≠1 := fun e => ai (e ▸ hole)
    omega)
  simpa only [eq,c.a0,one_mul] using c.bits (0+1)

/-- Kernel proof of the known degree-at-most-four small-factor result. -/
theorem quartic_factor (c : Normalized A B) (small : B.natDegree ≤ 4) : Binary B := by
  by_cases cubic : B.natDegree≤3
  · exact Green28Review.cubic_factor A B c.ma c.mb c.ha c.hb c.bits c.a0 c.b0 cubic
  have deg : B.natDegree=4 := by omega
  have rdeg : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  have middle : Bit (B.coeff 2) := by
    simpa [deg] using Green28ReviewR07.second_end_bit c (by omega)
  have third := quartic_first (normalized_reverse c) (rdeg.trans deg)
  rw [coeff_reverse,revAt_le (by omega : 1≤B.natDegree),deg] at third
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  have bound := le_natDegree_of_ne_zero zero
  rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 by omega) with rfl | rfl | rfl | rfl | rfl
  · exact Or.inr c.b0
  · exact quartic_first c deg
  · exact middle
  · exact third
  · exact Or.inr (deg ▸ c.mb.coeff_natDegree)

theorem rectangle_prefix {g h p r t : ℕ} (c : BandFrame A B g h p) (I : ℕ → Prop)
    (small : t≤4) (eq : cut (A*B) I = cut A (·≤r)*cut B (·≤t)) : Binary (cut B (·≤t)) := by
  have bits := eq ▸ cut_bin (A*B) I c.bf
  obtain ⟨ma,mb⟩ := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
  exact quartic_factor ⟨ma,mb,cut_nn _ _ c.ha,cut_nn _ _ c.hb,bits,by simp [c.a0],by simp [c.b0]⟩
    ((prefix_deg B t).trans small)

end Green28R08
