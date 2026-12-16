import Rigid38

noncomputable section
open Polynomial Green28R34
namespace Green28R38

def digit (v : ℤ) := v=0 ∨ v=1
def admissible (d r : ℤ) := d*r<0 ∨ (digit d ∧ digit r ∧ d*r=0)

/-- A nonpositive coordinate product is forced to vanish everywhere. -/
theorem separate {D Q R : ZP} (bq : BitsZ Q) (eq : D*R=Q*Q)
    (can : ∀ i, admissible (D.coeff i) (R.coeff i)) : BitsZ D ∧ BitsZ R := by
  have h (i : ℕ) : digit (D.coeff i) ∧ digit (R.coeff i) := by
    rcases can i with neg|ok
    · apply False.elim
      apply gram_block eq bq bq _ neg
      intro k
      rcases can k with h|h
      · exact h.le
      · exact h.2.2.le
    exact ⟨ok.1,ok.2.1⟩
  exact ⟨fun i => (h i).1,fun i => (h i).2⟩

/-- Algebraic criterion independent of the catalogue or any jump screen.
    W is the unadjusted constant coordinate of the right polynomial. -/
theorem mask_obstruction {U V W Q R : ZP} (u0 : U.coeff 0=1)
    (w0 : W.coeff 0=1) (q0 : Q.coeff 0=0)
    (bv : ∀ i, V.coeff i=0 ∨ (V.coeff i=1 ∧ U.coeff i=0))
    (ex : ∃ i, V.coeff i≠0) (bq : BitsZ Q)
    (can : ∀ i, admissible (W.coeff i-Q.coeff i) (R.coeff i))
    (uq : U*Q=V*W) (ur : U*R=V*(Q+R)) : False := by
  classical
  let p := Nat.find ex
  have nz : V.coeff p≠0 := Nat.find_spec ex
  have quiet : Low V p := fun i hi => by
    by_contra h
    exact (Nat.not_le_of_lt hi) (Nat.find_min' ex h)
  obtain ⟨vp,up⟩ := (bv p).resolve_left nz
  obtain ⟨lq,q⟩ := transmit u0 uq quiet (s:=0) (fun i hi => by omega)
  rw [w0,mul_one,vp] at q
  let D := W-Q
  have d0 : D.coeff 0=1 := by rw [show D=W-Q from rfl,coeff_sub,w0,q0,sub_zero]
  have eq : D*R=Q*Q := by
    apply mul_left_cancel₀ (show V≠0 from fun h => nz (by rw [h,coeff_zero]))
    dsimp only [D]
    linear_combination ur*Q-uq*R
  obtain ⟨bd,br⟩ := separate bq eq (fun i => by rw [show D=W-Q from rfl,coeff_sub];exact can i)
  have shift : Q=X^p*D := binary_square bd bq br d0 lq q eq
  have diff : U*X^p=V+V*X^p := by
    apply mul_right_cancel₀ (show D≠0 from fun h => by rw [h,coeff_zero] at d0;exact zero_ne_one d0)
    have w : W=D+Q := (sub_add_cancel W Q).symm
    calc
      _ = U*Q := by rw [mul_assoc,←shift]
      _ = V*W := uq
      _ = _ := by rw [w,mul_add,add_mul,mul_assoc,←shift]
  have line := congrArg (fun f : ZP => f.coeff (p+p)) diff
  dsimp only at line
  rw [coeff_mul_X_pow,coeff_add,coeff_mul_X_pow,up,vp] at line
  have s := bv (p+p)
  omega

end Green28R38
