import Both38

noncomputable section
open Polynomial Green28R34
namespace Green28R38
variable {D Q R : ZP}

/-- Common leading position plus pointwise integrality in {0,1} enforces equality. -/
theorem bit_rigidity (bd : BitsZ D) (bq : BitsZ Q) (br : BitsZ R)
    {l : ℕ} (lq : Low Q l) (lr : Low R l) (q : Q.coeff l=1) (r : R.coeff l=1)
    (eq : D*R=Q*Q) : D=Q ∧ R=Q := by
  have pair : (D-Q)*R=(Q-R)*Q := by linear_combination eq
  have loop (i : ℕ) : D.coeff i = Q.coeff i ∧ R.coeff i = Q.coeff i := by
    induction i using Nat.strong_induction_on with
    | h i ih =>
      have ld : Low (D-Q) i := fun j hj => by rw [coeff_sub,(ih j hj).1,sub_self]
      have le : Low (Q-R) i := fun j hj => by rw [coeff_sub,(ih j hj).2,sub_self]
      have w := (firstProduct ld lr).2
      rw [pair,(firstProduct le lq).2,r,q,mul_one,mul_one,coeff_sub,coeff_sub] at w
      have := bd i
      have := bq i
      have := br i
      omega
  exact ⟨Polynomial.ext fun i => (loop i).1,Polynomial.ext fun i => (loop i).2⟩

theorem shift_bits {p : ℕ} (b : BitsZ D) :
    BitsZ (X^p * D) ∧ Low (X^p * D) p := by
  constructor
  · intro i
    rw [coeff_X_pow_mul']
    split
    · exact b _
    · exact .inl rfl
  · intro i hi
    rw [coeff_X_pow_mul',if_neg (not_le.mpr hi)]

theorem binary_square (bd : BitsZ D) (bq : BitsZ Q) (br : BitsZ R) (d : D.coeff 0=1)
    {p : ℕ} (lq : Low Q p) (q : Q.coeff p=1) (eq : D*R=Q*Q) : Q=X^p*D := by
  obtain ⟨lr,r⟩ := transmit d eq lq lq
  rw [q,one_mul] at r
  obtain ⟨bb,_⟩ := shift_bits (p:=p+p) bd
  obtain ⟨bc,_⟩ := shift_bits (p:=p) bq
  have e : (X^(p+p)*D)*R=(X^p*Q)*(X^p*Q) := by rw [mul_assoc,eq,pow_add];ring
  have qc : (X^p*Q).coeff (p+p)=1 := by rw [coeff_X_pow_mul,q]
  have low : Low (X^p*Q) (p+p) := by
    intro i hi
    rw [coeff_X_pow_mul']
    split
    · exact lq _ (by omega)
    · rfl
  have h := (bit_rigidity bb bc br low lr qc r e).1
  rw [pow_add,mul_assoc] at h
  exact (mul_left_cancel₀ (pow_ne_zero p (X_ne_zero (R:=ℤ))) h).symm

end Green28R38
