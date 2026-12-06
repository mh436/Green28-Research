import ZeroQResults22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

def jet (P D : ℤ[X]) (t : ℕ) := P^3*D+X^t*(P^2*D)+X^(2*t)*(P*D)
def residual (m P D : ℤ[X]) (t s : ℕ) :=
  word m P D 0 t+X^s*(P^3*D)-word m P.reverse D 0 s

theorem jet_shift (P D : ℤ[X]) (t j : ℕ) :
    shifted (jet P D t) t j=shifted (P^3*D) t j+shifted (P^2*D) (2*t) j+shifted (P*D) (3*t) j := by
  have e : X^t*jet P D t=X^t*(P^3*D)+X^(2*t)*(P^2*D)+X^(3*t)*(P*D):=by
    dsimp only [jet];rw [show 2*t=t*2 by omega,show 3*t=t*3 by omega,pow_mul,pow_mul];ring
  simpa only [coeff_add,shift_coeff] using congrArg (fun U:ℤ[X]=>U.coeff j) e

theorem jet_base {m P D : ℤ[X]} {t j} (top : m.coeff 4=1) (tr : m.coeff 3= -1) (sec : m.coeff 2=1)
    (small : j<4*t) :
    (word m P D 0 t).coeff j=(P^4*D).coeff j+shifted (jet P D t) t j+
      (-m.coeff 1-1)*shifted (P*D) (3*t) j := by
  have eq:=third_row m P D 0 t j top small
  rw [tr,sec,neg_neg,one_mul,one_mul,pow_one] at eq
  rw [jet_shift];linarith only [eq]

theorem jet_product {m P D : ℤ[X]} {t j} (top : m.coeff 4=1) (tr : m.coeff 3= -1) (sec : m.coeff 2=1)
    (small : j<3*t) : (P*jet P D t).coeff j=(word m P D 0 t).coeff j := by
  have eq:=third_row m P D 0 t j top (by omega)
  rw [tr,sec,neg_neg,one_mul,one_mul,
    show shifted (P^1*D) (3*t) j=0 by simp [shifted,not_le_of_gt small],mul_zero,add_zero] at eq
  have form : P*jet P D t=P^4*D+X^t*(P^3*D)+X^(2*t)*(P^2*D):=by unfold jet;ring
  simpa only [form,coeff_add,shift_coeff] using eq.symm

theorem residual_row {m P D : ℤ[X]} {t s j} (top : m.coeff 4=1) (tr : m.coeff 3= -1)
    (sec : m.coeff 2=1) (short : j<4*t) (long : j<2*s) (p0 : P.coeff 0=1)
    (r0 : P.reverse.coeff 0=1) (d0 : D.coeff 0=1)
    (agreeShift : s≤j → ∀i≤j-s,P.coeff i=P.reverse.coeff i) :
    (residual m P D t s).coeff j=shifted (jet P D t) t j+
      (-m.coeff 1-1)*shifted (P*D) (3*t) j-((P.reverse^4*D).coeff j-(P^4*D).coeff j) := by
  have rev:=third_row m P.reverse D 0 s j top (by omega)
  rw [tr,neg_neg,one_mul,show shifted (P.reverse^2*D) (2*s) j=0 by simp [shifted,not_le_of_gt long],
    show shifted (P.reverse^1*D) (3*s) j=0 by simp [shifted,show ¬3*s≤j by omega],
    mul_zero,mul_zero,add_zero,add_zero] at rev
  have shiftEq : shifted (P.reverse^3*D) s j=shifted (P^3*D) s j:=by
    by_cases fit : s≤j
    · have e:=power_gap P P.reverse D (j-s) 3 p0 r0 d0 (fun i hi=>agreeShift fit i hi.le)
      rw [agreeShift fit _ le_rfl,sub_self,mul_zero] at e
      simp [shifted,fit,sub_eq_zero.mp e]
    · simp [shifted,fit]
  rw [shiftEq] at rev
  simp only [residual,coeff_sub,coeff_add,shift_coeff]
  change _+_- (mix m P.reverse (-X^s) 4*D).coeff j=_
  linarith only [rev,jet_base (P:=P) (D:=D) top tr sec short]

theorem Side.jet_zero {A B : Poly} {t s} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (tr : m.coeff 3= -1) {i} (it : i<2*t) (zero : B.coeff i=0) : (jet P D t).coeff i=0:=by
  have m0 : (P^3*D).coeff i=0:=by by_contra nz;exact H.read_nonzero tr i it nz zero
  have eq:=H.first_two tr i it
  change B.coeff i=((P^3*D).coeff i:ℝ)+(1-A.coeff t)*(shifted (P^2*D) t i:ℝ) at eq
  rw [zero,m0,Int.cast_zero,zero_add] at eq
  have v:=(mul_eq_zero.mp eq.symm).resolve_left (sub_ne_zero.mpr H.real_factor.fraction.2.symm)
  have n0 : shifted (P^2*D) t i=0:=by exact_mod_cast v
  rw [jet,coeff_add,coeff_add,shift_coeff,shift_coeff,m0,n0,
    show shifted (P*D) (2*t) i=0 by simp [shifted,not_le_of_gt it],zero_add,zero_add]

theorem Side.residual_range {A B : Poly} {t s} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    {j} (lo : j<s+t) :
    (-1≤(residual m P D t s).coeff j ∧ (residual m P D t s).coeff j≤2) ∧
    ((word m P D 0 t).coeff j=1 → 0≤(residual m P D t s).coeff j) := by
  have bit : IsBit (shifted (P^3*D) s j):=shifted_bit (fun fit=>by
    obtain ⟨e,b⟩:=H.low (j-s) (by omega)
    rw [e] at b
    change (P^3*D).coeff (j-s)=0 ∨ (P^3*D).coeff (j-s)=1
    exact_mod_cast b)
  have b:=bit_bounds bit
  have f:=bit_bounds (H.bits j)
  have g:=bit_bounds (H.flip j)
  simp only [residual,coeff_sub,coeff_add,shift_coeff]
  omega

end Green28R22
