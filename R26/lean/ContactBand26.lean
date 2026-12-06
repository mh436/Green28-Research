import ContactReads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem short_equal_shift {A B:Poly} {t a x:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (place:t=3*a+x) (small:x<a)
    (dim:A.natDegree=t+(t+x)) : (unitMask A).coeff (2*a)=0 :=by
  apply (unitMask_bits A (2*a)).resolve_right
  intro two
  have xp:0<x:=by omega
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S short au ap least deg
  obtain ⟨H⟩:=reads_exist S au ap least pal deep
  have no:=((short_mask_facts S short au ap least deg).2.1 two)
  have three:=(unitMask_bits A (3*a)).resolve_right (fun y=>by have z:=no y;omega)
  let k:ℤ:=3*(a:ℤ)-x
  have e:=H.real_ends (h:=x) dim xp
  dsimp only at e
  rw [show (t:ℤ)-x=3*(a:ℤ) by omega,show 3*(a:ℤ)+a=4*a by ring] at e
  obtain ⟨jinv,vinv,lower⟩:=H.contact_inverse place xp small deg two three e.1 e.2.1
  have jw:=(H.w_formula (i:=3*(a:ℤ)) (by omega) (by omega) (atZ_neg _ (by omega))).2
  rw [jinv,mul_one] at jw
  have low:(-1:ℤ)<H.W (3*(a:ℤ)):=by exact_mod_cast (show (-1:ℝ)<H.W (3*(a:ℤ)) by linarith only [jw,S.positive,zread_nonneg S.hb ((t:ℤ)+3*a)])
  have high:H.W (3*(a:ℤ))<1:=by exact_mod_cast (show (H.W (3*(a:ℤ)):ℝ)<1 by linarith only [jw,S.below,zread_cap S ((t:ℤ)+3*a)])
  have zero:H.W (3*(a:ℤ))=0:=by omega
  have vw:=(H.w_formula (i:=4*(a:ℤ)) (by omega) (by omega) e.2.2).2
  have jrow:=H.q2_front (i:=k) (by dsimp [k];omega) (by dsimp [k];omega)
  rw [atZ_neg _ (show k-t<0 by dsimp [k];omega),mul_zero,add_zero,lower k (by dsimp [k];omega)] at jrow
  have jlo:-1≤H.Q 2 k:=by exact_mod_cast (show (-1:ℝ)≤H.Q 2 k by linarith only [jrow,zread_nonneg S.hb k,zread_cap S (k-a)])
  have jhi:H.Q 2 k≤1:=by exact_mod_cast (show (H.Q 2 k:ℝ)≤1 by linarith only [jrow,zread_cap S k,zread_nonneg S.hb (k-a)])
  let m:=minpoly ℤ (A.coeff t)
  let c:ℤ:= -m.coeff 1
  let b:=H.Q 3 ((a:ℤ)-3*x)
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr',sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
  have tr:m.coeff 3= -1:=by change -m.coeff 3=1 at tr';omega
  obtain ⟨D,side⟩:=side_exists (k:=0) S deg
  rw [show A.natDegree-t=t+x by omega] at side
  have row:=H.reflected_rows xp side tr sec
  dsimp only at row
  change IsBit (2-c-H.Q 1 (2*(t:ℤ))+H.W ((t:ℤ)-x)+H.Q 2 ((t:ℤ)-2*x)) ∧
    IsBit ((2+b)*c-1-H.Q 1 (2*(t:ℤ)+a)+H.W ((t:ℤ)-x+a)+H.V ((t:ℤ)-2*x+a)) at row
  obtain ⟨q0,qa⟩:=H.contact_pair place small two deg
  rw [q0,qa,show (t:ℤ)-x=3*(a:ℤ) by omega,show (t:ℤ)-2*x=k by dsimp [k];omega,
    show 3*(a:ℤ)+a=4*a by ring,zero] at row
  have first:=bit_bounds row.1
  have last:=(bit_bounds row.2).1
  have cm:c= -1:=by
    have up:c≤2:=by omega
    by_contra neq
    have non:0≤c:=by omega
    exact quartic_last_small hi S.positive S.below deg tr sec non up
  have half:=quartic_minus_one hi S.positive S.below deg tr sec cm
  have bottom:H.Q 2 k= -1:=by omega
  have vy:=(H.v_bounds (k:=k) (by dsimp [k];omega) (by dsimp [k];omega)).2 bottom half
  have prod:=mul_le_mul_of_nonneg_left vinv (sub_nonneg.mpr S.below.le)
  have wlim:H.W (4*(a:ℤ))<2:=by exact_mod_cast (show (H.W (4*(a:ℤ)):ℝ)<2 by nlinarith only [vw,zread_cap S ((t:ℤ)+4*a),half,prod])
  have bq:=H.lowQ 2 (i:=(a:ℤ)-3*x) (by omega)
  have bn:0≤b:=by exact_mod_cast (show (0:ℝ)≤b by dsimp [b];rw [bq];exact zread_nonneg S.hb _)
  rw [cm,mul_neg_one] at last;omega

/-- If the second multiple is occupied within the next band, the shift is strictly smaller than its width. -/
theorem strict_shift_of_second {A B:Poly} {t a x h:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (place:t=3*a+x) (small:x<a)
    (dim:A.natDegree=t+(t+h)) (two:(unitMask A).coeff (2*a)=1) : h<x :=by
  by_contra! far
  rcases eq_or_lt_of_le far with eq|wide
  · subst h;have hole:=short_equal_shift S short au ap least deg place small dim;omega
  obtain ⟨_,_,_,_,_,hole⟩:=wide_unit S short au ap least deg place small dim wide
  omega

end Green28R26
