import BandValues26
import ReflectedRows26
import SaturatedRead26
import UpperReads26
import QuarticHole25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)
include H

theorem excluded_rows {h:ℕ} (dim:A.natDegree=t+(t+h)) (pos:0<h)
    (fit:(t:ℤ)-h<3*a) (deg:(minpoly ℤ (A.coeff t)).natDegree=4)
    (q0:H.Q 1 (2*(t:ℤ))≤1) (qa:0≤H.Q 1 (2*(t:ℤ)+a) ∧ H.Q 1 (2*(t:ℤ)+a)≤1) : False :=by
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
  have lo:=(bit_bounds row.1).2
  have up:=bit_bounds row.2
  have ⟨gone,empty,back⟩:=H.real_ends dim pos
  have wj:=H.early_w (j:=j) (by dsimp [j];omega) fit gone
  have wv:=H.later_w (j:=j) (by dsimp [j];omega) fit gone empty back
  have jk:=H.early_j (k:=k) (by dsimp [k];omega) (by dsimp [k];omega)
  have vy:=H.v_bounds (k:=k) (by dsimp [k];omega) (by dsimp [k];omega)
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
    have half:=quartic_minus_one hi H.S.positive H.S.below deg tr sec cm
    have one:=wv.2 half
    have other:=vy.2 bottom half
    rw [cm,mul_neg_one] at up;omega
  exact quartic_last_small hi H.S.positive H.S.below deg tr sec non ub

/-- An open subinterval is excluded for either bit at 2a if the short early gap is empty. -/
theorem excluded_gap {e h:ℕ} (place:t=3*a+e) (small:e<a) (dim:A.natDegree=t+(t+h)) (over:e<h)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (gap:∀p∈units A,2*a<p → 2*a+e<p) : False :=by
  let z:ℤ:=(unitMask A).coeff (2*a)
  let E:=B.coeff (a+e)+(2*(z:ℝ)-1)*B.coeff e
  have pair:=H.inverse_pair place small gap
  have adj:=H.adjacent ((a+e:ℕ):ℤ)
  rw [show ((a+e:ℕ):ℤ)-(a:ℤ)=e by omega,atZ_nat,atZ_nat] at adj
  have be:=low_bit H.S (show e<t by omega)
  have bf:=low_bit H.S (show a+e<t by omega)
  have bit:IsBit z:=unitMask_bits A (2*a)
  have size:E= -1 ∨ 0≤E ∧ E≤1:=by
    dsimp only [E]
    rcases bit with p|p <;> rcases be with x|x <;> rcases bf with y|y <;>
      rw [x,y] at adj <;> rw [p,x,y] <;> norm_num at *
  have q:=H.quotient_options (E:=E) pair.1 pair.2 size
  apply H.excluded_rows dim (by omega) (by omega) deg
  · rcases q with s|s <;> omega
  · rcases q with s|s <;> omega

theorem swapped_endpoint (place:t=3*a) (hole:(unitMask A).coeff (2*a)=0) :
    H.Q 1 (2*(t:ℤ))=0 ∧ H.Q 1 (2*(t:ℤ)+a)=1 ∧ atZ B (2*(t:ℤ))=(A.coeff t)^2 :=by
  have ap:=H.ap
  have pair:=H.inverse_pair (e:=0) (by omega) ap (fun p _ hp=>by omega)
  have ba:=(H.S.least_unit_contact H.au ap.ne' H.least).1
  simp only [hole,Int.cast_zero,mul_zero,zero_sub,Nat.add_zero,ba,H.S.b0,mul_one,zero_add] at pair
  have f:H.U 1 (t:ℤ)=1-A.coeff t+(-1):=by linarith only [pair.1]
  have g:H.U 1 ((t:ℤ)+a)=2*A.coeff t-1-(-1):=by linarith only [pair.2]
  have v:=H.quotient_options f g (Or.inl rfl)
  have q:H.Q 1 (2*(t:ℤ))=0 ∧ H.Q 1 (2*(t:ℤ)+a)=1:=by rcases v with s|s;exact s.2;norm_num at s
  have eq:=H.first (i:=2*(t:ℤ)) (by omega)
  rw [q.1,Int.cast_zero,show 2*(t:ℤ)-t=t by ring,f] at eq
  exact ⟨q.1,q.2,by nlinarith only [eq]⟩

end Green28R26.Reads
