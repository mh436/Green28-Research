import ThirdPrefix22

noncomputable section
open Polynomial Green28R21
namespace Green28R22

def offsets (m P D : ℤ[X]) (k t j : ℕ) : ℤ :=
  (-m.coeff (k+3))*shifted (P^(k+3)*D) t j +
    m.coeff (k+2)*shifted (P^(k+2)*D) (2*t) j

theorem shift_agree {P R D : ℤ[X]} {i v : ℕ} (n : ℕ)
    (p0 : P.coeff 0=1) (r0 : R.coeff 0=1) (d0 : D.coeff 0=1)
    (vp : 0<v) (early : ∀a<i,P.coeff a=R.coeff a) :
    shifted (R^n*D) v i=shifted (P^n*D) v i := by
  by_cases fit : v≤i
  · rw [shifted,shifted,if_pos fit,if_pos fit]
    have lt : i-v<i:=by omega
    have e:=power_gap P R D (i-v) n p0 r0 d0 (fun a ha=>early a (ha.trans lt))
    rw [early _ lt,sub_self,mul_zero] at e
    exact (sub_eq_zero.mp e).symm
  · simp [shifted,fit]

/-- The first discrepancy of the two masks would contribute at least four.
    The hypothesis bounds the actual first- and second-shift differences. -/
theorem third_compare {m P R D : ℤ[X]} {k t s : ℕ} (ts : t<s) (pt : 0<t)
    (top : m.coeff (k+4)=1) (p0 : P.coeff 0=1) (r0 : R.coeff 0=1) (d0 : D.coeff 0=1)
    (pb : bitZ P) (rb : bitZ R) (fb : bitZ (mix m P (-X^t) (k+4)*D))
    (gb : bitZ (mix m R (-X^s) (k+4)*D))
    (close : ∀j<3*t, -2≤offsets m P D k t j-offsets m P D k s j ∧
      offsets m P D k t j-offsets m P D k s j≤2)
    (pair : P.coeff (3*t)=R.coeff (3*t))
    (filled : (mix m P (-X^t) (k+4)*D).coeff (3*t)=1) :
    1-(mix m R (-X^s) (k+4)*D).coeff (3*t) =
      -m.coeff (k+1)+offsets m P D k t (3*t)-offsets m P D k s (3*t) := by
  let F:=mix m P (-X^t) (k+4)*D
  let G:=mix m R (-X^s) (k+4)*D
  have diff (j) (le : j≤3*t) (same : ∀i<j,P.coeff i=R.coeff i) :
      F.coeff j-G.coeff j=((k+4:ℕ):ℤ)*(P.coeff j-R.coeff j)+
       (offsets m P D k t j-offsets m P D k s j)+
       (-m.coeff (k+1))*shifted (P^(k+1)*D) (3*t) j := by
    have f:=third_row m P D k t j top (by omega)
    have g:=third_row m R D k s j top (by omega)
    rw [shift_agree _ p0 r0 d0 (by omega : 0<s) same,
      shift_agree _ p0 r0 d0 (by omega : 0<2*s) same,
      show shifted (R^(k+1)*D) (3*s) j=0 by simp [shifted,show ¬3*s≤j by omega]] at g
    dsimp only [F,G,offsets]
    linarith only [f,g,power_gap P R D j (k+4) p0 r0 d0 same]
  have ident (j : ℕ) : j<3*t → P.coeff j=R.coeff j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lt
      have e:=diff j lt.le (fun i hi=>ih i hi (hi.trans lt))
      rw [show shifted (P^(k+1)*D) (3*t) j=0 by simp [shifted,not_le_of_gt lt],mul_zero,add_zero] at e
      have bf : F.coeff j=0 ∨ F.coeff j=1:=fb j
      have bg : G.coeff j=0 ∨ G.coeff j=1:=gb j
      have c:=close j lt
      have n : (4:ℤ)≤(k+4:ℕ):=by push_cast;omega
      rcases pb j with p|p <;> rcases rb j with r|r <;> rw [p,r] at e ⊢ <;> omega
  have e:=diff (3*t) le_rfl ident
  rw [pair,sub_self,mul_zero,zero_add,show F.coeff (3*t)=1 from filled,
    show shifted (P^(k+1)*D) (3*t) (3*t)=1 by simp [shifted,mul_coeff_zero,zero_pow_coeff P p0,d0],
    mul_one] at e
  dsimp only [G] at e
  linarith only [e]

end Green28R22
