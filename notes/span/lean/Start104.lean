import Divide103
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed

noncomputable section
open Polynomial Finset G103.Poly
namespace G104

def Indep (a : ℝ) := ∀ x y z : ℤ, (x:ℝ) + a*y + a^2*z=0 → x=0 ∧ y=0 ∧ z=0

/-- At trace one the mass bound in the second row traps the constant
coefficient strictly between -1 and 1. No argument about embeddings is needed. -/
theorem force_root {a : ℝ} {t m l n : ℤ} (pos : 0<a) (lt : a<1)
    (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a)
    (trace : t=0 ∨ t=1) (bits : m+t*n=0 ∨ m+t*n=1)
    (hn : 0≤n) (mass : a*n+a*(1-a)≤1) : a^3+a=1 := by
  have h2 := mul_pos pos (sub_pos.mpr lt)
  have h3 := mul_pos (sq_pos_of_pos pos) (sub_pos.mpr lt)
  have h4 := mul_pos pos (sq_pos_of_pos (sub_pos.mpr lt))
  have h5 := pow_pos pos 3
  rcases trace with rfl|rfl
  · norm_num at bits rel
    rcases bits with rfl|rfl
    · norm_num at rel
      have z : (-1:ℝ)<l ∧ (l:ℝ)<0 := by constructor <;> linarith
      have z' : (-1:ℤ)<l ∧ l<0 := by exact_mod_cast z
      omega
    · norm_num at rel
      have z : (-2:ℝ)<l ∧ (l:ℝ)<0 := by constructor <;> linarith
      have z' : (-2:ℤ)<l ∧ l<0 := by exact_mod_cast z
      have : l= -1 := by omega
      rw [this] at rel
      norm_num at rel
      linarith
  · norm_num at rel bits
    have h : (0:ℝ) ≤ m+(n:ℝ) ∧ (m:ℝ) + n ≤ 1 := by
      exact_mod_cast (show 0≤m+n ∧ m+n≤1 by omega)
    have he := mul_le_mul_of_nonneg_left h.2 pos.le
    have he' := mul_nonneg pos.le h.1
    have nn : (0:ℝ)≤n := by exact_mod_cast hn
    have z : (-1:ℝ)<l ∧ (l:ℝ)<1 := by
      constructor <;> linarith only [mul_nonneg pos.le nn,he,he',rel,mass,h3,h4,lt]
    have z' : (-1:ℤ)<l ∧ l<1 := by exact_mod_cast z
    have : l=0 := by omega
    rw [this,Int.cast_zero,add_zero] at rel
    have eq : (m:ℝ) + a*(-1:ℤ) + a^2*(1:ℤ)=0 := by
      apply mul_left_cancel₀ pos.ne'
      push_cast
      linarith only [rel]
    have := ind m (-1) 1 eq
    omega
end G104
#print axioms G104.force_root
