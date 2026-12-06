import ParityWords24
import QuarticBand24
import EightResults23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

theorem parity_contradiction {A B : Poly} {t a s : ℕ} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (early : 2*a<t) (ts : t<s)
    (pref : InverseAt (unitMask A) (stepMask a) s)
    (uniq : ∀i j,Rep (A.coeff t) 2 1 (B.coeff i) → Rep (A.coeff t) 2 1 (B.coeff j) → B.coeff i=B.coeff j) :
    False := by
  let F:=actualWord A B
  let N:=4*(s+t)
  obtain ⟨I,v⟩:=integer_inverse (unitMask A) (mask_data S).2.2.1 N
  obtain ⟨T,shape⟩:=inverse_difference v pref (by dsimp [N];omega)
  let G:=I*F
  let f (j:ℕ):=rowSeries I F t 1 ((2*t+j:ℕ):ℤ) 2
  have deg (j:ℕ):(f j).natDegree≤2:=series_deg _ _ _ _ _ _
  have actual (j:ℕ) (lo:j<t) : aeval (A.coeff t) (f j)=B.coeff (2*t+j):=by
    have e:=series_actual S v 1 (i:=((2*t+j:ℕ):ℤ)) 2 (by dsimp [N];omega) (by push_cast;omega)
    simpa [f,F,asReal] using e
  have coeffs (j:ℕ) : (f j).coeff 2=(I^2*G).coeff j ∧ (f j).coeff 1= -(I^2*F).coeff (t+j) := by
    have c:=series_coeff I F t 1 (i:=((2*t+j:ℕ):ℤ)) 2 2 le_rfl
    have l:=series_coeff I F t 1 (i:=((2*t+j:ℕ):ℤ)) 2 1 (by decide)
    have cj : ((2*t+j:ℕ):ℤ)-(2:ℤ)*t=(j:ℤ):=by push_cast;ring
    exact ⟨by simpa only [f,Nat.cast_ofNat,one_mul,cj,atZ_nat,show (-1:ℤ)^2=1 by decide,show 2+1=3 by decide,show I^3*F=I^2*G by dsimp [G];ring] using c,
      by simpa only [f,Nat.cast_one,one_mul,show ((2*t+j:ℕ):ℤ)-t=((t+j:ℕ):ℤ) by push_cast;ring,atZ_nat,pow_one,neg_one_mul,show 1+1=2 by decide] using l⟩
  obtain ⟨b2,ft,fa,fz⟩:=short_rows S au ap least early ts pref
  have shape_read (i:ℕ) (lo:i<s) : (I^2*G).coeff i=((stepMask a)^2*G).coeff i:=by
    rw [square_exact shape];simp [shifted,not_le_of_gt lo,show ¬2*s≤i by omega]
  have gi (j:ℕ) (lo:j<t) :=initial_cofactor S v lo (show j<N by dsimp [N];omega)
  have gz:=gi 0 (by omega)
  rw [S.b0] at gz
  have g0 : G.coeff 0=1:=by exact_mod_cast gz.symm
  have ga:=gi a (by omega)
  rw [(S.least_unit_contact au ap least).1] at ga
  have ga0 : G.coeff a=0:=by exact_mod_cast ga.symm
  have g2:=gi (2*a) early
  rw [b2] at g2
  have g20 : G.coeff (2*a)=0:=by exact_mod_cast g2.symm
  have top : (f 0).coeff 2=1:=by
    rw [(coeffs _).1,shape_read _ (by omega),step_two]
    simp [shifted,g0,show ¬a≤0 by omega,show ¬2*a≤0 by omega]
  have top' : (f (2*a)).coeff 2=1:=by
    rw [(coeffs _).1,shape_read _ (by omega),step_two]
    simp [shifted,show a≤2*a by omega,show 2*a-a=a by omega,g20,ga0,g0]
  have equal:=uniq _ _ ⟨f 0,deg 0,top,actual 0 (by omega)⟩ ⟨f (2*a),deg _,top',actual _ early⟩
  have ev : aeval (A.coeff t) (f 0)=aeval (A.coeff t) (f (2*a)):=by rw [actual 0 (by omega),actual _ early,equal]
  have hi:=factor_integral S.ma S.mb S.bits t
  have dg:=normalized_degree_ge_four S
  have poly:=polynomial_unique hi ((deg 0).trans_lt (by omega)) ((deg _).trans_lt (by omega)) ev
  have linear:=congrArg (fun R:ℤ[X]=>R.coeff 1) poly
  change (f 0).coeff 1=(f (2*a)).coeff 1 at linear
  rw [(coeffs _).2,(coeffs _).2,Nat.add_zero] at linear
  obtain ⟨z,z'⟩:=square_parity shape F t (by omega)
  obtain ⟨w,w'⟩:=square_parity shape F (t+2*a) (by omega)
  change F.coeff t=1 at ft
  change F.coeff (t+2*a)=1 at fa
  change F.coeff (t-2*a)=0 at fz
  rw [shifted,if_pos early.le,fz,ft] at z'
  rw [shifted,if_pos (by omega),Nat.add_sub_cancel,ft,fa] at w'
  omega

theorem quartic_short_nine {A B : Poly} {t : ℕ} (S : Single A B t) (short : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : 9≤(weightValues B).card := by
  have eight:=normalized_eight S
  by_contra! small
  have count : (weightValues B).card=8:=by omega
  let s:=A.natDegree-t
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  have band:=short_quartic_three S short au ap least deg
  obtain ⟨_,_,pal⟩:=short_quartic_shape S short au ap least deg
  have mirrored : unitMask A.reverse=unitMask A:=by
    rw [pal]
    ext i;simp only [unitMask_coeff,coeff_reverse,(mask_data S).2.1,unitMask_coeff]
  have equalunits : units A.reverse=units A:=by
    ext i
    have e:=congrArg (fun P:ℤ[X]=>P.coeff i) mirrored
    simp only [unitMask_coeff] at e
    rw [mem_units,mem_units]
    by_cases p : A.reverse.coeff i=1 <;> by_cases q : A.coeff i=1
    · exact iff_of_true p q
    · rw [if_pos p,if_neg q] at e;exact (one_ne_zero e).elim
    · rw [if_neg p,if_pos q] at e;exact (zero_ne_one e).elim
    · exact iff_of_false p q
  have ends:=S.ends
  have val : A.reverse.coeff s=A.coeff t:=by
    rw [coeff_reverse,revAt_le (by dsimp [s];omega),show A.natDegree-s=t by dsimp [s];omega]
  obtain ⟨H⟩:=grid_exists (r:=s) (a:=a) S.reflected (by rwa [val]) (by rw [mirrored];exact pal)
    (equalunits ▸ au) ap (equalunits ▸ least) (by dsimp [s];omega)
  have count':(weightValues B.reverse).card=8:=by rw [Green28R18.reverse_values,count]
  have pre:=H.prefix count'
  rw [mirrored] at pre
  obtain ⟨_,_,_,_,lookup,table⟩:=H.equality_data count'
  apply parity_contradiction S au ap least (by omega) short pre
  intro i j ri rj
  have use (i:ℕ) (rep : Rep (A.coeff t) 2 1 (B.coeff i)) : B.coeff i=lookup (2,1):=by
    have mem:=mem_image_of_mem B.coeff (fractional_rep S (by decide : 0<2) (by omega) one_ne_zero rep)
    change B.coeff i∈weightValues B at mem
    rw [←Green28R18.reverse_values B] at mem
    obtain ⟨ii,_,hit⟩:=mem_image.mp mem
    rw [←hit,←val] at rep
    rw [←hit];exact (table 2 ii 1 (by decide) (by decide) one_ne_zero rep).2
  exact (use _ ri).trans (use _ rj).symm

end Green28R24
