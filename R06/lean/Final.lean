import Coverage
import ThirdLayer

noncomputable section
open Polynomial Green28

namespace Green28R06

theorem fair_through_twenty_one : Green28R02.FairThrough 21 :=
  finite_of_pairs 21 all_sizes

/-- The two original windows keep all k+1 original positions, including zeros. -/
theorem third_two_blocks_k (V W : Poly) (k : Nat) (hk : 4≤k)
    (dv : V.natDegree=2*k-3) (dw : W.natDegree=2*k-3)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤k))) (back : Fair (down W (k-3))) :
    Fair (V+X^(3*k-6)*W) :=
  Green28R05.third_two_blocks_k V W k hk dv dw bv bw v0 w0 one front back fair_through_twenty_one

end Green28R06
