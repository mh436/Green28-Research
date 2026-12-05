import Degree25Gap
import Degree30Gap
import Degree35Gap
import Final
import FifthBlocks

noncomputable section
open Polynomial Green28 Green28R03
namespace Green28R15

/-- For the five smallest positive separations the blocks and windows need no fairness input. -/
theorem small_positive_blocks (V W : Poly) (k : Nat) (lower : 6≤k) (upper : k≤10)
    (dv : V.natDegree=2*k-5) (dw : W.natDegree=2*k-5) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) : Fair (V+X^(3*k-10)*W) := by
  let F := V+X^(3*k-10)*W
  obtain ⟨(bits : Binary F),(unit : F.coeff 0=1),(degree : F.natDegree=_),gap,_⟩ :=
    separated_data V W (2*k-5) (2*k-5) (3*k-10) (by omega) dv dw bv bw v0 w0
  have hole (z : Nat) (lo : 2*k-5<z) (hi : z<3*k-10) : F.coeff z=0 := by
    by_contra nz
    rcases gap z nz with h | h <;> omega
  change Fair F
  by_cases first : k≤7
  · exact Green28R06.fair_through_twenty_one F bits (by omega)
  have cases : k=8 ∨ k=9 ∨ k=10 := by omega
  rcases cases with e | e | e
  · exact fair_degree_twenty_five F bits unit (by omega) (hole 12 (by omega) (by omega))
  · exact fair_degree_thirty F bits unit (by omega) (hole 14 (by omega) (by omega)) (hole 15 (by omega) (by omega))
  · exact fair_degree_thirty_five F bits unit (by omega) (hole 16 (by omega) (by omega)) (hole 17 (by omega) (by omega))

/-- Fifth-layer criterion for every positive separation. The suffix starts at its original position. -/
theorem fifth_two_blocks_k (V W : Poly) (k : Nat) (hk : 6≤k) (dv : V.natDegree=2*k-5)
    (dw : W.natDegree=2*k-5) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤k))) (back : Fair (down W (k-5))) :
    Fair (V+X^(3*k-10)*W) := by
  by_cases small : k≤10
  · exact small_positive_blocks V W k hk small dv dw bv bw v0 w0
  · exact Green28R14.fifth_two_blocks_k V W k (by omega) dv dw bv bw v0 w0 one front back

end Green28R15
