import Reads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B : Poly} {t a : ℕ} (H : Reads A B t a)
def W (i:ℤ) : ℤ:=H.Q 1 (t+i)-H.Q 2 i
def V (i:ℤ) : ℤ:=H.Q 2 i-H.Q 3 (i-t)

theorem lowQ (k:ℕ) {i:ℤ} (tiny : i<a) : (H.Q (k+1) i:ℝ)=atZ B i := by
  have deep:=H.deep
  rw [H.quotient k (by omega),H.early _ tiny,H.early (k+1) (by omega),atZ_neg _ (show i-(t:ℤ)<0 by omega),mul_zero,add_zero]

theorem q2_front {i:ℤ} (tiny : i-(t:ℤ)<a) (fit : i<4*(t:ℤ)) :
    (H.Q 2 i:ℝ)=H.U 1 i+A.coeff t*atZ B (i-t) := by rw [H.quotient 1 fit,H.early 2 tiny]

theorem w_formula {i:ℤ} (tiny : i-(t:ℤ)<a) (fit : i<3*(t:ℤ)) (hole : atZ B (i-t)=0) :
    (H.Q 2 i:ℝ)=H.U 1 i ∧ (H.W i:ℝ)=atZ B (t+i)-(1-A.coeff t)*H.U 1 i := by
  have e:=H.q2_front tiny (by omega)
  rw [hole,mul_zero,add_zero] at e
  refine ⟨e,?_⟩
  have q:=H.first (i:=(t:ℤ)+i) (by omega)
  rw [show (t:ℤ)+i-t=i by ring] at q
  simp only [W,Int.cast_sub,q,e];ring

include H

theorem tail_upper (i : ℤ) : tailRead A B i≤1 := by
  linarith only [(mass_bounds H.S i).2,zread_nonneg H.S.hb i,mul_nonneg (H.S.ha t) (zread_nonneg H.S.hb (i-t))]

theorem adjacent (i : ℤ) : atZ B i+atZ B (i-a)≤1:=by
  linarith only [tail_slot H.S H.au H.ap.ne' i,(mass_bounds H.S i).2,mul_nonneg (H.S.ha t) (zread_nonneg H.S.hb (i-t))]

theorem early_w {j:ℤ} (early : j<t) (band : j<3*(a:ℤ)) (gone : atZ B j=0) : 0≤H.W j ∧ H.W j≤1 := by
  have dep:=H.deep
  have z:=H.w_formula (i:=j) (by omega) (by omega) (atZ_neg _ (by omega))
  have e:=H.small3 (i:=j) band
  rw [gone,zero_sub] at e
  have lo : -1≤H.U 1 j:=by linarith only [e,H.tail_upper j,zread_nonneg H.S.hb (j-2*a)]
  have up : H.U 1 j≤1:=by linarith only [e,(mass_bounds H.S j).1,zread_cap H.S (j-2*a)]
  let v:=1-A.coeff t
  have positive : 0≤v:=sub_nonneg.mpr H.S.below.le
  have lt : v<1:=by dsimp [v];linarith only [H.S.positive]
  obtain ⟨_,w⟩:=z
  change _=atZ B ((t:ℤ)+j)-v*H.U 1 j at w
  have low : (-1:ℝ)<H.W j:=by linarith only [w,zread_nonneg H.S.hb ((t:ℤ)+j),mul_le_mul_of_nonneg_left up positive,lt]
  have high : (H.W j:ℝ)<2:=by linarith only [w,zread_cap H.S ((t:ℤ)+j),mul_le_mul_of_nonneg_left lo positive,lt]
  have q : -1<H.W j:=by exact_mod_cast low
  have q' : H.W j<2:=by exact_mod_cast high
  omega

theorem early_j {k : ℤ} (early : k<t) (band : k<3*(a:ℤ)) :
    -1≤H.Q 2 k ∧ (H.Q 2 k= -1 → tailRead A B k=1 ∧ atZ B (k-2*a)=0 ∧ atZ B (t+k)=A.coeff t) := by
  have dep:=H.deep
  have q:=H.q2_front (i:=k) (by omega) (by omega)
  rw [atZ_neg _ (show k-(t:ℤ)<0 by omega),mul_zero,add_zero] at q
  have e:=H.small3 (i:=k) band
  have lo : (-1:ℝ)≤H.Q 2 k:=by linarith only [q,e,H.tail_upper k,zread_nonneg H.S.hb k,zread_nonneg H.S.hb (k-2*a)]
  refine ⟨by exact_mod_cast lo,?_⟩
  intro neg
  rw [neg] at q;push_cast at q
  have z:=H.first (i:=(t:ℤ)+k) (by omega)
  rw [show (t:ℤ)+k-t=k by ring,←q] at z
  refine ⟨by linarith only [e,q,H.tail_upper k,zread_nonneg H.S.hb k,zread_nonneg H.S.hb (k-2*a)],
    by linarith only [e,q,H.tail_upper k,zread_nonneg H.S.hb k,zread_nonneg H.S.hb (k-2*a)],?_⟩
  apply (quotient_one_shift (q:=H.Q 1 ((t:ℤ)+k)) ⟨zread_nonneg H.S.hb _,zread_cap H.S _⟩ H.S.positive H.S.below).2
  linarith only [z]

end Green28R26.Reads
