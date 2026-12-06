import RealNormTest20
import Mathlib.Algebra.Polynomial.Div

noncomputable section
open Finset Polynomial
namespace Green28R20

/-- Multiplicities are retained: the reverse characteristic polynomial is
    the product over the indexing type, even if some conjugates agree. -/
def IntegralOrbit {σ : Type*} [Fintype σ] (y : σ→ℝ) : Prop :=
  ∃ P : Polynomial ℤ,P.map (Int.castRingHom ℝ)=∏j,(1-C (y j)*X)

/-- At two the reverse orbit polynomial has odd integral value. -/
theorem integral_orbit_odd {σ : Type*} [Fintype σ] {y : σ→ℝ} (H : IntegralOrbit y) :
    ∃ z : ℤ,(∏j,(1-y j*2))=((1+2*z:ℤ):ℝ) := by
  classical
  obtain ⟨P,orbit⟩:=H
  have value (a : ℤ) : ((P.eval a:ℤ):ℝ)=∏j,(1-y j*(a:ℝ)) := by
    calc
      _=(P.map (Int.castRingHom ℝ)).eval (a:ℝ) := by
        change (Int.castRingHom ℝ) (P.eval a)= (P.map (Int.castRingHom ℝ)).eval ((Int.castRingHom ℝ) a)
        rw [eval_map,eval₂_at_apply]
      _=_ := by rw [orbit,eval_prod];simp only [eval_sub,eval_one,eval_mul,eval_C,eval_X]
  have z0:=value 0
  simp only [Int.cast_zero,mul_zero,sub_zero,prod_const_one] at z0
  have p0 : P.eval 0=1:=by exact_mod_cast z0
  obtain ⟨d,ed⟩:=sub_dvd_eval_sub (2:ℤ) 0 P
  have pd : P.eval 2=1+2*d:=by rw [p0] at ed;omega
  have z2:=value 2
  rw [pd] at z2
  exact ⟨d,by simpa only [Int.cast_ofNat] using z2.symm⟩

theorem integral_orbit_bound {σ : Type*} [Fintype σ] {y : σ→ℝ} (H : IntegralOrbit y) :
    1≤∏j,(2*y j-1)^2 := by
  classical
  obtain ⟨z,eq⟩:=integral_orbit_odd H
  have zsq : 1≤(1+2*z)^2:=by
    have :=sq_pos_of_ne_zero (show 1+2*z≠0 by omega)
    omega
  have form : (∏j,(2*y j-1)^2)=(∏j,(1-y j*2))^2 := by
    rw [←Finset.prod_pow]
    apply prod_congr rfl
    intro j _
    ring
  rw [form,eq]
  exact_mod_cast zsq

theorem real_integral_orbit_test {ι σ K : Type*} [Fintype σ] [Field K] (v : σ)
    (φ : σ→K→+*ℝ) (s : Finset ι) (g : ι→K)
    (integral : ∀i∈s,IntegralOrbit (fun j=>φ j (g i)))
    (zero : (∑i∈s,(g i*(g i-1)))=0) : ∀i∈s,g i=0 ∨ g i=1 :=
  real_embedding_norm_test v φ s g (fun i hi=>integral_orbit_bound (integral i hi)) zero

end Green28R20
