import Green28.Fairness

noncomputable section
open Polynomial
namespace Green28

/-- Equal-degree block formulation. The two extra tests are taken directly
    on the first k+1 coefficients of V and the last k+1 coefficients of W. -/
theorem fair_two_blocks (V W : Poly) (d L k : ℕ) (hL : L+k = 2*d ∨ 2*d < L) (sep : 2*k < d)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1)
    (lv : Fair V) (low : Fair (cut V (· ≤ k))) (top : Fair (down W (d-k))) :
    Fair (V + X^L * W) := by
  let F := V + X^L * W
  have dl : d < L := by omega
  have below (n : ℕ) (hn : n < L) : F.coeff n = V.coeff n := by
    simp [F, coeff_X_pow_mul', Nat.not_le.mpr hn]
  have above (n : ℕ) (hn : L ≤ n) : F.coeff n = W.coeff (n-L) := by
    have vz : V.coeff n = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp [F, coeff_X_pow_mul', hn, vz]
  have nz : W ≠ 0 := by intro e; simp [e] at w0
  have highest : F.coeff (L+d) ≠ 0 := by
    rw [above _ (by omega), Nat.add_sub_cancel_left, ← dw, coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr nz
  have deg : F.natDegree = L+d := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ highest
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [above n (by omega)]
    apply coeff_eq_zero_of_natDegree_lt
    omega
  have cutlow (t : ℕ) (ht : t ≤ d) : cut F (· ≤ t) = cut V (· ≤ t) := by
    ext n
    by_cases h : n ≤ t
    · simp [h, below n (by omega)]
    · simp [h]
  have cutv : cut F (· ≤ d) = V := by
    rw [cutlow d le_rfl]
    ext n
    by_cases h : n ≤ d
    · simp [h]
    · simp [h, coeff_eq_zero_of_natDegree_lt (p := V) (by omega : V.natDegree < n)]
  have downs : down F (L+d-k) = down W (d-k) := by
    ext n
    rw [coeff_down, coeff_down, above _ (by omega)]
    congr 1
    omega
  apply fair_of_windows F d L k hL sep _ ((below 0 (by omega)).trans v0) deg _
  · rwa [cutv]
  · rwa [cutlow k (by omega)]
  · rwa [downs]
  · intro n
    by_cases hn : n < L
    · rw [below n hn]
      exact bv n
    · rw [above n (by omega)]
      exact bw _
  · intro n hn
    by_cases h : L ≤ n
    · exact Or.inr h
    · rw [below n (by omega)] at hn
      have := le_natDegree_of_ne_zero hn
      exact Or.inl (by omega)

#print axioms fair_two_blocks

/-- In particular L=2*d-2 works for d≥5, without a computational base case. -/
theorem fair_two_blocks_small_deficit (V W : Poly) (d L k : ℕ)
    (hL : L+k = 2*d) (sep : 2*k < d) (short : k ≤ 2)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (lv : Fair V) :
    Fair (V + X^L * W) := by
  apply fair_two_blocks V W d L k (Or.inl hL) sep dv dw bv bw v0 w0 lv
  · apply fair_degree_two
    · intro n
      by_cases hn : n ≤ k <;> simp [hn, bv n]
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      simp [show ¬ n ≤ k by omega]
  · apply fair_degree_two
    · intro n
      simpa only [coeff_down] using bw (n+(d-k))
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      rw [coeff_down]
      apply coeff_eq_zero_of_natDegree_lt
      omega

#print axioms fair_two_blocks_small_deficit


end Green28
