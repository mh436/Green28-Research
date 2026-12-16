import Contacts30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open Green28R22

/-- A second approach to the square. It uses the gap only, without first
computing the coefficient dimension. -/
theorem translated_first {B : Poly} {a b : ℝ} {d : ℕ} (pos : 0<d)
    (row : ∀ i, a*B.coeff i+b*slot B d i∈coeffSpan B) (i j : ℕ) :
    a*B.coeff i*B.coeff j∈(coeffSpan B ^ 2 : Space) := by
  let W:=coeffSpan B * coeffSpan B
  rw [pow_two]
  induction i using Nat.strong_induction_on generalizing j with
  | h i ih =>
    have x : (a*B.coeff i+b*slot B d i)*B.coeff j∈W:=
      Submodule.mul_mem_mul (row i) (inSpan B j)
    by_cases inside : d≤i
    · have y : (a*B.coeff (d+j)+b*slot B d (d+j))*B.coeff (i-d)∈W:=
        Submodule.mul_mem_mul (row (d+j)) (inSpan B _)
      rw [slot,if_pos inside] at x
      rw [show slot B d (d+j)=B.coeff j by simp [slot]] at y
      have z:=W.add_mem (W.sub_mem x y) (ih (i-d) (by omega) (d+j))
      change a*B.coeff i*B.coeff j∈W
      convert z using 1
      ring
    rw [slot,if_neg inside,mul_zero,add_zero] at x
    exact x

theorem translated_second {B : Poly} {a b : ℝ} {d : ℕ} (pos : 0<d)
    (row : ∀ i, a*B.coeff i+b*slot B d i∈coeffSpan B) (i j : ℕ) :
    b*B.coeff i*B.coeff j∈(coeffSpan B ^ 2 : Space) := by
  have h:=Submodule.mul_mem_mul (row (d+i)) (inSpan B j)
  rw [show slot B d (d+i)=B.coeff i by simp [slot],add_mul,←pow_two] at h
  exact ((coeffSpan B ^ 2 : Space).add_mem_iff_right (translated_first pos row (d+i) j)).mp h

theorem shift_elimination {A B : Poly} {p r : ℕ} (mb : B.Monic)
    (bits : Binary (A*B)) (lt : p<r) (two : fracs A={p,r}) (i j : ℕ) :
    A.coeff p*B.coeff i*B.coeff j∈(coeffSpan B ^ 2 : Space) ∧
    A.coeff r*B.coeff i*B.coeff j∈(coeffSpan B ^ 2 : Space) :=
  ⟨translated_first (Nat.sub_pos_of_lt lt) (shifted_row mb bits lt two) i j,
   translated_second (Nat.sub_pos_of_lt lt) (shifted_row mb bits lt two) i j⟩

theorem shift_equal {A B : Poly} {p r : ℕ} (mb : B.Monic)
    (bits : Binary (A*B)) (lt : p<r) (two : fracs A={p,r}) (eq : A.coeff p=A.coeff r)
    (i : ℕ) : A.coeff p*B.coeff i∈coeffSpan B := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have row:=shifted_row mb bits lt two i
    rw [←eq,slot] at row
    split at row
    · exact ((coeffSpan B).add_mem_iff_left (ih (i-(r-p)) (by omega))).mp row
    rw [mul_zero,add_zero] at row
    exact row

end Green28R30
