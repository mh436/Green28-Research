import UnitBand23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def InverseAt (P I : ℤ[X]) (N : ℕ) : Prop:=∃T:ℤ[X],P*I=1+X^N*T

theorem integer_inverse (P : ℤ[X]) (p0 : P.coeff 0=1) (N : ℕ) : ∃I,InverseAt P I N := by
  have zero (i) (lt : i<1) : (P-1).coeff i=0:=by
    rw [show i=0 by omega,coeff_sub,p0];simp
  obtain ⟨L,e⟩:=X_pow_dvd_iff.mpr zero
  rw [pow_one] at e
  induction N with
  | zero => exact ⟨0,-1,by simp⟩
  | succ n ih =>
    obtain ⟨I,T,eq⟩:=ih
    refine ⟨1-(P-1)*I,-L*T,?_⟩
    calc
      P*(1-(P-1)*I)=1-(P-1)*(P*I-1):=by ring
      _=1+X^(n+1)*(-L*T):=by rw [eq,add_sub_cancel_left,e,pow_succ];ring

theorem InverseAt.constant {P I : ℤ[X]} {N : ℕ} (v : InverseAt P I N) (p0 : P.coeff 0=1)
    (pos : 0<N) : I.coeff 0=1 := by
  obtain ⟨T,e⟩:=v
  have z:=congrArg (fun R:ℤ[X]=>R.coeff 0) e
  simpa [mul_coeff_zero,p0,coeff_X_pow_mul',show ¬N≤0 by omega,show 0≠N by omega] using z

theorem band_inverse {P L : ℤ[X]} {a : ℕ} (p0 : P.coeff 0=1) (shape : P=1+X^a*L)
    (l0 : L.coeff 0=1) (N : ℕ) (pos : 0<N) :
    ∃I K:ℤ[X],InverseAt P I N ∧ I=1+X^a*K ∧ K.coeff 0= -1 := by
  obtain ⟨J,v⟩:=integer_inverse P p0 N
  have j0:=v.constant p0 pos
  obtain ⟨T,e⟩:=v
  refine ⟨1-(P-1)*J,-L*J,⟨-(P-1)*T,?_⟩,?_,?_⟩
  · calc
      P*(1-(P-1)*J)=1-(P-1)*(P*J-1):=by ring
      _=1+X^N*(-(P-1)*T):=by rw [e];ring
  · rw [shape];ring
  · simp [mul_coeff_zero,l0,j0]

theorem InverseAt.prefix {P I : ℤ[X]} {N i : ℕ} (v : InverseAt P I N) (R : ℤ[X]) (lt : i<N) :
    (R*(P*I)).coeff i=R.coeff i := by
  obtain ⟨T,e⟩:=v
  have f : R*(P*I)=R+X^N*(R*T):=by rw [e];ring
  simp [f,coeff_X_pow_mul',not_le_of_gt lt]

theorem InverseAt.real_prefix {P I : ℤ[X]} {N i : ℕ} (v : InverseAt P I N) (R : Poly) (lt : i<N) :
    (R*asReal (P*I)).coeff i=R.coeff i := by
  obtain ⟨T,e⟩:=v
  have f : R*asReal (P*I)=R+X^N*(R*asReal T):=by
    rw [e];simp [asReal];ring
  simp [f,coeff_X_pow_mul',not_le_of_gt lt]

end Green28R24
