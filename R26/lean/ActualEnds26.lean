import Reads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B : Poly} {t a : ℕ} (H : Reads A B t a)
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
  have s:=tail_slot H.S H.au H.ap.ne' (t:ℤ)
  have mid : atZ B ((t:ℤ)-a)=0:=by linarith only [zm,s,zread_nonneg H.S.hb ((t:ℤ)-a)]
  have row:=mass_row H.S ((t:ℤ)+a)
  have az:= (H.S.least_unit_contact H.au H.ap.ne' H.least).1
  rw [show (t:ℤ)+a-t=a by ring,atZ_nat,az,mul_zero,add_zero,pair.2] at row
  have fill:=(zread_binary H.S.bits ((t:ℤ)+a)).resolve_left (by intro e;linarith only [e,row,H.S.positive,(mass_bounds H.S ((t:ℤ)+a)).1])
  exact ⟨pair.1,pair.2,zm,mid,by linarith only [fill,row]⟩

theorem nonzero_reads : 0<atZ B (3*(t:ℤ)) ∧ 0<atZ B (3*(t:ℤ)+a) := by
  have S:=H.S
  have p : 0<B.coeff (3*t):=lt_of_le_of_ne (S.hb _) (Ne.symm (mem_fracs.mp (triple_position S)).1)
  have pos:=fractional_rep S (by decide : 0<3) (normalized_degree_ge_four S) (by decide) (second_tower S H.au H.ap.ne' H.least 3)
  have p' : 0<B.coeff (3*t+a):=lt_of_le_of_ne (S.hb _) (Ne.symm (mem_fracs.mp pos).1)
  rw [show 3*(t:ℤ)=((3*t:ℕ):ℤ) by push_cast;ring,show ((3*t:ℕ):ℤ)+a=((3*t+a:ℕ):ℤ) by push_cast;ring,atZ_nat,atZ_nat]
  exact ⟨p,p'⟩

theorem real_ends {h : ℕ} (dim : A.natDegree=t+(t+h)) (pos : 0<h) :
    let j:ℤ:=(t:ℤ)-h
    let v:=j+a
    atZ B j=0 ∧ atZ B v=0 ∧ atZ B (v-t)=0 := by
  let d:=A.natDegree
  let j:ℤ:=(t:ℤ)-h
  let v:ℤ:=j+a
  have ap:=H.ap
  have deep:=H.deep
  have ad : a<d:=by dsimp [d];omega
  have du : d∈units A:=mem_units.mpr H.S.ma.coeff_natDegree
  have three (i:ℤ):=unit_three H.S (mem_units.mpr H.S.a0) du (mem_units.mpr (mirror_unit H.S H.pal H.au))
    (by omega) (by dsimp [d] at *;omega) (by dsimp [d] at *;omega) i
  have q:=three (3*(t:ℤ))
  have q':=three (3*(t:ℤ)+a)
  have d' : ((d-a:ℕ):ℤ)=(d:ℤ)-a:=by omega
  simp only [Nat.cast_zero,sub_zero] at q q'
  rw [show 3*(t:ℤ)-d=j by dsimp [j];omega,show 3*(t:ℤ)-((d-a:ℕ):ℤ)=v by dsimp [j,v];omega] at q
  rw [show 3*(t:ℤ)+a-d=v by dsimp [j,v];omega,show 3*(t:ℤ)+a-((d-a:ℕ):ℤ)=v+a by dsimp [j,v];omega] at q'
  obtain ⟨nz,nza⟩:=H.nonzero_reads
  have sum : atZ B v+atZ B (v+a)<1:=by linarith only [q',nza,signed_bit_cap H.S.bits (3*(t:ℤ)+a)]
  have jz:=(zread_low H.S (show j<t by dsimp [j];omega)).resolve_right (by intro eq;linarith only [eq,q,nz,signed_bit_cap H.S.bits (3*(t:ℤ)),zread_nonneg H.S.hb v])
  have small : v-t<a:=by dsimp [v,j];omega
  have ez:=(zread_low H.S (show v-t<t by omega)).resolve_right (by
    intro e
    have cc:=H.contact small e
    rw [show (t:ℤ)+(v-t)=v by ring] at cc
    linarith only [sum,cc.1,cc.2])
  have e:=H.first (i:=v) (by dsimp [v,j];omega)
  rw [H.early 1 small,ez,mul_zero,add_zero] at e
  have lo : (0:ℝ)≤H.Q 1 v:=by rw [e];exact zread_nonneg H.S.hb _
  have hi : (H.Q 1 v:ℝ)<1:=by linarith only [e,sum,zread_nonneg H.S.hb (v+a)]
  have li : 0≤H.Q 1 v:=by exact_mod_cast lo
  have hi' : H.Q 1 v<1:=by exact_mod_cast hi
  have zero : H.Q 1 v=0:=by omega
  rw [zero,Int.cast_zero] at e
  exact ⟨jz,e.symm,ez⟩

end Green28R26.Reads
