import ThirdLayer
import LayerTransfer

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04

namespace Green28R05

/-- Optimize the deficit at the actual cut before applying a finite-degree bound. -/
theorem third_transfer (V W : Poly) (d L K : ℕ) (finite : FairThrough 21)
    (base : FairThrough K) (pos : 0<d) (sep : d<L) (large : 2*K≤d+3) (spacing : 2*d≤L+K)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) : Fair (V+X^L*W) := by
  let k := 2*d-L
  have hk : k≤K := by dsimp [k]; omega
  have space : 2*d≤L+k := by dsimp [k]; omega
  by_cases old : 2*k≤d+2
  · exact second_layer_transfer_either V W d L k (fun P bp dp => base P bp (dp.trans hk))
      pos sep old space dv dw bv bw v0 w0 one
  · have dk : d=2*k-3 := by omega
    have lk : L=3*k-6 := by dsimp [k] at *; omega
    have four : 4≤k := by omega
    rw [lk]
    apply third_two_blocks_k V W k four (dv.trans dk) (dw.trans dk) bv bw v0 w0 one
    · exact base _ (cut_bin _ _ bv) ((prefix_deg V k).trans hk)
    · apply base _ (fun n => (coeff_down _ _ n).symm ▸ bw _)
      apply le_trans _ hk
      apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      rw [coeff_down]
      exact coeff_eq_zero_of_natDegree_lt (by omega)
    · exact finite

end Green28R05
