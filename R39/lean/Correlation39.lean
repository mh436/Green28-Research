import Mixed38

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R39
variable {D R P Q : ZP}

/-- Two nonnegative shifts give both signs of the relative lag. -/
theorem correlation (eq : D*R=P*Q) (bp : BitsZ P) (bq : BitsZ Q) (i j : ℕ) :
    0 ≤ ∑ n∈(X^i*D).support, (X^i*D).coeff n * (X^j*R).coeff n := by
  have e : (X^i*D)*(X^j*R)=(X^i*P)*(X^j*Q) := by
    rw [mul_mul_mul_comm,eq,mul_mul_mul_comm (X^i) P]
  exact gram_nonneg e (shift_bits bp).1 (shift_bits bq).1

/-- A binary square cannot have a nonzero binary divisor supported
    inside Q whose complementary factor is everywhere disjoint. -/
theorem second_gram (eq : D*R=Q*Q) (bq : BitsZ Q)
    (sub : ∀ i, R.coeff i=0 ∨ (R.coeff i=1 ∧ Q.coeff i=1 ∧ D.coeff i=0))
    {p : ℕ} (hit : R.coeff p=1) : False := by
  have eq' : (D-Q-Q+R)*R=(Q-R)*(Q-R) := by linear_combination eq
  have b : BitsZ (Q-R) := by
    intro i
    rw [coeff_sub]
    have := bq i
    have := sub i
    omega
  apply gram_block eq' b b _ (k:=p)
  · obtain ⟨_,q,d⟩ := (sub p).resolve_left (by omega)
    simp [coeff_sub,coeff_add,hit,d,q]
  · intro i
    rcases sub i with h|⟨r,q,d⟩
    · rw [h,mul_zero]
    · simp [coeff_sub,coeff_add,r,d,q]

end Green28R39
