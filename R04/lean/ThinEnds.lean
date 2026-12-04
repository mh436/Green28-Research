import SmallFactor

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

private theorem near_constant_binary (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1)
    (band : ∀ j, B.coeff j≠0 → j≤1 ∨ j=B.natDegree) : Binary B := by
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  by_cases atZero : j=0
  · exact Or.inr (atZero ▸ b0)
  by_cases atTop : j=B.natDegree
  · exact Or.inr (atTop ▸ mb.coeff_natDegree)
  have where_j := band j zero
  have j_one : j=1 := by omega
  subst j
  right
  by_contra notOne
  have boundsA := coeff_bound A B mb ha hb bf
  have boundsB := coeff_bound B A ma hb ha (by rwa [mul_comm B A])
  have positive : 0 < B.coeff 1 := lt_of_le_of_ne (hb 1) (Ne.symm zero)
  have fraction : B.coeff 1 < 1 := lt_of_le_of_ne (boundsB 1) notOne
  have low (i : ℕ) (before : i<B.natDegree) : A.coeff i≠0 := by
    induction i with
    | zero => exact a0 ▸ one_ne_zero
    | succ i ih =>
      intro absent
      have earlier := ih (by omega)
      have single := coeff_single_pair A B i 1 (by
        intro u v sum au bv
        have loc := band v bv
        by_cases v_zero : v=0
        · have eq : u=i+1 := by omega
          exact False.elim (au (eq ▸ absent))
        · omega)
      have pos := mul_pos (lt_of_le_of_ne (ha i) earlier.symm) positive
      have lt : A.coeff i * B.coeff 1 < 1 := calc
        _ ≤ 1 * B.coeff 1 := mul_le_mul_of_nonneg_right (boundsA i) (hb 1)
        _ < 1 := by simpa only [one_mul] using fraction
      rcases bf (i+1) with f | f <;> rw [single] at f <;> linarith
  have deg := le_natDegree_of_ne_zero zero
  have previous := low (B.natDegree-1) (by omega)
  have collision := unit_pair_unique A B ha hb bf 0 B.natDegree (B.natDegree-1) 1
    a0 mb.coeff_natDegree previous zero (by omega)
  omega

/-- Two end bands with total span at most one force the factor to be binary. -/
theorem thin_ends_binary (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (q z : ℕ) (width : q+z≤1)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) : Binary B := by
  by_cases tail : z=0
  · apply near_constant_binary A B ma mb ha hb bf a0 b0
    intro j bj
    have loc := band j bj
    have deg := le_natDegree_of_ne_zero bj
    omega
  have reversed : Binary (A.reverse*B.reverse) := by
    rw [← reverse_mul_of_domain]
    exact (bit_reflect _ _).2 bf
  have degRev := degree_reflect_unit B B.natDegree le_rfl b0
  apply (bit_reflect B B.natDegree).1
  apply near_constant_binary A.reverse B.reverse
    (monic_reflect_unit A A.natDegree le_rfl a0)
    (monic_reflect_unit B B.natDegree le_rfl b0)
    (fun i => (coeff_reverse A i).symm ▸ ha _)
    (fun i => (coeff_reverse B i).symm ▸ hb _) reversed
    (by simpa only [coeff_zero_reverse] using ma.leadingCoeff)
    (by simpa only [coeff_zero_reverse] using mb.leadingCoeff)
  intro j nz
  change B.reverse.natDegree=B.natDegree at degRev
  have bound := le_natDegree_of_ne_zero nz
  rw [degRev] at bound ⊢
  rw [coeff_reverse,revAt_le bound] at nz
  have loc := band _ nz
  omega

end Green28R04
