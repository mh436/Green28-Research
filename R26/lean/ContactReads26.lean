import OriginalGrid26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)
include H

theorem contact_pair {x:ℕ} (place:t=3*a+x) (small:x<a)
    (two:(unitMask A).coeff (2*a)=1) (deg:(minpoly ℤ (A.coeff t)).natDegree=4) :
    H.Q 1 (2*(t:ℤ))=1 ∧ H.Q 1 (2*(t:ℤ)+a)=0 :=by
  have ap:=H.ap
  have au:2*a∈units A:=by apply mem_units.mpr;by_contra e;rw [unitMask_coeff,if_neg e] at two;contradiction
  have gap (p:ℕ) (pu:p∈units A) (gt:2*a<p):2*a+x<p:=by
    by_contra! lo
    have eq:=third_band_unique H.S H.pal H.au ap.ne' H.least (by omega) deg au le_rfl (by omega) pu gt.le (by omega)
    omega
  obtain ⟨f,g⟩:=H.inverse_pair place small gap
  simp only [two,Int.cast_one,mul_one,show (2:ℝ)-1=1 by norm_num,one_mul] at f g
  have adj:=H.adjacent ((a+x:ℕ):ℤ)
  rw [show ((a+x:ℕ):ℤ)-(a:ℤ)=x by omega,atZ_nat,atZ_nat] at adj
  have pair:=H.quotient_options f g (Or.inr ⟨add_nonneg (H.S.hb _) (H.S.hb _),adj⟩)
  rcases pair with ⟨e,_⟩|⟨_,v⟩
  · linarith only [e,H.S.hb (a+x),H.S.hb x]
  exact v

theorem contact_inverse {x:ℕ} (place:t=3*a+x) (xp:0<x) (small:x<a)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (two:(unitMask A).coeff (2*a)=1) (three:(unitMask A).coeff (3*a)=0)
    (b3:atZ B (3*(a:ℤ))=0) (b4:atZ B (4*(a:ℤ))=0) :
    H.U 1 (3*(a:ℤ))=1 ∧ -2≤H.U 1 (4*(a:ℤ)) ∧
    ∀k:ℤ,k<3*(a:ℤ) → H.U 1 k=atZ B k-atZ B (k-a) :=by
  have ap:=H.ap
  obtain ⟨L,mask,l0⟩:=long_mask H.S deg H.pal H.au ap.ne' H.least (by omega) two
  have b1:atZ B (a:ℤ)=0:=by rw [atZ_nat];exact (H.S.least_unit_contact H.au ap.ne' H.least).1
  have un:A.coeff (2*a)=1:=by by_contra e;rw [unitMask_coeff,if_neg e] at two;contradiction
  have b2:atZ B (2*(a:ℤ))=0:=by rw [show 2*(a:ℤ)=((2*a:ℕ):ℤ) by omega,atZ_nat];exact opposite_unit_hole H.S (by omega) un
  have b0:atZ B 0=1:=by simpa [atZ] using H.S.b0
  have tform (i:ℤ):tailRead A B i=atZ B (i-a)+atZ B (i-2*a)+atZ (asReal L*B) (i-3*a):=by
    have pol:asReal (unitMask A-1)*B=X^a*B+X^(2*a)*B+X^(3*a)*(asReal L*B):=by rw [mask];simp [asReal];ring
    rw [←tail_as_polynomial H.S,pol,atZ_add,atZ_add,atZ_shift,atZ_shift,atZ_shift];push_cast;ring
  have lz:atZ (asReal L*B) 0=0:=by
    change (asReal L*B).coeff 0=0
    rw [mul_coeff_zero,as_real_coeff,l0,three];norm_num
  have t3:=tform (3*(a:ℤ))
  rw [show 3*(a:ℤ)-a=2*a by ring,show 3*(a:ℤ)-2*a=a by ring,sub_self,b1,b2,lz] at t3
  have t2:=tform (2*(a:ℤ))
  rw [show 2*(a:ℤ)-a=a by ring,sub_self,b0,b1,atZ_neg _ (show 2*(a:ℤ)-3*a<0 by omega)] at t2
  have j:=H.small4 (i:=3*(a:ℤ)) (by omega)
  rw [show 3*(a:ℤ)-a=2*a by ring,show 3*(a:ℤ)-2*a=a by ring,sub_self,b3,b1,b0] at j
  let U:ℤ[X]:=1+X^a*L
  have band:unitMask A-1=X^a+X^(2*a)*U:=by rw [mask,show 3*a=2*a+a by omega,pow_add];dsimp [U];ring
  have eu:U=C (1:ℤ)+X^(0+1)*(X^(a-1)*L):=by dsimp only [U];rw [C_1,←mul_assoc,←pow_add,show 0+1+(a-1)=a by omega]
  have last:=(tail_coefficients eu (Or.inr rfl) B).2
  simp only [Nat.cast_zero,Int.cast_one,H.S.b0] at last
  have v:=four_band_inverse H.S H.inv band (i:=4*(a:ℤ)) (by push_cast;omega) (by omega)
  rw [show 4*(a:ℤ)-a=3*a by ring,show 4*(a:ℤ)-2*a=2*a by ring,show 4*(a:ℤ)-3*a=a by ring,sub_self,b4,b2,b1,last] at v
  refine ⟨by linarith only [j,t2,t3],?_,?_⟩
  · change -2≤atZ (asReal (H.I^1)*B) (4*(a:ℤ))
    rw [pow_one];linarith only [v,H.tail_upper (4*(a:ℤ)),(mass_bounds H.S (3*(a:ℤ))).1]
  intro k lo
  have tail:=tform k
  rw [atZ_neg _ (show k-3*(a:ℤ)<0 by omega)] at tail
  linarith only [H.small3 lo,tail]

end Green28R26.Reads
