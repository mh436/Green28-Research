import InverseRows24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

structure Frame (A B : Poly) (t a : ℕ) where
  S : Single A B t
  au : a∈units A
  ap : a≠0
  least : ∀p∈units A,p≠0 → a≤p
  pal : unitMask A=(unitMask A).reverse
  deep : 2*a≤t
  shallow : t<3*a
  I : ℤ[X]
  K : ℤ[X]
  L : ℤ[X]
  inv : InverseAt (unitMask A) I (4*t)
  flip : I=1+X^a*K
  k0 : K.coeff 0= -1
  band : unitMask A-1=X^a+X^(2*a)*L

theorem frame_exists {A B : Poly} {t a : ℕ} (S : Single A B t) (au : a∈units A) (ap : a≠0)
    (least : ∀p∈units A,p≠0 → a≤p) (pal : unitMask A=(unitMask A).reverse) (deep : 2*a≤t) (shallow : t<3*a) :
    Nonempty (Frame A B t a) := by
  obtain ⟨L,band⟩:=mask_second S au ap least pal
  obtain ⟨V,p,v⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,inv,flip,k0⟩:=band_inverse (mask_data S).2.2.1 p v (4*t) (by omega)
  exact ⟨⟨S,au,ap,least,pal,deep,shallow,I,K,L,inv,flip,k0,band⟩⟩

namespace Frame
variable {A B : Poly} {t a : ℕ} (H : Frame A B t a)
include H

def U (k : ℕ) (i : ℤ) : ℝ:=atZ (asReal (H.I^k)*B) i
def Q (k : ℕ) (i : ℤ) : ℤ:=atZ (H.I^k*actualWord A B) i

theorem base (i : ℤ) : H.U 0 i=atZ B i:=by simp [U,asReal]
theorem early (k : ℕ) {i : ℤ} (lo : i<a) : H.U k i=atZ B i:=inverse_early_read H.flip k B lo

theorem quotient (k : ℕ) {i : ℤ} (fit : i<4*(t:ℤ)) :
    (H.Q (k+1) i:ℝ)=H.U k i+A.coeff t*H.U (k+1) (i-t) := by
  have h:=real_quotient_row H.S H.inv (H.I^k) (i:=i) (by exact_mod_cast fit)
  simpa only [U,Q,pow_succ H.I k] using h

theorem first {i : ℤ} (fit : i<4*(t:ℤ)) :
    (H.Q 1 i:ℝ)=atZ B i+A.coeff t*H.U 1 (i-t) := by rw [H.quotient 0 fit,H.base]

theorem small3 {i : ℤ} (low : i<3*(a:ℤ)) : H.U 1 i=atZ B i-tailRead A B i+atZ B (i-2*a) := by
  have deep:=H.deep
  simpa only [U,pow_one] using (two_band_inverse H.S H.inv H.band (i:=i) (by push_cast;omega)).1 low

theorem small4 {i : ℤ} (low : i<4*(a:ℤ)) :
    H.U 1 i=atZ B i-tailRead A B i+2*tailRead A B (i-a)-atZ B (i-2*a)-atZ B (i-3*a) := by
  have deep:=H.deep
  simpa only [U,pow_one] using (two_band_inverse H.S H.inv H.band (i:=i) (by push_cast;omega)).2 low

theorem contact {e : ℤ} (tiny : e<a) (hit : atZ B e=1) :
    atZ B ((t:ℤ)+e)=1-A.coeff t ∧ atZ B ((t:ℤ)+e+a)=A.coeff t := by
  have dep:=H.deep
  have u:=H.S.positive
  have v:=H.S.below
  have round (i:ℤ) (q:ℤ):=quotient_one_shift (x:=atZ B i) (q:=q)
    ⟨zread_nonneg H.S.hb i,zread_cap H.S i⟩ u v
  have b0:=H.first (i:=(t:ℤ)+e) (by omega)
  rw [show (t:ℤ)+e-t=e by ring,H.early 1 tiny,hit,mul_one] at b0
  have read:=tail_slot H.S H.au H.ap (e+a)
  rw [add_sub_cancel_right,hit] at read
  have cap:=(mass_bounds H.S (e+a)).2
  have nn:=mul_nonneg (H.S.ha t) (zread_nonneg H.S.hb (e+a-t))
  have b1 : atZ B (e+a)=0:=by linarith only [read,cap,nn,zread_nonneg H.S.hb (e+a)]
  have z : tailRead A B (e+a)=1:=by linarith only [read,cap,b1,nn]
  have b2:=H.first (i:=(t:ℤ)+e+a) (by omega)
  rw [show (t:ℤ)+e+a-t=e+a by ring,H.small3 (by omega),b1,z,atZ_neg _ (show e+a-2*a<0 by omega)] at b2
  exact ⟨(round _ _).1 b0,(round _ _).2 (by linarith only [b2])⟩

theorem reflected_hole {e : ℤ} (tiny : e<a) (hit : atZ B e=1) {p : ℕ} (pu : p∈units A) (pp : p≠0) (pa : p≠a) :
    atZ B ((t:ℤ)+e+p)=0 := by
  let d:=A.natDegree
  have ad : a≤d:=le_natDegree_of_ne_zero (mem_units.mp H.au ▸ one_ne_zero)
  have pd : p≤d:=le_natDegree_of_ne_zero (mem_units.mp pu ▸ one_ne_zero)
  have ap:=H.ap
  have three:=unit_three H.S (mem_units.mpr H.S.ma.coeff_natDegree) (mem_units.mpr (mirror_unit H.S H.pal H.au))
    (mem_units.mpr (mirror_unit H.S H.pal pu)) (by dsimp [d] at *;omega) (by dsimp [d] at *;omega)
    (by dsimp [d] at *;omega) ((t:ℤ)+e+d)
  change atZ B ((t:ℤ)+e+d-d)+atZ B ((t:ℤ)+e+d-((d-a:ℕ):ℤ))+atZ B ((t:ℤ)+e+d-((d-p:ℕ):ℤ))≤_ at three
  rw [add_sub_cancel_right,show (t:ℤ)+e+d-((d-a:ℕ):ℤ)=t+e+a by omega,show (t:ℤ)+e+d-((d-p:ℕ):ℤ)=t+e+p by omega] at three
  have pair:=H.contact tiny hit
  rw [pair.1,pair.2] at three
  linarith only [three,signed_bit_cap H.S.bits ((t:ℤ)+e+d),zread_nonneg H.S.hb ((t:ℤ)+e+p)]

end Frame
end Green28R24
