import Cross38
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.RingTheory.Polynomial.Content

noncomputable section
open Polynomial Finset Green28R34
namespace Green28R38

/-- Split the given product, without taking square roots or allowing denominators. -/
theorem split_int {D R P Q : ZP} (ne : D≠0) (eq : D*R=P*Q) :
    ∃ f g h t : ZP, D=f*g ∧ P=f*h ∧ Q=g*t ∧ R=h*t := by
  obtain ⟨f,g,⟨h,hp⟩,⟨t,hq⟩,hd⟩ :=
    exists_dvd_and_dvd_of_dvd_mul (show D ∣ P*Q from ⟨R,eq.symm⟩)
  refine ⟨f,g,h,t,hd,hp,hq,mul_left_cancel₀ ne ?_⟩
  rw [eq,hp,hq,hd]
  ac_rfl

theorem back_deg (f : ZP) {m : ℕ} (hm : f.natDegree≤m) : (reflect m f).natDegree≤m := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [coeff_reflect,revAt_eq_self_of_lt hi,coeff_eq_zero_of_natDegree_lt (hm.trans_lt hi)]

theorem back_twice (f : ZP) (m : ℕ) : reflect m (reflect m f)=f := by
  ext i
  rw [coeff_reflect,coeff_reflect,revAt_invol]

theorem back_one (f : ZP) {m : ℕ} (hm : f.natDegree≤m) : (reflect m f).eval 1=f.eval 1 := by
  letI : Invertible (1:ℤ) := invertibleOne
  simpa using eval₂_reflect_mul_pow (RingHom.id ℤ) (1:ℤ) m f hm

theorem dot_at (f g : ZP) (m : ℕ) :
    (f*reflect m g).coeff m = ∑ i∈range (m+1),f.coeff i*g.coeff i := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  apply sum_congr rfl
  intro i hi
  have le := mem_range_succ_iff.mp hi
  rw [coeff_reflect,revAt_le (by omega : m-i≤m),show m-(m-i)=i by omega]

theorem int_mass (f : ZP) {m : ℕ} (hm : f.natDegree≤m) :
    f.eval 1 = ∑ i∈range (m+1),f.coeff i := by
  simpa using eval_eq_sum_range' (Nat.lt_succ_of_le hm) (1:ℤ)

theorem int_energy (f : ZP) {m : ℕ} (hm : f.natDegree≤m) :
    f.eval 1 ≤ (f*reflect m f).coeff m := by
  rw [dot_at,int_mass f hm]
  apply sum_le_sum
  intro i _
  by_cases h : f.coeff i ≤ 0
  · exact h.trans (mul_self_nonneg _)
  · exact le_mul_of_one_le_right (by omega) (by omega)

end Green28R38
