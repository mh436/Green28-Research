import GapOrientation
import FifthGap05x20
import FifthGap06x19
import FifthGap07x18
import FifthGap08x17
import FifthGap09x16
import FifthGap10x15
import FifthGap11x14

noncomputable section
open Polynomial Green28 Green28R06

namespace Green28R15

theorem fair_degree_twenty_five (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=25) (z12 : F.coeff 12=0) : Fair F := by
  refine fair_of_ordered (hs:=[12]) (N:=25) ?_ F bf unit degF ?_
  rotate_left
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    subst z
    exact z12
  intro A B c ord total zeros
  by_cases low : A.natDegree≤4
  · exact short_quartic c low
  have avoid := short_avoids_holes c zeros
  simp only [List.mem_cons,List.not_mem_nil,or_false] at avoid
  have sizes : A.natDegree=5 ∨ A.natDegree=6 ∨ A.natDegree=7 ∨ A.natDegree=8 ∨ A.natDegree=9 ∨ A.natDegree=10 ∨ A.natDegree=11 := by omega
  rcases sizes with d | d | d | d | d | d | d
  · exact FifthGap05x20.solves c d (by omega) zeros
  · exact FifthGap06x19.solves c d (by omega) zeros
  · exact FifthGap07x18.solves c d (by omega) zeros
  · exact FifthGap08x17.solves c d (by omega) zeros
  · exact FifthGap09x16.solves c d (by omega) zeros
  · exact FifthGap10x15.solves c d (by omega) zeros
  · exact FifthGap11x14.solves c d (by omega) zeros

theorem fair_degree_twenty_five_reflected (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=25) (z13 : F.coeff 13=0) : Fair F := by
  apply reflected_gap (hs:=[12]) bf unit degF (by intro z hz; simp at hz; omega) _ (fun G bits G0 degG zs =>
    fair_degree_twenty_five G bits G0 degG (zs 12 (by decide)))
  intro z hz
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
  subst z
  exact z13

end Green28R15
