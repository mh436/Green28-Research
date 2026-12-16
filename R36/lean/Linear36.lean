import Split36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {P S : Poly} {p r m : ℕ}

theorem lowPower (gap : Below (P-1) p) (n : ℕ) : Below (P^n-1) p := by
  induction n with
  | zero => intro i _; simp
  | succ n ih =>
    rw [show P^(n+1)-1=(P^n-1)+P^n*(P-1) by ring]
    intro i hi
    rw [coeff_add,ih i hi,below_mul (below_zero _) gap i (by omega),add_zero]

theorem powerRead (S : Poly) (n : ℕ) (gap : Below (P-1) p) (lt : m<2*p) :
    (P^n*S).coeff m=S.coeff m+n*((P-1)*S).coeff m := by
  induction n with
  | zero => simp
  | succ n ih =>
    have z := below_mul (below_mul (lowPower gap n) gap) (below_zero S) m (by omega)
    have f : (P^n-1)*(P-1)*S=P^(n+1)*S-P^n*S-(P-1)*S := by ring
    rw [f,coeff_sub,coeff_sub,ih] at z
    rw [Nat.cast_succ]
    linarith only [z]

theorem oneGap (one : P.coeff 0=1) (zero : ∀ i, 0<i → i<p → P.coeff i=0) :
    Below (P-1) p := by
  intro i hi
  rw [coeff_sub,coeff_one]
  by_cases e : i=0
  · rw [e,if_pos rfl,one,sub_self]
  rw [if_neg e,zero i (Nat.pos_of_ne_zero e) hi,sub_zero]

theorem firstRead (unit : S.coeff 0=1)
    (gap : Below (P-1) p) (pos : 0<p) (n : ℕ) :
    (P^n*S).coeff p=S.coeff p+n*P.coeff p := by
  have e := at_unit unit gap
  rw [mul_comm,coeff_sub,coeff_one,if_neg pos.ne',sub_zero] at e
  rw [powerRead S n gap (by omega : p<2*p),e]

theorem lowRead (S : Poly) (gap : Below (P-1) p) (lt : r<p) (n : ℕ) :
    (P^n*S).coeff r=S.coeff r := by
  rw [powerRead S n gap (by omega : r<2*p),below_mul gap (below_zero S) r (by omega)]
  simp

theorem pairRead (unit : S.coeff 0=1) (gap : Below (P-1) p)
    (pos : 0<p) (rp : 0<r) (lt : r<p)
    (mid : ∀ i, p<i → i<p+r → P.coeff i=0) (n : ℕ) :
    (P^n*S).coeff (p+r)=S.coeff (p+r)+n*(P.coeff (p+r)+P.coeff p*S.coeff r) := by
  let Q := P-1-C (P.coeff p)*X^p
  have low : Below Q (p+r) := by
    intro i hi
    dsimp only [Q]
    rw [coeff_sub,coeff_C_mul,coeff_X_pow]
    rcases lt_trichotomy i p with l|e|l
    · rw [gap i l,if_neg l.ne,mul_zero,sub_zero]
    · rw [e,if_pos rfl,mul_one,coeff_sub,coeff_one,if_neg pos.ne',sub_zero,sub_self]
    rw [if_neg l.ne',mul_zero,coeff_sub,coeff_one,if_neg (by omega),mid i l hi,sub_zero,sub_zero]
  have e := at_unit unit low
  dsimp only [Q] at e
  rw [mul_comm,sub_mul,mul_assoc (C _),coeff_sub,coeff_C_mul,shift_read,coeff_sub,coeff_sub,
    coeff_C_mul,coeff_X_pow,if_neg (by omega),coeff_one,if_neg (by omega)] at e
  rw [powerRead S n gap (by omega : p+r<2*p)]
  have u : ((P-1)*S).coeff (p+r)=P.coeff (p+r)+P.coeff p*S.coeff r := by linarith only [e]
  rw [u]

end Green28R36
