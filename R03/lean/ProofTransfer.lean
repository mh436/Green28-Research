import ProofEither

noncomputable section
open Polynomial Green28

namespace Green28R03

/-- Finite fairness input transfers one integer beyond the even critical boundary.
    The explicit gap also covers d=K=1 without admitting the overlap L=d. -/
theorem transfer_one_step_either (V W : Poly) (d L K : ℕ) (base : Green28R02.FairThrough K)
    (positive : 0 < d) (gap : d < L) (large : 2*K ≤ d+1) (spacing : 2*d ≤ L+K)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (choice : Fair V ∨ Fair W) :
    Fair (V + X^L * W) := by
  let k := 2*d-L
  have hk : k ≤ K := by dsimp [k]; omega
  by_cases previous : 2*k ≤ d
  · exact Green28R02.transfer_either V W d L k (fun F b deg => base F b (deg.trans hk))
      positive previous (by dsimp [k]; omega) dv dw bv bw v0 w0 choice
  · have dk : d = 2*k-1 := by omega
    have lk : L = 3*k-2 := by dsimp [k] at *; omega
    have two : 2 ≤ k := by omega
    rw [lk]
    apply one_step_two_blocks_either V W k two (dv.trans dk) (dw.trans dk) bv bw v0 w0 choice
    · exact base _ (cut_bin _ _ bv) ((prefix_deg V k).trans hk)
    · apply base _ (fun n => (coeff_down _ _ n).symm ▸ bw _)
      apply le_trans _ hk
      apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      rw [coeff_down]
      apply coeff_eq_zero_of_natDegree_lt
      omega

/-- The single fair lower block form of the finite-input transfer. -/
theorem transfer_one_step (V W : Poly) (d L K : ℕ) (base : Green28R02.FairThrough K)
    (positive : 0 < d) (gap : d < L) (large : 2*K ≤ d+1) (spacing : 2*d ≤ L+K)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (fv : Fair V) :
    Fair (V + X^L * W) :=
  transfer_one_step_either V W d L K base positive gap large spacing dv dw bv bw v0 w0 (Or.inl fv)

/-- The unconditional K=10 specialization has no separate gap hypothesis. -/
theorem nineteen_ten (V W : Poly) (d L : ℕ) (large : 19 ≤ d) (spacing : 2*d ≤ L+10)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (choice : Fair V ∨ Fair W) :
    Fair (V + X^L * W) :=
  transfer_one_step_either V W d L 10 fair_degree_ten (by omega) (by omega)
    (by omega) spacing dv dw bv bw v0 w0 choice

end Green28R03
