import ReflectedEnds24
import LastResidual24
import QuarticResult23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

theorem quartic_minus_one {u : ℝ} (hi : IsIntegral ℤ u) (pos : 0<u) (lt : u<1)
    (deg : (minpoly ℤ u).natDegree=4) (tr : (minpoly ℤ u).coeff 3= -1)
    (sec : (minpoly ℤ u).coeff 2=1) (bad : -(minpoly ℤ u).coeff 1= -1) : (1:ℝ)/2<u := by
  by_contra! half
  let m:=minpoly ℤ u
  have raw:=quartic_constant deg (minpoly.monic hi) (minpoly.aeval ℤ u)
  rw [tr,sec,show (minpoly ℤ u).coeff 1=1 by omega] at raw
  push_cast at raw
  have u2 : u^2≤u/2:=by nlinarith only [mul_le_mul_of_nonneg_left half pos.le]
  have u4 : u^4<u^3:=by nlinarith only [mul_pos (pow_pos pos 3) (sub_pos.mpr lt)]
  have ctlo : (-1:ℝ)<m.coeff 0:=by change _<((minpoly ℤ u).coeff 0:ℝ);linarith only [raw,u2,u4,half]
  have cthi : (m.coeff 0:ℝ)<1:=by
    change ((minpoly ℤ u).coeff 0:ℝ)<1
    nlinarith only [raw,lt,pos,mul_pos (sq_pos_of_pos pos) (sub_pos.mpr lt),pow_pos pos 4]
  exact tiny_constant (min_constant_nonzero hi pos.ne') ctlo cthi

theorem short_quartic_three {A B : Poly} {t a : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (au : a∈units A) (ap : a≠0) (least : ∀p∈units A,p≠0 → a≤p)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : 3*a≤t := by
  by_contra! shallow
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S orient au ap least deg
  obtain ⟨H⟩:=frame_exists S au ap least pal deep shallow
  let m:=minpoly ℤ (A.coeff t)
  let h:=A.natDegree-t-t
  let c:= -m.coeff 1
  let j:ℤ:=(t:ℤ)-h
  let k:ℤ:=(t:ℤ)-2*h
  have ends:=S.ends
  have pos : 0<h:=by dsimp [h];omega
  have dim : A.natDegree=t+(t+h):=by dsimp [h];omega
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr',sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
  have tr : m.coeff 3= -1:=by change -m.coeff 3=1 at tr';omega
  obtain ⟨D,side⟩:=side_exists (k:=0) S deg
  rw [show A.natDegree-t=t+h by omega] at side
  have rows:=H.reflected_rows pos side tr sec
  obtain ⟨gone,empty,back⟩:=H.real_ends dim pos
  have jw:=H.early_w (j:=j) (by dsimp [j];omega) gone
  have vw:=H.later_w (j:=j) (by dsimp [j];omega) empty back
  have kj:=H.early_j (k:=k) (by dsimp [k];omega)
  have vy:=H.v_bounds (k:=k) (by dsimp [k];omega)
  let b:=H.Q 3 ((a:ℤ)-3*h)
  have bv:=H.lowQ 2 (i:=(a:ℤ)-3*h) (by omega)
  have bb : 0≤b:=by exact_mod_cast (show (0:ℝ)≤b by dsimp [b];rw [bv];exact zread_nonneg S.hb _)
  change IsBit (1-c+H.W j+H.Q 2 k) ∧ IsBit ((2+b)*c-1+H.W (j+a)+H.V (k+a)) at rows
  have first:=bit_bounds rows.1
  have last:=bit_bounds rows.2
  have lo : -1≤c:=by omega
  have up : c≤2:=by
    by_contra! c3
    have prod : 0≤b*c:=mul_nonneg bb (by omega)
    rw [add_mul] at last;omega
  have non : 0≤c:=by
    by_contra! neg
    have cm : c= -1:=by omega
    have half:=quartic_minus_one hi S.positive S.below deg tr sec cm
    have bottom : H.Q 2 k= -1:=by omega
    have w1:=vw.2 half
    have v1:=vy.2 bottom half
    rw [cm,mul_neg_one] at last;omega
  exact quartic_last_small hi S.positive S.below deg tr sec non up

def StrongQuartic (A : Poly) (t : ℕ) : Prop :=
  QuarticRestrictions A t ∧ ∀a,a∈units A → a≠0 → (∀p∈units A,p≠0 → a≤p) → 3*a≤t

theorem single_quartic_band {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r : ℕ,∃U V : Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      (StrongQuartic U j ∨ StrongQuartic U.reverse (U.natDegree-j)) := by
  obtain ⟨l,r,U,V,j,f,g,loc,S,val,w,geo⟩:=single_quartic_restrictions ma mb ha hb bits sole deg
  have dg : (minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,f,g,loc,S,val,w,?_⟩
  rcases geo with front|back
  · exact Or.inl ⟨front,fun _ au ap least=>short_quartic_three S front.1 au ap least dg⟩
  · have ed:=S.ends
    have rv : U.reverse.coeff (U.natDegree-j)=U.coeff j:=by
      rw [coeff_reverse,revAt_le (by omega),show U.natDegree-(U.natDegree-j)=j by omega]
    exact Or.inr ⟨back,fun _ au ap least=>short_quartic_three S.reflected back.1 au ap least (by rwa [rv])⟩

end Green28R24
