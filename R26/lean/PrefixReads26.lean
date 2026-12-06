import BandExclusion26
import EqualityPrefix24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

/-- One inverse update gains a whole least-unit width after a geometric prefix. -/
theorem lift_step_inverse {P L:ℤ[X]} {a N:ℕ} (band:P-1=X^a*L) (pref:InverseAt P (stepMask a) N) :
    InverseAt P (1-(P-1)+X^a*(P-1)) (N+a) :=by
  obtain ⟨D,eq⟩:=pref
  refine ⟨-(D*L),?_⟩
  calc
    _=1-(P*stepMask a-1)*(P-1):=by dsimp [stepMask];ring
    _=1+X^(N+a)*(-(D*L)):=by rw [eq,band,pow_add];ring

namespace Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)
include H

theorem prefix_read {i:ℤ} (pref:InverseAt (unitMask A) (stepMask a) (t+1)) (fit:i≤(t:ℤ)+a) :
    H.U 1 i=atZ B i-tailRead A B i+tailRead A B (i-a) :=by
  have dep:=H.deep
  have ap:=H.ap
  let P:=unitMask A
  let Z:=P-1
  obtain ⟨L,p,_⟩:=first_mask_factor H.S.a0 H.au H.ap.ne' H.least
  have band:P-1=X^a*L:=by dsimp [P];rw [p];ring
  let T:ℤ[X]:=1-Z+X^a*Z
  have inv:InverseAt P T (t+1+a):=lift_step_inverse band pref
  have eq:asReal T*B=B-asReal Z*B+X^a*(asReal Z*B):=by dsimp only [T];simp [asReal];ring
  change atZ (asReal (H.I^1)*B) i=_
  rw [pow_one,inverse_agree H.inv inv B (by push_cast;omega) (by push_cast;omega),eq,atZ_add,atZ_sub,
    atZ_shift,tail_as_polynomial H.S,tail_as_polynomial H.S]

theorem prefix_low {i:ℤ} (pref:InverseAt (unitMask A) (stepMask a) (t+1)) (fit:i≤(t:ℤ)) :
    H.U 1 i=atZ B i-atZ B (i-a) :=by
  have dep:=H.deep
  have ap:=H.ap
  have eq:asReal (stepMask a)*B=B-X^a*B:=by simp [stepMask,asReal];ring
  change atZ (asReal (H.I^1)*B) i=_
  rw [pow_one,inverse_agree H.inv pref B (by push_cast;omega) (by push_cast;omega),eq,atZ_sub,atZ_shift]

theorem prefix_pair (pref:InverseAt (unitMask A) (stepMask a) (t+1)) :
    H.Q 1 (2*(t:ℤ))=1 ∧ H.Q 1 (2*(t:ℤ)+a)=0 :=by
  obtain ⟨bt,ba,zt,hole,za⟩:=H.initial_values
  have f:=H.prefix_low (i:=(t:ℤ)) pref le_rfl
  have g:=H.prefix_read (i:=(t:ℤ)+a) pref le_rfl
  rw [bt,hole,sub_zero] at f
  rw [ba,za,add_sub_cancel_right,zt,add_zero] at g
  have h:=H.quotient_options (E:=0) (by linarith only [f]) (by linarith only [g]) (Or.inr ⟨le_rfl,zero_le_one⟩)
  rcases h with h|h
  · norm_num at h
  exact h.2

theorem prefix_w {i:ℤ} (pref:InverseAt (unitMask A) (stepMask a) (t+1)) (fit:i<(t:ℤ)+a)
    (gone:atZ B i=0) (back:atZ B (i-t)=0) : 0≤H.W i ∧ H.W i≤1 :=by
  have dep:=H.deep
  have e:=H.prefix_read pref fit.le
  rw [gone] at e
  have bound:-1≤H.U 1 i ∧ H.U 1 i≤1:=by
    constructor <;> linarith only [e,(mass_bounds H.S i).1,H.tail_upper i,(mass_bounds H.S (i-a)).1,H.tail_upper (i-a)]
  have w:=(H.w_formula (i:=i) (by omega) (by omega) back).2
  have l:=mul_le_mul_of_nonneg_left bound.1 (sub_nonneg.mpr H.S.below.le)
  have u:=mul_le_mul_of_nonneg_left bound.2 (sub_nonneg.mpr H.S.below.le)
  have lo:(-1:ℤ)<H.W i:=by exact_mod_cast (show (-1:ℝ)<H.W i by linarith only [w,u,H.S.positive,zread_nonneg H.S.hb ((t:ℤ)+i)])
  have hi:H.W i<2:=by exact_mod_cast (show (H.W i:ℝ)<2 by linarith only [w,l,H.S.positive,zread_cap H.S ((t:ℤ)+i)])
  omega

theorem prefix_j {k:ℤ} (pref:InverseAt (unitMask A) (stepMask a) (t+1)) (early:k<t) :
    -1≤H.Q 2 k ∧ (H.Q 2 k= -1 → atZ B ((t:ℤ)+k)=A.coeff t) :=by
  have dep:=H.deep
  have up:=H.prefix_low pref early.le
  have q:=H.q2_front (i:=k) (by omega) (by omega)
  rw [atZ_neg _ (show k-(t:ℤ)<0 by omega),mul_zero,add_zero] at q
  refine ⟨?_,?_⟩
  · exact_mod_cast (show (-1:ℝ)≤H.Q 2 k by linarith only [q,up,zread_cap H.S (k-a),zread_nonneg H.S.hb k])
  intro neg
  have eq:=H.first (i:=(t:ℤ)+k) (by omega)
  rw [show (t:ℤ)+k-t=k by ring,←q,neg] at eq
  norm_num at eq
  exact (quotient_one_shift (q:=H.Q 1 ((t:ℤ)+k)) ⟨zread_nonneg H.S.hb _,zread_cap H.S _⟩ H.S.positive H.S.below).2 (by linarith only [eq])

end Reads
end Green28R26
