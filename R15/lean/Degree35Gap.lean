import GapOrientation
import FifthGap05x30
import FifthGap06x29
import FifthGap07x28
import FifthGap08x27
import FifthGap09x26
import FifthGap10x25
import FifthGap11x24
import FifthGap12x23
import FifthGap13x22
import FifthGap14x21
import FifthGap15x20

noncomputable section
open Polynomial Green28 Green28R06

namespace Green28R15

theorem fair_degree_thirty_five (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=35) (z16 : F.coeff 16=0) (z17 : F.coeff 17=0) : Fair F := by
  refine fair_of_ordered (hs:=[16,17]) (N:=35) ?_ F bf unit degF ?_
  rotate_left
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl
    · exact z16
    · exact z17
  intro A B c ord total zeros
  by_cases low : A.natDegree≤4
  · exact short_quartic c low
  have avoid := short_avoids_holes c zeros
  simp only [List.mem_cons,List.not_mem_nil,or_false] at avoid
  have sizes : A.natDegree=5 ∨ A.natDegree=6 ∨ A.natDegree=7 ∨ A.natDegree=8 ∨ A.natDegree=9 ∨ A.natDegree=10 ∨ A.natDegree=11 ∨ A.natDegree=12 ∨ A.natDegree=13 ∨ A.natDegree=14 ∨ A.natDegree=15 := by omega
  rcases sizes with d | d | d | d | d | d | d | d | d | d | d
  · exact FifthGap05x30.solves c d (by omega) zeros
  · exact FifthGap06x29.solves c d (by omega) zeros
  · exact FifthGap07x28.solves c d (by omega) zeros
  · exact FifthGap08x27.solves c d (by omega) zeros
  · exact FifthGap09x26.solves c d (by omega) zeros
  · exact FifthGap10x25.solves c d (by omega) zeros
  · exact FifthGap11x24.solves c d (by omega) zeros
  · exact FifthGap12x23.solves c d (by omega) zeros
  · exact FifthGap13x22.solves c d (by omega) zeros
  · exact FifthGap14x21.solves c d (by omega) zeros
  · exact FifthGap15x20.solves c d (by omega) zeros

theorem fair_degree_thirty_five_reflected (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=35) (z19 : F.coeff 19=0) (z18 : F.coeff 18=0) : Fair F := by
  apply reflected_gap (hs:=[16,17]) bf unit degF (by intro z hz; simp at hz; omega) _ (fun G bits G0 degG zs =>
    fair_degree_thirty_five G bits G0 degG (zs 16 (by decide)) (zs 17 (by decide)))
  intro z hz
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
  rcases hz with rfl | rfl
  · exact z19
  · exact z18

end Green28R15
