import Correlation39

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R39
variable {b c : ℝ} {d q r : ℤ}

/-- Signed local test. No binary constraint on d or r. -/
theorem sign_test (big : 1<b) (lo : -b<c) (hi : c<1+b) (bit : digit q)
    (box : 0≤(d:ℝ)+c*q+b*r ∧ (d:ℝ)+c*q+b*r≤1) : d*r≤0 := by
  have bp : 0≤b := by linarith
  have line : -b<c*(q:ℝ) ∧ c*(q:ℝ)<1+b := by
    rcases bit with rfl|rfl <;> push_cast <;> constructor <;> linarith
  by_contra h
  rcases (mul_pos_iff.mp (lt_of_not_ge h)) with ⟨hd,hr⟩|⟨hd,hr⟩
  · have x : (1:ℝ)≤d := by exact_mod_cast (show 1≤d by omega)
    have y : (1:ℝ)≤r := by exact_mod_cast (show 1≤r by omega)
    linarith [mul_le_mul_of_nonneg_left y bp]
  · have x : (d:ℝ)≤-1 := by exact_mod_cast (show d≤-1 by omega)
    have y : (r:ℝ)≤-1 := by exact_mod_cast (show r≤-1 by omega)
    linarith [mul_le_mul_of_nonneg_left y bp]

/-- When R takes a unit coefficient, the signed test forces c<0.
    The width of the unit interval then permits just one type with r nonzero. -/
theorem sub_test (big : 1<b) (lo : -b<c) (neg : c<0) (bit : digit q)
    (box : 0≤(d:ℝ)+c*q+b*r ∧ (d:ℝ)+c*q+b*r≤1) (eq : d*r=0) :
    r=0 ∨ (r=1 ∧ q=1 ∧ d=0) := by
  have bp : 0≤b := by linarith
  by_cases hr : r=0
  · exact .inl hr
  have dz := (mul_eq_zero.mp eq).resolve_right hr
  rw [dz,Int.cast_zero,zero_add] at box
  have line : -b<c*(q:ℝ) ∧ c*(q:ℝ)≤0 := by
    rcases bit with rfl|rfl <;> push_cast <;> constructor <;> linarith
  have pos : 0<r := by
    by_contra h
    have y : (r:ℝ)≤-1 := by exact_mod_cast (show r≤-1 by omega)
    linarith [mul_le_mul_of_nonneg_left y bp]
  have one : r=1 := by
    by_contra h
    have y : (2:ℝ)≤r := by exact_mod_cast (show 2≤r by omega)
    linarith [mul_le_mul_of_nonneg_left y bp]
  refine .inr ⟨one,?_,dz⟩
  apply Or.resolve_left bit
  intro h
  rw [one,h,Int.cast_one,Int.cast_zero] at box
  linarith

theorem square_box {D Q R : ZP} (big : 1<b) (lo : -b<c) (hi : c<1+b)
    (bq : BitsZ Q) (eq : D*R=Q*Q)
    (box : ∀ i, 0≤(D.coeff i:ℝ)+c*Q.coeff i+b*R.coeff i ∧
      (D.coeff i:ℝ)+c*Q.coeff i+b*R.coeff i≤1)
    {p : ℕ} (hit : R.coeff p=1) : False := by
  have np (i : ℕ) := sign_test big lo hi (bq i) (box i)
  have zero (i : ℕ) : D.coeff i*R.coeff i=0 :=
    le_antisymm (np i) (le_of_not_gt fun h => gram_block eq bq bq np h)
  have d : D.coeff p=0 := by simpa only [hit,mul_one] using zero p
  have neg : c<0 := by
    have v := (box p).2
    rw [d,hit,Int.cast_zero,Int.cast_one] at v
    rcases bq p with z|z <;> rw [z] at v <;> push_cast at v <;> linarith
  exact second_gram eq bq (fun i => sub_test big lo neg (bq i) (box i) (zero i)) hit

end Green28R39
