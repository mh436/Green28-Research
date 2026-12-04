import LayerTwo
import ProofTransfer

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

/-- Any finite fairness base transfers to all positive degrees with 2K ≤ d+2.
    The separated-cut premise excludes the overlapping tiny boundary choices. -/
theorem second_layer_transfer_either (V W : Poly) (d L K : ℕ) (base : Green28R02.FairThrough K)
    (positive : 0<d) (sep : d<L) (large : 2*K≤d+2) (spacing : 2*d≤L+K)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (choice : Fair V ∨ Fair W) :
    Fair (V+X^L*W) := by
  let k := 2*d-L
  have hk : k≤K := by dsimp [k]; omega
  by_cases old : 2*k≤d+1
  · exact Green28R03.transfer_one_step_either V W d L k (fun G b deg => base G b (deg.trans hk))
      positive sep old (by dsimp [k]; omega) dv dw bv bw v0 w0 choice
  · have dk : d=2*k-2 := by omega
    have lk : L=3*k-4 := by dsimp [k] at *; omega
    have three : 3≤k := by omega
    rw [lk]
    apply second_layer_two_blocks_either V W k three (dv.trans dk) (dw.trans dk) bv bw v0 w0 choice
    · exact base _ (cut_bin _ _ bv) ((prefix_deg V k).trans hk)
    · apply base _ (fun n => (coeff_down _ _ n).symm ▸ bw _)
      apply le_trans _ hk
      apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      rw [coeff_down]
      exact coeff_eq_zero_of_natDegree_lt (by omega)

theorem second_layer_transfer (V W : Poly) (d L K : ℕ) (base : Green28R02.FairThrough K)
    (positive : 0<d) (sep : d<L) (large : 2*K≤d+2) (spacing : 2*d≤L+K)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fairV : Fair V) :
    Fair (V+X^L*W) :=
  second_layer_transfer_either V W d L K base positive sep large spacing dv dw bv bw v0 w0 (Or.inl fairV)

/-- The numeric base is proved in R01 for all real nonnegative monic decompositions. -/
theorem eighteen_ten (V W : Poly) (d L : ℕ) (large : 18≤d) (spacing : 2*d≤L+10)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (choice : Fair V ∨ Fair W) :
    Fair (V+X^L*W) :=
  second_layer_transfer_either V W d L 10 fair_degree_ten (by omega) (by omega) (by omega)
    spacing dv dw bv bw v0 w0 choice

end Green28R04
