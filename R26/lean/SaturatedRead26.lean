import LowerReads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)

/-- Integer 2 would force opposite saturated rows to disagree at one and the same position. -/
theorem later_w {j:ℤ} (early:j<t) (band:j<3*(a:ℤ)) (j0:atZ B j=0)
    (v0:atZ B (j+a)=0) (back:atZ B (j+a-t)=0) :
    0≤H.W (j+a) ∧ ((1:ℝ)/2<A.coeff t → H.W (j+a)≤1) :=by
  have dep:=H.deep
  have ap:=H.ap
  obtain ⟨read,w⟩:=H.w_formula (i:=j+a) (by omega) (by omega) back
  have e:=H.small4 (i:=j+a) (by omega)
  rw [v0,add_sub_cancel_right,show j+a-2*a=j-a by ring,show j+a-3*a=j-2*a by ring] at e
  have nn:=(mass_bounds H.S (j+a)).1
  have up:=H.tail_upper j
  have n1:=zread_nonneg H.S.hb (j-a)
  have n2:=zread_nonneg H.S.hb (j-2*a)
  have ceiling: H.Q 2 (j+a)≤2:=by exact_mod_cast (show (H.Q 2 (j+a):ℝ)≤2 by linarith only [read,e,nn,up,n1,n2])
  have cap:H.Q 2 (j+a)≤1:=by
    by_contra! large
    have two:H.Q 2 (j+a)=2:=by omega
    rw [two,Int.cast_ofNat] at read
    have zj:tailRead A B j=1:=by linarith only [read,e,nn,up,n1,n2]
    have gone:atZ B (j-a)=0:=by linarith only [read,e,nn,up,n1,n2]
    have gone':atZ B (j-2*a)=0:=by linarith only [read,e,nn,up,n1,n2]
    have narrow:=H.small3 (i:=j) band
    rw [j0,zj,gone'] at narrow
    have realrow:=H.first (i:=(t:ℤ)+j) (by omega)
    rw [show (t:ℤ)+j-t=j by ring,narrow] at realrow
    have copy:atZ B ((t:ℤ)+j)=A.coeff t:=(quotient_one_shift (q:=H.Q 1 ((t:ℤ)+j))
      ⟨zread_nonneg H.S.hb _,zread_cap H.S _⟩ H.S.positive H.S.below).2 (by linarith only [realrow])
    obtain ⟨p,pu,pp,bp⟩:=tail_hit H.S early zj
    have pa:p≠a:=by intro eq;subst p;rw [gone] at bp;norm_num at bp
    have least:=H.least p pu pp
    have big:2*a≤p:=by by_contra! small;exact no_unit_between H.S H.pal H.au H.ap.ne' H.least (by omega) small pu
    have hole:=H.reflected_hole (e:=j-p) (by omega) bp pu pp pa
    rw [show (t:ℤ)+(j-p)+p=t+j by ring,copy] at hole
    exact H.S.fraction.1 hole
  have bound:H.U 1 (j+a)≤1:=by rw [←read];exact_mod_cast cap
  have adj:=H.adjacent (j-a)
  rw [show j-(a:ℤ)-a=j-2*a by ring] at adj
  have lo:-2≤H.U 1 (j+a):=by linarith only [e,H.tail_upper (j+a),(mass_bounds H.S j).1,adj]
  have non:=sub_nonneg.mpr H.S.below.le
  have nnw:(-1:ℝ)<H.W (j+a):=by
    linarith only [w,H.S.positive,zread_nonneg H.S.hb ((t:ℤ)+(j+a)),mul_le_mul_of_nonneg_left bound non]
  have hh':(-1:ℤ)<H.W (j+a):=by exact_mod_cast nnw
  refine ⟨by omega,?_⟩
  intro half
  have hh:(H.W (j+a):ℝ)<2:=by
    nlinarith only [w,half,zread_cap H.S ((t:ℤ)+(j+a)),mul_le_mul_of_nonneg_left lo non]
  have ii:H.W (j+a)<2:=by exact_mod_cast hh
  omega

end Green28R26.Reads
