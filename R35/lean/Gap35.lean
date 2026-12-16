import Filling35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {g P A B U V : Poly} {p t h j : ℕ} {φ : Form}

theorem strictOriented (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (hm : 2≤h) (orient : t<p) : h*(p+t)<B.natDegree := by
  refine lt_of_le_of_ne (weakDegree H L top) ?_
  intro eq
  obtain ⟨g,P,vg,split,ng,one,rat,deg⟩ := tightDivision H L top eq (by omega)
  have zero := purePowers H L top eq vg split ng (k:=0) (by omega)
  rw [pow_zero,one_mul,Nat.sub_zero] at zero
  have gap (i : ℕ) (i0 : 0<i) (ip : i<p) : P.coeff i=0 := by
    induction i using Nat.strong_induction_on with
    | h i ih =>
      obtain ⟨e,b⟩ := earlyBit H L dim top ip
      rw [zero] at e
      exact powerGap hm one (integralPart H L vg split one rat ip.ne) i0
        (fun j j0 ji => ih j ji j0 (lt_trans ji ip)) (e ▸ b)
  have m := bitAt H L.toLine dim top (j:=p+t) (by
    intro k kp kh
    rcases (show 1≤k from kp).eq_or_lt with e|ge
    · subst k
      rw [purePowers H L top eq vg split ng kh,pow_one,Z,neg_mul,coeff_neg,shift_read,
        firstPowerCoeff one L.later (fun i i0 it => gap i i0 (lt_trans it orient)),
        gap _ L.later orient,mul_zero,neg_zero]
    have le := Nat.mul_le_mul_right p (show 2≤k from ge)
    exact (rays H L top kh).low _ (by omega))
  have bit := m.2
  rw [m.1,zero] at bit
  have stop : (P^h).coeff (p+t)=h*P.coeff (p+t) := by
    have exactRow (n : ℕ) : (P^n).coeff (p+t)=n*P.coeff (p+t) := by
      induction n with
      | zero => simp [coeff_one,show p+t≠0 by omega]
      | succ n ih =>
        have low : Below (P-1) p := by
          intro i hi
          rw [coeff_sub,coeff_one]
          split
          · next e => rw [e,one,sub_self]
          next e => rw [gap i (Nat.pos_of_ne_zero e) hi,sub_zero]
        have stage (r : ℕ) : Below (P^r-1) p := by
          induction r with
          | zero => intro i _;simp
          | succ r ih =>
            rw [show P^(r+1)-1=(P^r-1)+P^r*(P-1) by ring]
            intro i hi
            rw [coeff_add,ih i hi,below_mul (below_zero _) low i (by omega),add_zero]
        have vanish := below_mul (stage n) low (p+t) (by omega)
        rw [sub_mul,mul_sub,one_mul,mul_one,←pow_succ,coeff_sub,coeff_sub,coeff_sub,
          coeff_one,if_neg (show p+t≠0 by omega)] at vanish
        rw [Nat.cast_succ]
        linarith only [vanish,ih]
    exact exactRow h
  have late := L.later
  have iv := integralPart H L vg split one rat (i:=p+t) (by omega)
  have nz : P.coeff (p+t)≠0 := by
    rw [←deg]
    exact leadingCoeff_ne_zero.mpr (show P ≠ 0 by intro z; rw [z,coeff_zero] at one; exact zero_ne_one one)
  exact nz (forced_zero hm iv stop bit)

end Green28R35
