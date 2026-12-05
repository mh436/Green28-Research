import Gap05x18
import Gap06x17
import Gap07x16
import Gap08x15
import Gap09x14
import Gap10x13
import Gap05x23
import Gap06x22
import Gap07x21
import Gap08x20
import Gap09x19
import Gap10x18
import Gap11x17
import Gap12x16
import FourthLocal
import Pair05x08
import Pair06x07
import Pair05x13
import Pair06x12
import Pair07x11
import Pair08x10

noncomputable section
open Polynomial Green28 Green28R03 Green28R06 Green28R08

namespace Green28R10

private theorem quartic_pair {A B : Poly} (c : Normalized A B) (small : B.natDegree ≤ 4) :
    Binary A ∧ Binary B := by
  have bb := quartic_factor c small
  exact ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bits,bb⟩

private theorem swapped {A B : Poly} (c : Normalized A B) : Normalized B A :=
  ⟨c.mb,c.ma,c.hb,c.ha,by rw [mul_comm]; exact c.bits,c.b0,c.a0⟩

private theorem public_empty {A B : Poly} {m n : ℕ} (c : Normalized A B)
    (short : B.natDegree=m) (long : A.natDegree=n) (proof : (specification m n []).Unsat) :
    Binary A ∧ Binary B :=
  (normalized_fair_pair (swapped c) short long [] (by simp) proof).symm

/-- The exact small-degree cases used from the published R06 coverage.
    Specializing the degree pairs avoids importing all 110 R06 certificate modules. -/
theorem small_fourth {A B : Poly} {g : ℕ} (c : Normalized A B) (small : g≤2)
    (total : A.natDegree+B.natDegree=5*g+8) (short : B.natDegree≤2*g+4) :
    Binary A ∧ Binary B := by
  by_cases quartic : B.natDegree≤4
  · exact quartic_pair c quartic
  have cases : (g=1 ∧ B.natDegree=5) ∨ (g=1 ∧ B.natDegree=6) ∨
      (g=2 ∧ B.natDegree=5) ∨ (g=2 ∧ B.natDegree=6) ∨
      (g=2 ∧ B.natDegree=7) ∨ (g=2 ∧ B.natDegree=8) := by omega
  rcases cases with ⟨rfl,d⟩ | ⟨rfl,d⟩ | ⟨rfl,d⟩ | ⟨rfl,d⟩ | ⟨rfl,d⟩ | ⟨rfl,d⟩
  · exact public_empty c d (by omega) Pair05x08.covered
  · exact public_empty c d (by omega) Pair06x07.covered
  · exact public_empty c d (by omega) Pair05x13.covered
  · exact public_empty c d (by omega) Pair06x12.covered
  · exact public_empty c d (by omega) Pair07x11.covered
  · exact public_empty c d (by omega) Pair08x10.covered

/-- The actual forbidden coefficients suffice over all normalized nonnegative real factors. -/
theorem gap23_factors {A B : Poly} (c : Normalized A B)
    (total : A.natDegree+B.natDegree=23) (short : B.natDegree≤10)
    (z11 : (A*B).coeff 11=0) : Binary A ∧ Binary B := by
  by_cases small : B.natDegree≤4
  · exact quartic_pair c small
  have zeros : ∀ i ∈ [11], (B*A).coeff i=0 := by
    intro i hi
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
    subst i
    rwa [mul_comm]
  have sizes : B.natDegree=5 ∨ B.natDegree=6 ∨ B.natDegree=7 ∨ B.natDegree=8 ∨ B.natDegree=9 ∨ B.natDegree=10 := by omega
  rcases sizes with deg | deg | deg | deg | deg | deg
  · exact (Gap05x18.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap06x17.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap07x16.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap08x15.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap09x14.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap10x13.solves B A (swapped c) deg (by omega) zeros).symm

/-- The actual forbidden coefficients suffice over all normalized nonnegative real factors. -/
theorem gap28_factors {A B : Poly} (c : Normalized A B)
    (total : A.natDegree+B.natDegree=28) (short : B.natDegree≤12)
    (z13 : (A*B).coeff 13=0) (z14 : (A*B).coeff 14=0) : Binary A ∧ Binary B := by
  by_cases small : B.natDegree≤4
  · exact quartic_pair c small
  have zeros : ∀ i ∈ [13,14], (B*A).coeff i=0 := by
    intro i hi
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
    rcases hi with rfl | rfl <;> rwa [mul_comm]
  have sizes : B.natDegree=5 ∨ B.natDegree=6 ∨ B.natDegree=7 ∨ B.natDegree=8 ∨ B.natDegree=9 ∨ B.natDegree=10 ∨ B.natDegree=11 ∨ B.natDegree=12 := by omega
  rcases sizes with deg | deg | deg | deg | deg | deg | deg | deg
  · exact (Gap05x23.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap06x22.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap07x21.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap08x20.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap09x19.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap10x18.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap11x17.solves B A (swapped c) deg (by omega) zeros).symm
  · exact (Gap12x16.solves B A (swapped c) deg (by omega) zeros).symm

end Green28R10
