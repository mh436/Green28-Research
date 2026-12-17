import Conjugate39
import EdgeReal39

noncomputable section
open Polynomial Green28 Green28R34 Green28R38
namespace Green28R39

variable {a : ℝ} {m k l : ℤ} {A B : Poly}

/-- Evaluate the real quadratic quotient at -a, -1-a, 0 and 1. -/
theorem band_of_positive (pos : 0<a) (lt : a<1)
    (rel : a^3+k*a^2+m*a+l=0)
    (h : ∀ x : ℝ, 0 < x^2+((k:ℝ)+a)*x+((m:ℝ)+k*a+a^2)) :
    0≤m ∧ 1≤m+k ∧ l<0 ∧ 0<1+k+m+l ∧ (k:ℝ)-a<1+((m:ℝ)+a^2) := by
  have e0 : (l:ℝ)<0 := by
    have u := mul_pos pos (h 0)
    linarith only [rel,u]
  have e1 : 0<1+(k:ℝ)+m+l := by
    have u := mul_pos (sub_pos.mpr lt) (h 1)
    linarith only [rel,u]
  have i0 : l<0 := by exact_mod_cast e0
  have i1 : 0<1+k+m+l := by exact_mod_cast e1
  have mlo : (-1:ℝ)<m := by nlinarith [h (-a)]
  have im : -1<m := by exact_mod_cast mlo
  exact ⟨by omega,by omega,i0,i1,by linarith only [h (-1-a)]⟩

/-- All monic integral cubic relations, allowing reducibility and initial zero terms.
    The linear coordinate of the cofactor in the basis (1,-a,a²) must be a bit. -/
theorem binary_cubic (pos : 0<a) (lt : a<1) (rel : a^3+k*a^2+m*a+l=0)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, LinearBit a (B.coeff j)) : Binary A ∧ Binary B := by
  by_contra bad
  obtain ⟨σ,nonreal⟩ := nonreal_weight ma mb ha hb bits left bad
  have ind := independent_of_nonreal nonreal
  obtain ⟨ml,mk,neg,up,hi⟩ := band_of_positive pos lt rel (quotient_positive rel nonreal)
  by_cases big : 1≤m
  · have bm : (1:ℝ)≤m := by exact_mod_cast big
    have km : (1:ℝ)≤m+k := by exact_mod_cast mk
    exact bad (binary_band pos lt rel ind (by linarith [sq_pos_of_pos pos])
      (by linarith [sq_nonneg a]) hi ma mb ha hb bits left right)
  have mz : m=0 := by omega
  subst m
  rw [Int.cast_zero,zero_add] at hi
  have top : (k:ℝ)<3 := by nlinarith
  have two : k<3 := by exact_mod_cast top
  rcases (show k=1 ∨ k=2 by omega) with e|e
  · have l1 : l= -1 := by omega
    subst k l
    norm_num at rel
    exact bad (binary_linear pos lt (by linarith) ma mb ha hb bits left right)
  · subst k
    norm_num at rel hi
    rcases (show l= -1 ∨ l= -2 by omega) with e|e
    · subst l
      norm_num at rel
      have prod : (a+1)*(a^2+a-1)=0 := by linarith
      have gold := (mul_eq_zero.mp prod).resolve_left (by linarith)
      have i := ind (-1) 1 1 (by norm_num;linarith)
      omega
    · subst l
      norm_num at rel
      exact bad (binary_edge pos lt (by linarith) ind hi ma mb ha hb bits left right)

end Green28R39
