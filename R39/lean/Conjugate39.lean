import Embedding39

noncomputable section
open Polynomial IntermediateField Green28R34
namespace Green28R39

variable {a : ℝ} {σ : ℚ⟮a⟯ →+* ℂ} {m k l : ℤ}

theorem independent_of_nonreal (ne : (σ (AdjoinSimple.gen ℚ a)).im ≠ 0) :
    Independent3 a := by
  let z := σ (AdjoinSimple.gen ℚ a)
  have diff : z-(a:ℂ) ≠ 0 := by
    intro h
    apply ne
    change z.im=0
    rw [sub_eq_zero.mp h,Complex.ofReal_im]
  intro d e f h
  have lifted : (d:ℚ⟮a⟯) + AdjoinSimple.gen ℚ a * e + (AdjoinSimple.gen ℚ a)^2 * f = 0 := by
    apply (algebraMap ℚ⟮a⟯ ℝ).injective
    simp only [map_add,map_mul,map_pow,map_intCast,map_zero]
    exact h
  have eq : (d:ℂ)+z*e+z^2*f=0 := by
    simpa only [map_add,map_mul,map_pow,map_intCast,map_zero] using congrArg σ lifted
  have base : (d:ℂ)+(a:ℂ)*e+(a:ℂ)^2*f=0 := by exact_mod_cast h
  have lin : (e:ℂ)+(z+a)*f=0 := by
    apply mul_left_cancel₀ diff
    linear_combination eq-base
  have im := congrArg Complex.im lin
  simp only [Complex.add_im,Complex.mul_im,Complex.intCast_im,Complex.intCast_re,
    Complex.ofReal_im,Complex.zero_im,mul_zero,zero_add,add_zero] at im
  have ff : f=0 := by exact_mod_cast ((mul_eq_zero.mp im).resolve_left ne)
  have ee : (e:ℂ)=0 := by simpa [ff] using lin
  exact ⟨by exact_mod_cast ee,ff⟩

/-- Dividing the monic cubic by X-a leaves a strictly positive real quadratic. -/
theorem quotient_positive (rel : a^3+k*a^2+m*a+l=0)
    (ne : (σ (AdjoinSimple.gen ℚ a)).im ≠ 0) (x : ℝ) :
    0 < x^2+((k:ℝ)+a)*x+((m:ℝ)+k*a+a^2) := by
  let z := σ (AdjoinSimple.gen ℚ a)
  have diff : z-(a:ℂ) ≠ 0 := by
    intro h
    apply ne
    change z.im=0
    rw [sub_eq_zero.mp h,Complex.ofReal_im]
  have lifted : (AdjoinSimple.gen ℚ a)^3+k*(AdjoinSimple.gen ℚ a)^2+
      m*(AdjoinSimple.gen ℚ a)+l=0 := by
    apply (algebraMap ℚ⟮a⟯ ℝ).injective
    simp only [map_add,map_mul,map_pow,map_intCast,map_zero]
    exact rel
  have eq : z^3+k*z^2+m*z+l=0 := by
    simpa only [map_add,map_mul,map_pow,map_intCast,map_zero] using congrArg σ lifted
  have base : (a:ℂ)^3+k*(a:ℂ)^2+m*(a:ℂ)+l=0 := by exact_mod_cast rel
  have quad : z^2+((k:ℂ)+a)*z+((m:ℂ)+k*a+(a:ℂ)^2)=0 := by
    apply mul_left_cancel₀ diff
    linear_combination eq-base
  have im := congrArg Complex.im quad
  have re := congrArg Complex.re quad
  simp [pow_two,Complex.mul_im,Complex.mul_re] at im re
  have trace : 2*z.re+((k:ℝ)+a)=0 := by
    apply mul_right_cancel₀ (show z.im≠0 from ne)
    linear_combination im
  have id : x^2+((k:ℝ)+a)*x+((m:ℝ)+k*a+a^2)=(x-z.re)^2+z.im^2 := by
    linear_combination re + (x-z.re) * trace
  rw [id]
  exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero ne)

end Green28R39
