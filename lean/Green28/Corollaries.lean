import Green28.TwoBlocks
import Green28.SmallDegree

noncomputable section
open Polynomial
namespace Green28

private theorem from_short_edges (V W : Poly) (d L k : ℕ)
    (hL : L+k = 2*d ∨ 2*d < L) (sep : 2*k < d) (short : k ≤ 10)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (lv : Fair V) :
    Fair (V + X^L * W) := by
  apply fair_two_blocks V W d L k hL sep dv dw bv bw v0 w0 lv
  · apply fair_degree_ten
    · intro n
      by_cases hn : n ≤ k <;> simp [hn, bv n]
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      simp [show ¬ n ≤ k by omega]
  · apply fair_degree_ten
    · intro n
      simpa only [coeff_down] using bw (n+(d-k))
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      rw [coeff_down]
      apply coeff_eq_zero_of_natDegree_lt
      omega

/-- Every d≥21 and every L≥2*d-10. No fairness assumption on W or the edges. -/
theorem fair_equal_blocks_ten (V W : Poly) (d L : ℕ) (large : 21 ≤ d) (spacing : 2*d ≤ L+10)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (lv : Fair V) :
    Fair (V + X^L * W) := by
  exact from_short_edges V W d L (2*d-L) (by omega) (by omega) (by omega)
    dv dw bv bw v0 w0 lv

/-- The first shift beyond C-64 works also at the two small boundary degrees. -/
theorem fair_equal_blocks_two (V W : Poly) (d L : ℕ) (large : 3 ≤ d) (spacing : 2*d ≤ L+2)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (lv : Fair V) :
    Fair (V + X^L * W) := by
  by_cases sep : 2*(2*d-L) < d
  · exact from_short_edges V W d L (2*d-L) (by omega) sep (by omega) dv dw bv bw v0 w0 lv
  · have lim : L+d ≤ 10 := by omega
    apply fair_degree_ten
    · intro n
      by_cases hi : L ≤ n
      · have hzero : V.coeff n = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
        simpa only [coeff_add, coeff_X_pow_mul', if_pos hi, hzero, zero_add] using bw (n-L)
      · simpa only [coeff_add, coeff_X_pow_mul', if_neg hi, add_zero] using bv n
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      have vz : V.coeff n = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
      have wz : W.coeff (n-L) = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simp [coeff_X_pow_mul', vz, wz]

#print axioms fair_equal_blocks_ten
#print axioms fair_equal_blocks_two

end Green28
