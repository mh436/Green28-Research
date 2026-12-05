import GapOrientation
import FifthGap05x25
import FifthGap06x24
import FifthGap07x23
import FifthGap08x22
import FifthGap09x21
import FifthGap10x20
import FifthGap11x19
import FifthGap12x18
import FifthGap13x17

noncomputable section
open Polynomial Green28 Green28R06

namespace Green28R15

theorem fair_degree_thirty (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=30) (z14 : F.coeff 14=0) (z15 : F.coeff 15=0) : Fair F := by
  refine fair_of_ordered (hs:=[14,15]) (N:=30) ?_ F bf unit degF ?_
  rotate_left
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl
    · exact z14
    · exact z15
  intro A B c ord total zeros
  by_cases low : A.natDegree≤4
  · exact short_quartic c low
  have avoid := short_avoids_holes c zeros
  simp only [List.mem_cons,List.not_mem_nil,or_false] at avoid
  have sizes : A.natDegree=5 ∨ A.natDegree=6 ∨ A.natDegree=7 ∨ A.natDegree=8 ∨ A.natDegree=9 ∨ A.natDegree=10 ∨ A.natDegree=11 ∨ A.natDegree=12 ∨ A.natDegree=13 := by omega
  rcases sizes with d | d | d | d | d | d | d | d | d
  · exact FifthGap05x25.solves c d (by omega) zeros
  · exact FifthGap06x24.solves c d (by omega) zeros
  · exact FifthGap07x23.solves c d (by omega) zeros
  · exact FifthGap08x22.solves c d (by omega) zeros
  · exact FifthGap09x21.solves c d (by omega) zeros
  · exact FifthGap10x20.solves c d (by omega) zeros
  · exact FifthGap11x19.solves c d (by omega) zeros
  · exact FifthGap12x18.solves c d (by omega) zeros
  · exact FifthGap13x17.solves c d (by omega) zeros

theorem fair_degree_thirty_reflected (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=30) (z16 : F.coeff 16=0) (z15 : F.coeff 15=0) : Fair F := by
  apply reflected_gap (hs:=[14,15]) bf unit degF (by intro z hz; simp at hz; omega) _ (fun G bits G0 degG zs =>
    fair_degree_thirty G bits G0 degG (zs 14 (by decide)) (zs 15 (by decide)))
  intro z hz
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
  rcases hz with rfl | rfl
  · exact z16
  · exact z15

end Green28R15
