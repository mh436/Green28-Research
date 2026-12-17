import Boxes39

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R39

/-- W below denotes the corrected coordinate W_original - m R. -/
theorem mask_cubic {U V W Q R : ZP} {k : ℤ} {b c : ℝ}
    (big : 1<b) (lo : -b<c) (hi : c<1+b)
    (u0 : U.coeff 0=1) (w0 : W.coeff 0=1) (q0 : Q.coeff 0=0)
    (bv : BitsZ V) (ex : ∃ i, V.coeff i≠0) (bq : BitsZ Q)
    (box : ∀ i, 0≤((W.coeff i-k*Q.coeff i:ℤ):ℝ)+c*Q.coeff i+b*R.coeff i ∧
      ((W.coeff i-k*Q.coeff i:ℤ):ℝ)+c*Q.coeff i+b*R.coeff i≤1)
    (uq : U*Q=V*W) (ur : U*R=V*(Q+C k*R)) : False := by
  classical
  let p := Nat.find ex
  have nz : V.coeff p≠0 := Nat.find_spec ex
  have quiet : Low V p := fun i hi => by
    by_contra h
    exact (Nat.not_le_of_lt hi) (Nat.find_min' ex h)
  have vp := (bv p).resolve_left nz
  obtain ⟨lq,q⟩ := transmit u0 uq quiet (s:=0) (fun i hi => by omega)
  rw [w0,mul_one,vp] at q
  let D := W-C k*Q
  have d0 : D.coeff 0=1 := by simp [D,coeff_C_mul,w0,q0]
  have eq : D*R=Q*Q := by
    apply mul_left_cancel₀ (show V≠0 from fun h => nz (by rw [h,coeff_zero]))
    dsimp only [D]
    linear_combination ur*Q-uq*R
  have hit := (transmit d0 eq lq lq).2
  rw [q,one_mul] at hit
  apply square_box big lo hi bq eq _ hit
  intro i
  simp only [D,coeff_sub,coeff_C_mul]
  exact box i

end Green28R39
