import Frame24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24.Frame
variable {A B : Poly} {t a : ℕ} (H : Frame A B t a)
include H

theorem initial_values : atZ B (t:ℤ)=1-A.coeff t ∧ atZ B ((t:ℤ)+a)=A.coeff t ∧
    tailRead A B t=0 ∧ atZ B ((t:ℤ)-a)=0 ∧ tailRead A B ((t:ℤ)+a)=1-A.coeff t := by
  have a0:=H.ap
  have z : atZ B 0=1:=by simpa only [atZ,le_refl,if_true,Int.toNat_zero] using H.S.b0
  have pair:=H.contact (e:=0) (by omega) z
  simp only [add_zero] at pair
  have b:=mass_bounds H.S (t:ℤ)
  rw [sub_self,z,mul_one,pair.1] at b
  have zm : tailRead A B t=0:=by linarith only [b.1,b.2]
  have s:=tail_slot H.S H.au H.ap (t:ℤ)
  have mid : atZ B ((t:ℤ)-a)=0:=by linarith only [zm,s,zread_nonneg H.S.hb ((t:ℤ)-a)]
  have row:=mass_row H.S ((t:ℤ)+a)
  have az:= (H.S.least_unit_contact H.au H.ap H.least).1
  rw [show (t:ℤ)+a-t=a by ring,atZ_nat,az,mul_zero,add_zero,pair.2] at row
  have fill:=(zread_binary H.S.bits ((t:ℤ)+a)).resolve_left (by intro e;linarith only [e,row,H.S.positive,(mass_bounds H.S ((t:ℤ)+a)).1])
  exact ⟨pair.1,pair.2,zm,mid,by linarith only [fill,row]⟩

theorem quotient_end_values : H.Q 1 (2*(t:ℤ))=1 ∧ H.Q 1 (2*(t:ℤ)+a)=0 := by
  obtain ⟨bt,ba,zt,bta,za⟩:=H.initial_values
  let u:=A.coeff t
  let e:=atZ B ((t:ℤ)-2*a)
  have shallow:=H.shallow
  have deep:=H.deep
  have ep:=zread_nonneg H.S.hb ((t:ℤ)-2*a)
  have ec:=zread_cap H.S ((t:ℤ)-2*a)
  have thin:=H.small3 (i:=(t:ℤ)) (by omega)
  rw [bt,zt,sub_zero] at thin
  have wide:=H.small4 (i:=(t:ℤ)+a) (by omega)
  rw [add_sub_cancel_right,show (t:ℤ)+a-2*a=t-a by ring,show (t:ℤ)+a-3*a=t-2*a by ring,ba,za,zt,bta] at wide
  have fq:=H.first (i:=2*(t:ℤ)) (by omega)
  rw [show 2*(t:ℤ)-t=t by ring,thin] at fq
  change (H.Q 1 (2*(t:ℤ)):ℝ)=atZ B (2*(t:ℤ))+u*(1-u+e) at fq
  have cap:=(mass_bounds H.S (2*(t:ℤ))).2
  rw [show 2*(t:ℤ)-t=t by ring,bt] at cap
  have nn:=(mass_bounds H.S (2*(t:ℤ))).1
  have ec' : e≤1:=ec
  have up : 0<u:=H.S.positive
  have ub : u<1:=H.S.below
  have positive : 0< (H.Q 1 (2*(t:ℤ)):ℝ):=by
    linarith only [fq,zread_nonneg H.S.hb (2*(t:ℤ)),mul_pos up (show 0<1-u+e by dsimp only [e];linarith only [ub,ep])]
  have less : (H.Q 1 (2*(t:ℤ)):ℝ)<2:=by
    change _+_+u*(1-u)≤1 at cap
    nlinarith only [fq,cap,nn,ub,mul_le_mul_of_nonneg_left ec' up.le]
  have lowi : 0<H.Q 1 (2*(t:ℤ)):=by exact_mod_cast positive
  have hii : H.Q 1 (2*(t:ℤ))<2:=by exact_mod_cast less
  have one : H.Q 1 (2*(t:ℤ))=1:=by omega
  rw [one,Int.cast_one] at fq
  have g:=H.first (i:=2*(t:ℤ)+a) (by omega)
  rw [show 2*(t:ℤ)+a-t=t+a by ring,wide] at g
  change (H.Q 1 (2*(t:ℤ)+a):ℝ)=atZ B (2*(t:ℤ)+a)+u*(u-(1-u)+2*0-0-e) at g
  have low : (-1:ℝ)<H.Q 1 (2*(t:ℤ)+a):=by
    nlinarith only [g,zread_nonneg H.S.hb (2*(t:ℤ)+a),mul_le_mul_of_nonneg_left ec' up.le,sq_nonneg (2*u-1)]
  have all:=(mass_bounds H.S (2*(t:ℤ)+a)).2
  rw [show 2*(t:ℤ)+a-t=t+a by ring,ba] at all
  have pair:=tail_slot H.S H.au H.ap (2*(t:ℤ)+a)
  rw [add_sub_cancel_right] at pair
  change _+_+u*u≤1 at all
  have high : (H.Q 1 (2*(t:ℤ)+a):ℝ)≤0:=by nlinarith only [g,fq,all,pair]
  have l : -1<H.Q 1 (2*(t:ℤ)+a):=by exact_mod_cast low
  have h : H.Q 1 (2*(t:ℤ)+a)≤0:=by exact_mod_cast high
  exact ⟨one,by omega⟩

end Green28R24.Frame
