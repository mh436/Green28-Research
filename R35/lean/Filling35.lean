import Pure35
import ReadBit35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {g P A B U V : Poly} {p t h j : ℕ} {φ : Form}

theorem integralPart (H : Normalized A B) (L : Ends A U V p t)
    (vg : V=X^p*g) (split : U=g*P) (one : P.coeff 0=1)
    (rat : ∀ i, ∃ q : ℚ, P.coeff i=(q:ℝ)) {i : ℕ} (ne : i≠p) :
    ∃ z : ℤ, P.coeff i = (z:ℝ) := by
  let W := P + C (A.coeff p)*X^p
  have fact : A = W*g := by
    have f : A=U + C (A.coeff p)*V := by
      ext r
      rw [coeff_add,coeff_C_mul,lineRead L.toLine r,mul_comm]
    rw [f,vg,split]
    dsimp [W]
    ring
  have g0 := L.u0
  rw [split,mul_coeff_zero,one,mul_one] at g0
  have w0 : W.coeff 0=1 := by
    rw [show W=P + C (A.coeff p)*X^p from rfl,coeff_add,coeff_C_mul,coeff_X_pow,
      if_neg L.pos.ne,one,mul_zero,add_zero]
  have b : Binary (W.reverse*(g*B).reverse) := by
    rw [←reverse_mul_of_domain,←mul_assoc,←fact]
    exact (bit_reflect _ _).2 H.bits
  have gb : (g*B).coeff 0=1 := by rw [mul_coeff_zero,g0,H.b0,mul_one]
  have e := factor_integral (monic_reflect_unit W _ le_rfl w0)
    (monic_reflect_unit (g*B) _ le_rfl gb) b ((revAt W.natDegree) i)
  change IsIntegral ℤ (W.reverse.coeff (revAt W.natDegree i)) at e
  rw [coeff_reverse,revAt_invol] at e
  have iw : W.coeff i=P.coeff i := by
    simp only [W,coeff_add,coeff_C_mul,coeff_X_pow,if_neg ne,mul_zero,add_zero]
  exact rationalIntegral (iw ▸ e) (rat i)

theorem firstPowerCoeff (one : P.coeff 0=1) (j0 : 0<j)
    (gap : ∀ i, 0<i → i<j → P.coeff i=0) (h : ℕ) :
    (P^h).coeff j = h*P.coeff j := by
  have lo : Below (P-1) j := by
    intro i hi
    rw [coeff_sub,coeff_one]
    by_cases e : i=0
    · simp [e,one]
    rw [if_neg e,gap i (Nat.pos_of_ne_zero e) hi,sub_zero]
  have unit (n : ℕ) : (P^n).coeff 0=1 := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ,mul_coeff_zero,ih,one,mul_one]
  induction h with
  | zero => simp [coeff_one,j0.ne']
  | succ n ih =>
    have eq := at_unit (unit n) lo
    rw [mul_sub,mul_one,← pow_succ,coeff_sub,coeff_sub,coeff_one,if_neg j0.ne',sub_zero] at eq
    rw [sub_eq_iff_eq_add,ih] at eq
    change (P^(n+1)).coeff j = (↑(n+1:ℕ):ℝ) * P.coeff j
    rw [eq,Nat.cast_add,Nat.cast_one]
    ring

theorem forced_zero {m : ℕ} (hm : 2≤h)
    (int : ∃ z : ℤ, P.coeff m=(z:ℝ))
    (eq : (P^h).coeff m=h*P.coeff m)
    (bit : (P^h).coeff m=0 ∨ (P^h).coeff m=1) :
    P.coeff m=0 := by
  obtain ⟨z,hz⟩ := int
  rw [eq,hz] at bit
  have ge : (2:ℝ) ≤ h := by exact_mod_cast hm
  have pos : (0:ℝ)<h := by linarith
  rw [hz]
  rcases bit with e|e
  · exact (mul_eq_zero.mp e).resolve_left pos.ne'
  by_cases le : z≤0
  · have q : (z:ℝ)≤0 := by exact_mod_cast le
    have := mul_nonpos_of_nonneg_of_nonpos pos.le q
    linarith
  have q : (1:ℝ)≤z := by exact_mod_cast (show (1:ℤ)≤z by omega)
  have := mul_le_mul_of_nonneg_left q pos.le
  linarith

theorem powerGap {m : ℕ} (hm : 2≤h) (one : P.coeff 0=1)
    (int : ∃ z : ℤ, P.coeff m=(z:ℝ)) (m0 : 0<m)
    (gap : ∀ i, 0<i → i<m → P.coeff i=0)
    (bit : (P^h).coeff m=0 ∨ (P^h).coeff m=1) :
    P.coeff m=0 := by
  exact forced_zero hm int (firstPowerCoeff one m0 gap h) bit

end Green28R35
