import NormForm21

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R21

def shifted (D : ℤ[X]) (a i : ℕ) : ℤ := if a≤i then D.coeff (i-a) else 0

theorem shift_coeff (D : ℤ[X]) (a i : ℕ) : (X^a*D).coeff i=shifted D a i:=coeff_X_pow_mul' _ _ _

theorem zero_pow_coeff (P : ℤ[X]) (p : P.coeff 0=1) (n : ℕ) : (P^n).coeff 0=1 := by
  change (constantCoeff : ℤ[X] →+* ℤ) (P^n)=1
  rw [map_pow];change P.coeff 0^n=1;rw [p,one_pow]

theorem first_row (m P D : ℤ[X]) (n t i : ℕ) (top : m.coeff (n+1)=1) :
    (mix m P (-X^t) (n+1)*D).coeff i=(P^(n+1)*D).coeff i-shifted (mix m P (-X^t) n*D) t i := by
  simp only [mix,top,C_1,one_mul,neg_mul,neg_add_rev,add_mul,neg_mul,mul_assoc,coeff_add,coeff_neg,
    shift_coeff,sub_eq_add_neg]

theorem short_trace (m P R D : ℤ[X]) {k t s : ℕ} (ts : t<s) (pt : 0<t)
    (top : m.coeff (k+2)=1) (p0 : P.coeff 0=1) (r0 : R.coeff 0=1) (d0 : D.coeff 0=1)
    (pbits : bitZ P) (rbits : bitZ R)
    (fb : bitZ (mix m P (-X^t) (k+2)*D)) (gb : bitZ (mix m R (-X^s) (k+2)*D))
    (ft : (mix m P (-X^t) (k+2)*D).coeff t=1) (pair : P.coeff t=R.coeff t) :
    -(m.coeff (k+1))=0 ∨ -(m.coeff (k+1))=1 := by
  let F:=mix m P (-X^t) (k+2)*D
  let G:=mix m R (-X^s) (k+2)*D
  have short (j) (lo : j<t) : F.coeff j-G.coeff j=(P^(k+2)*D).coeff j-(R^(k+2)*D).coeff j := by
    dsimp [F,G]
    rw [first_row _ _ _ _ _ _ top,first_row _ _ _ _ _ _ top]
    simp [shifted,not_le_of_gt lo,not_le_of_gt (lo.trans ts)]
  have same (j : ℕ) : j<t → P.coeff j=R.coeff j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lo
      have e:=(short j lo).trans (power_gap _ _ _ _ _ p0 r0 d0 (fun i hi=>ih i hi (hi.trans lo)))
      have hh : (2:ℤ)≤(k+2:ℕ):=by push_cast;omega
      rcases fb j with fj|fj <;> rcases gb j with gj|gj <;>
        rcases pbits j with pj|pj <;> rcases rbits j with rj|rj <;>
        dsimp only [F,G] at e <;> rw [fj,gj,pj,rj] at e <;> omega
  have eq0:=power_gap P R D t (k+2) p0 r0 d0 same
  rw [pair,sub_self,mul_zero] at eq0
  have g0:=gb t
  have h:=first_row m P D (k+1) t t top
  have h':=first_row m R D (k+1) s t top
  rw [ft] at h
  simp only [shifted,le_refl,if_true,Nat.sub_self,mul_coeff_zero,mix_at_zero m P pt p0,d0,mul_one] at h
  simp only [shifted,not_le_of_gt ts,if_false,sub_zero] at h'
  have value : (mix m R (-X^s) (k+2)*D).coeff t=1+m.coeff (k+1) := by
    linarith only [h,h',eq0]
  rcases g0 with z|z <;> rw [z] at value <;> omega

end Green28R21
