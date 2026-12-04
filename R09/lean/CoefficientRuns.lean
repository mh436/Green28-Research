import FourthLocal

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R06

namespace Green28R09
variable {A B : Poly}

/-- Division by a unit constant preserves binary prefixes in a nonnegative
    binary product. Saturation replaces an integrality calculation. -/
theorem binary_prefix_cofactor (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (a0 : A.coeff 0=1) {n : ℕ} (prefixA : ∀ i, i≤n → Bit (A.coeff i)) :
    ∀ j, j≤n → Bit (B.coeff j) := by
  intro j hj
  induction j using Nat.strong_induction_on with
  | h j ih =>
    by_cases absent : B.coeff j=0
    · exact Or.inl absent
    have only := coeff_single_pair A B 0 j (by
      intro u v sum au bv
      by_contra nz
      have u1 := (prefixA u (by omega)).resolve_left au
      have v1 := (ih v (by omega) (by omega)).resolve_left bv
      have clash := unit_pair_unique A B ha hb bits u v 0 j u1 v1 (a0 ▸ one_ne_zero) absent (by omega)
      omega)
    simpa only [only,a0,one_mul] using bits (0+j)

/-- If A is binary strictly above s, then B is binary at every index
    strictly less far from its leading term than s is from the leading term of A. -/
theorem binary_suffix_cofactor (c : Normalized A B) {s j : ℕ}
    (tailA : ∀ i, s<i → Bit (A.coeff i)) (rangeB : s+B.natDegree < A.natDegree+j) :
    Bit (B.coeff j) := by
  by_cases bound : j≤B.natDegree
  · have rev := Green28R08.normalized_reverse c
    have pre (i : ℕ) (hi : i≤B.natDegree-j) : Bit (A.reverse.coeff i) := by
      rw [coeff_reverse,revAt_le (by omega)]
      exact tailA _ (by omega)
    have out := binary_prefix_cofactor rev.ha rev.hb rev.bits rev.a0 pre _ le_rfl
    rwa [reflected_entry B bound] at out
  exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))

/-- A fractional linear coefficient followed by zeros forces every opposite
    coefficient up through the same position to be strictly between zero and one. -/
theorem linear_run_fraction (c : Normalized A B) {n : ℕ} (hn : 0<n)
    (fraction : ¬ Bit (A.coeff 1)) (holes : ∀ i, 2≤i → i≤n → A.coeff i=0) :
    ¬ Bit (B.coeff n) := by
  have nz : A.coeff 1≠0 := fun e => fraction (Or.inl e)
  have pos := lt_of_le_of_ne (c.ha 1) nz.symm
  have lt := lt_of_le_of_ne (c.ua 1) (fun e => fraction (Or.inr e))
  have occupied (i : ℕ) (hi : i≤n) : B.coeff i≠0 := by
    induction i with
    | zero => exact c.b0 ▸ one_ne_zero
    | succ i ih =>
      intro zero
      have prev := ih (by omega)
      have single := coeff_single_pair A B 1 i (by
        intro u v sum au bv
        by_cases uz : u=0
        · exact (bv ((show v=i+1 by omega) ▸ zero)).elim
        by_contra ne
        exact au (holes u (by omega) (by omega)))
      have positive := mul_pos pos (lt_of_le_of_ne (c.hb i) prev.symm)
      have strict : A.coeff 1 * B.coeff i < 1 := calc
        _ ≤ A.coeff 1 * 1 := mul_le_mul_of_nonneg_left (c.ub i) (c.ha 1)
        _ < 1 := by simpa using lt
      rcases c.bits (1+i) with z|o <;> rw [single] at * <;> linarith
  intro bit
  have unit := bit.resolve_left (occupied n le_rfl)
  have clash := unit_pair_unique A B c.ha c.hb c.bits 0 n 1 (n-1) c.a0 unit nz
    (occupied _ (by omega)) (by omega)
  omega

end Green28R09
