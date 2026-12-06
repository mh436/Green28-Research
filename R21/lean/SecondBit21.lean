import SecondRows21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

theorem second_bit {m P R D : ℤ[X]} {k t s : ℕ} (ts : t<s) (pt : 0<t)
    (top : m.coeff (k+3)=1) (p0 : P.coeff 0=1) (r0 : R.coeff 0=1) (d0 : D.coeff 0=1)
    (pb : bitZ P) (rb : bitZ R)
    (fb : bitZ (mix m P (-X^t) (k+3)*D)) (gb : bitZ (mix m R (-X^s) (k+3)*D))
    (trace : -m.coeff (k+2)=0 ∨ -m.coeff (k+2)=1)
    (early : ∀j<t,(P^(k+2)*D).coeff j=0 ∨ (P^(k+2)*D).coeff j=1)
    (mt : (P^(k+2)*D).coeff t=1+m.coeff (k+2))
    (gap : shifted (P^(k+2)*D) s (2*t)=0)
    (pair : P.coeff (2*t)=R.coeff (2*t)) (occupied : (mix m P (-X^t) (k+3)*D).coeff (2*t)=1) :
    m.coeff (k+1)=0 ∨ m.coeff (k+1)=1 := by
  let F:=mix m P (-X^t) (k+3)*D
  let G:=mix m R (-X^s) (k+3)*D
  let M:=P^(k+2)*D
  let M':=R^(k+2)*D
  have rsame (i j : ℕ) (lt : i<j) (same : ∀z<j,P.coeff z=R.coeff z) :
      M'.coeff i=M.coeff i:=by
    have e:=power_gap P R D i (k+2) p0 r0 d0 (fun z hz=>same z (hz.trans lt))
    rw [same i lt,sub_self,mul_zero] at e;exact (sub_eq_zero.mp e).symm
  have shiftR (j) (same : ∀z<j,P.coeff z=R.coeff z) : shifted M' s j=shifted M s j := by
    by_cases lo : s≤j
    · simp [shifted,lo,rsame (j-s) j (by omega) same]
    · simp [shifted,lo]
  have shiftBit (v j : ℕ) (vt : t≤v) (lo : j<2*t) :
      shifted M v j=0 ∨ shifted M v j=1:=by
    by_cases vj : v≤j
    · rw [shifted,if_pos vj];exact early _ (by omega)
    · simp [shifted,vj]
  have ident (j : ℕ) : j<2*t → P.coeff j=R.coeff j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lo
      have same (z) (zl : z<j) :=ih z zl (zl.trans lo)
      have e:=power_gap P R D j (k+3) p0 r0 d0 same
      have f:=second_row m P D k t j top (by omega)
      have g:=second_row m R D k s j top (by omega)
      change G.coeff j=(R^(k+3)*D).coeff j+(-m.coeff (k+2))*shifted M' s j+_ at g
      change F.coeff j=(P^(k+3)*D).coeff j+(-m.coeff (k+2))*shifted M t j+_ at f
      rw [shiftR j same] at g
      have ef : shifted (P^(k+1)*D) (2*t) j=0:=by simp [shifted,not_le_of_gt lo]
      have eg : shifted (R^(k+1)*D) (2*s) j=0:=by simp [shifted,show ¬2*s≤j by omega]
      rw [ef,mul_zero,add_zero] at f;rw [eg,mul_zero,add_zero] at g
      have fl : F.coeff j=0 ∨ F.coeff j=1:=fb j
      have gl : G.coeff j=0 ∨ G.coeff j=1:=gb j
      have l:=shiftBit t j le_rfl lo;have r:=shiftBit s j ts.le lo
      have n : (3:ℤ)≤(k+3:ℕ):=by push_cast;omega
      rcases pb j with a|a <;> rcases rb j with b|b <;> rw [a,b] at e ⊢ <;>
        rcases trace with tr|tr <;> rw [tr] at f g <;> simp only [zero_mul,one_mul] at f g <;> omega
  have e:=power_gap P R D (2*t) (k+3) p0 r0 d0 ident
  rw [pair,sub_self,mul_zero] at e
  have f:=second_row m P D k t (2*t) top (by omega)
  have g:=second_row m R D k s (2*t) top (by omega)
  change G.coeff (2*t)=(R^(k+3)*D).coeff (2*t)+(-m.coeff (k+2))*shifted M' s (2*t)+_ at g
  rw [shiftR _ ident,gap,mul_zero,add_zero] at g
  rw [show shifted (R^(k+1)*D) (2*s) (2*t)=0 by simp [shifted,show ¬2*s≤2*t by omega],mul_zero,add_zero] at g
  rw [occupied,show shifted (P^(k+2)*D) t (2*t)=1+m.coeff (k+2) by simpa [shifted,show t≤2*t by omega,show 2*t-t=t by omega] using mt,
    show shifted (P^(k+1)*D) (2*t) (2*t)=1 by simp [shifted,mul_coeff_zero,zero_pow_coeff P p0,d0],mul_one] at f
  have van : (-m.coeff (k+2))*(1+m.coeff (k+2))=0:=by
    rcases trace with h|h
    · rw [h,zero_mul]
    · have : 1+m.coeff (k+2)=0:=by omega
      rw [this,mul_zero]
  rw [van,add_zero] at f
  have gbit : G.coeff (2*t)=0 ∨ G.coeff (2*t)=1:=gb _
  omega

end Green28R21
