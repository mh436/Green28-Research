import TraceRows21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

theorem expansion (m P D : ℤ[X]) (k t : ℕ) (mon : m.coeff (k+3)=1) :
    mix m P (-X^t) (k+3)*D=
      P^(k+3)*D+C (-(m.coeff (k+2)))*X^t*(P^(k+2)*D)+
      C (m.coeff (k+1))*X^(2*t)*(P^(k+1)*D)-X^(3*t)*(mix m P (-X^t) k*D) := by
  rw [show 2*t=t*2 by omega,show 3*t=t*3 by omega,pow_mul,pow_mul]
  simp only [mix,mon,C_1,one_mul,map_neg]
  ring

theorem second_row (m P D : ℤ[X]) (k t j : ℕ) (mon : m.coeff (k+3)=1) (bound : j<3*t):
    (mix m P (-X^t) (k+3)*D).coeff j=(P^(k+3)*D).coeff j+
      (-m.coeff (k+2))*shifted (P^(k+2)*D) t j+
      m.coeff (k+1)*shifted (P^(k+1)*D) (2*t) j := by
  rw [expansion m P D k t mon]
  simp only [coeff_sub,coeff_add,mul_assoc,coeff_C_mul]
  simp [shifted,coeff_X_pow_mul',not_le_of_gt bound,mul_assoc]

theorem prefix_cancel {R : Type*} [CommRing R] {A B K E : R[X]} {l : ℕ}
    (a0 : A.coeff 0=1) (eq : A*(B-K)=X^l*E) : ∀ i<l,B.coeff i=K.coeff i := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro lo
    have zero : ((B-K)*A).coeff j=0:=by
      rw [mul_comm,eq,coeff_X_pow_mul',if_neg (not_le_of_gt lo)]
    rw [first_mul _ _ _ (fun i hi=>by rw [coeff_sub,ih i hi (hi.trans lo),sub_self]),a0,mul_one,coeff_sub] at zero
    exact sub_eq_zero.mp zero

/-- The first three layers of the real cofactor, obtained without field conjugations. -/
theorem cofactor_prefix {m P D : ℤ[X]} {A B : Poly} {k t : ℕ} {u : ℝ}
    (mon : m.coeff (k+3)=1) (a0 : A.coeff 0=1) (a : A=asReal P+C u*X^t)
    (f : A*B=asReal (mix m P (-X^t) (k+3)*D)) :
    let T : ℝ:= -(m.coeff (k+2):ℝ)
    let Q : ℝ:=m.coeff (k+1)
    let K:=asReal (P^(k+2)*D)+C (T-u)*(X^t*asReal (P^(k+1)*D))+
      C (Q-u*(T-u))*(X^(2*t)*asReal (P^k*D))
    ∀i<3*t,B.coeff i=K.coeff i := by
  dsimp only
  apply prefix_cancel (E:= -asReal (mix m P (-X^t) k*D)-C (u*((m.coeff (k+1):ℝ)-u*(-(m.coeff (k+2):ℝ)-u)))*asReal (P^k*D)) a0
  rw [mul_sub,f,expansion _ _ _ _ _ mon,a]
  simp only [asReal,Polynomial.map_sub,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_pow,
    Polynomial.map_X,Polynomial.map_C,Polynomial.map_neg,show ∀z:ℤ,(Int.castRingHom ℝ) z=(z:ℝ) from fun _=>rfl,Int.cast_neg,map_sub,map_mul,map_neg]
  rw [show 2*t=t*2 by omega,show 3*t=t*3 by omega,pow_mul,pow_mul]
  simp only [pow_succ (Polynomial.map (Int.castRingHom ℝ) P)]
  ring

end Green28R21
