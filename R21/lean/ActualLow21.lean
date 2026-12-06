import ActualMasks21
import SecondRows21

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17
namespace Green28R21

theorem as_real_coeff (P : ℤ[X]) (j : ℕ) : (asReal P).coeff j=(P.coeff j:ℝ):=by simp [asReal,coeff_map]

theorem actual_low {A B : Poly} {t k : ℕ} (S : Single A B t) {m P D : ℤ[X]}
    (top : m.coeff (k+3)=1) (p0 : P.coeff 0=1) (d0 : D.coeff 0=1)
    (a : A=asReal P+C (A.coeff t)*X^t) (e : A*B=asReal (mix m P (-X^t) (k+3)*D)) :
    (∀i<t,B.coeff i=((P^(k+2)*D).coeff i:ℝ) ∧ (B.coeff i=0 ∨ B.coeff i=1)) ∧
    (P^(k+2)*D).coeff t=1+m.coeff (k+2) ∧ B.coeff (2*t)≠0 := by
  let u:=A.coeff t
  let T:= -m.coeff (k+2)
  let Q:=m.coeff (k+1)
  have E:=cofactor_prefix top S.a0 a e
  have eq (j) (lt : j<3*t) : B.coeff j =
      ((P^(k+2)*D).coeff j:ℝ)+((T:ℝ)-u)*(shifted (P^(k+1)*D) t j:ℝ)+
      ((Q:ℝ)-u*((T:ℝ)-u))*(shifted (P^k*D) (2*t) j:ℝ) := by
    have v:=E j lt
    simp only [coeff_add,coeff_C_mul,coeff_X_pow_mul',as_real_coeff] at v
    simpa [T,Q,u,shifted,Int.cast_ite] using v
  have ct (i) : (P^i*D).coeff 0=1:=by rw [mul_coeff_zero,zero_pow_coeff P p0,d0,one_mul]
  have lo (j) (lt : j<t) : B.coeff j=((P^(k+2)*D).coeff j:ℝ) ∧ (B.coeff j=0 ∨ B.coeff j=1):=by
    constructor
    · simpa [shifted,not_le_of_gt lt,show ¬2*t≤j by omega] using eq j (by omega)
    · by_contra! bad;have :=S.first_weight.2.2 j (mem_fracs.mpr bad);omega
  have gt:=S.ends.1
  have et:=eq t (by omega)
  rw [S.first_weight.2.1] at et
  simp [shifted,ct,show ¬2*t≤t by omega,T,u] at et
  have mt : (P^(k+2)*D).coeff t=1+m.coeff (k+2):=by
    exact_mod_cast (show ((P^(k+2)*D).coeff t:ℝ)=1+(m.coeff (k+2):ℝ) by linarith only [et])
  refine ⟨lo,mt,?_⟩
  intro zero
  have z:=eq (2*t) (by omega)
  rw [zero] at z
  simp [shifted,ct,show t≤2*t by omega,show 2*t-t=t by omega] at z
  apply Green28R20.normalized_not_quadratic S ((P^(k+1)*D).coeff t+T) ((P^(k+2)*D).coeff (2*t)+T*(P^(k+1)*D).coeff t+Q)
  change u^2=_
  push_cast
  nlinarith only [z]

end Green28R21
