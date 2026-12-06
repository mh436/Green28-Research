import PrefixReads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)
include H

theorem prefix_v {k:ℤ} (pref:InverseAt (unitMask A) (stepMask a) (t+1)) (early:k<t) :
    -1≤H.V (k+a) ∧ (H.Q 2 k= -1 → (1:ℝ)/2<A.coeff t → H.V (k+a)≤1) :=by
  let y:=k+(a:ℤ)
  have dep:=H.deep
  have tiny:y-t<a:=by dsimp [y];omega
  have q:=H.first (i:=y) (by dsimp [y];omega)
  rw [H.early 1 tiny] at q
  let T:=atZ B y-(1-A.coeff t)*atZ B (y-t)
  have cells:T=0 ∨ T=1 ∧ atZ B y=1:=by
    rcases zread_low H.S (show y-t<t by omega) with zero|one
    · rw [zero,mul_zero,add_zero] at q
      have lo:0≤H.Q 1 y:=by exact_mod_cast (show (0:ℝ)≤H.Q 1 y by rw [q];exact zread_nonneg H.S.hb _)
      have hi:H.Q 1 y≤1:=by exact_mod_cast (show (H.Q 1 y:ℝ)≤1 by rw [q];exact zread_cap H.S _)
      have val:H.Q 1 y=0 ∨ H.Q 1 y=1:=by omega
      dsimp only [T];rw [zero,mul_zero,sub_zero,←q]
      rcases val with z|o
      · left;simp [z]
      · right;simp [o]
    · rw [one,mul_one] at q
      have col:=(quotient_one_shift (q:=H.Q 1 y) ⟨zread_nonneg H.S.hb y,zread_cap H.S y⟩ H.S.positive H.S.below).1 q
      left;dsimp only [T];rw [one,mul_one,col,sub_self]
  have e:=H.prefix_read (i:=y) pref (by dsimp [y];omega)
  rw [show y-(a:ℤ)=k by dsimp [y];ring] at e
  have j:=H.q2_front tiny (by dsimp [y];omega)
  have krow:=H.lowQ 2 tiny
  have v:(H.V y:ℝ)=T-tailRead A B y+tailRead A B k:=by
    dsimp only [V,T];rw [Int.cast_sub,j,krow,e];ring
  have non:0≤T:=by rcases cells with z|⟨o,_⟩ <;> linarith
  refine ⟨?_,?_⟩
  · exact_mod_cast (show (-1:ℝ)≤H.V y by linarith only [v,non,H.tail_upper y,(mass_bounds H.S k).1])
  intro neg half
  have copy:=(H.prefix_j pref early).2 neg
  have no:atZ B y≠1:=by
    intro one
    have bound:=(mass_bounds H.S ((t:ℤ)+y)).2
    have read:=tail_slot H.S H.au H.ap.ne' ((t:ℤ)+y)
    rw [show (t:ℤ)+y-a=t+k by dsimp [y];ring,copy] at read
    rw [show (t:ℤ)+y-t=y by ring,one,mul_one] at bound
    linarith only [read,bound,half,zread_nonneg H.S.hb ((t:ℤ)+y)]
  have zero:=cells.resolve_right (fun yy=>no yy.2)
  exact_mod_cast (show (H.V y:ℝ)≤1 by linarith only [v,zero,H.tail_upper k,(mass_bounds H.S y).1])

/-- A geometric mask prefix even just through the short fractional position contradicts the actual quartic norm. -/
theorem no_step_prefix {h:ℕ} (dim:A.natDegree=t+(t+h)) (pos:0<h)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : ¬InverseAt (unitMask A) (stepMask a) (t+1) :=by
  intro pref
  let j:ℤ:=(t:ℤ)-h
  let k:ℤ:=(t:ℤ)-2*h
  let m:=minpoly ℤ (A.coeff t)
  let c:ℤ:= -m.coeff 1
  let b:=H.Q 3 ((a:ℤ)-3*h)
  have hi:=factor_integral H.S.ma H.S.mb H.S.bits t
  obtain ⟨tr',sec⟩:=quartic_trace_and_second H.S.ma H.S.mb H.S.ha H.S.hb H.S.bits H.S.sole ((rational_min_degree hi).trans deg)
  have tr:m.coeff 3= -1:=by change -m.coeff 3=1 at tr';omega
  obtain ⟨D,side⟩:=side_exists (k:=0) H.S deg
  rw [show A.natDegree-t=t+h by omega] at side
  have row:=H.reflected_rows pos side tr sec
  change IsBit (2-c-H.Q 1 (2*(t:ℤ))+H.W j+H.Q 2 k) ∧
    IsBit ((2+b)*c-1-H.Q 1 (2*(t:ℤ)+a)+H.W (j+a)+H.V (k+a)) at row
  obtain ⟨q0,qa⟩:=H.prefix_pair pref
  rw [q0,qa] at row
  have lo:=(bit_bounds row.1).2
  have up:=bit_bounds row.2
  obtain ⟨gone,empty,back⟩:=H.real_ends dim pos
  have wj:=H.prefix_w (i:=j) pref (by dsimp [j];omega) gone (atZ_neg _ (by dsimp [j];omega))
  have wv:=H.prefix_w (i:=j+a) pref (by dsimp [j];omega) empty back
  have jk:=H.prefix_j (k:=k) pref (by dsimp [k];omega)
  have vy:=H.prefix_v (k:=k) pref (by dsimp [k];omega)
  have bq:=H.lowQ 2 (i:=(a:ℤ)-3*h) (by omega)
  have bn:0≤b:=by exact_mod_cast (show (0:ℝ)≤b by dsimp [b];rw [bq];exact zread_nonneg H.S.hb _)
  have lb:-1≤c:=by omega
  have ub:c≤2:=by
    by_contra! large
    have pr:=mul_nonneg bn (show 0≤c by omega)
    rw [add_mul] at up;omega
  have non:0≤c:=by
    by_contra! neg
    have cm:c= -1:=by omega
    have bottom:H.Q 2 k= -1:=by omega
    have top:=vy.2 bottom (quartic_minus_one hi H.S.positive H.S.below deg tr sec cm)
    rw [cm,mul_neg_one] at up;omega
  exact quartic_last_small hi H.S.positive H.S.below deg tr sec non ub

end Green28R26.Reads
