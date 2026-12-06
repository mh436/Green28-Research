import TraceOneThird22
import QuarticCofactor22
import DeepCoefficient22
import SevenCount22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem short_quartic_seven {A B : Poly} {t : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : 7≤(weightValues B).card := by
  let P:=unitMask A
  let m:=minpoly ℤ (A.coeff t)
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  have deep:=quartic_needs_early_unit S orient au ap least deg
  obtain ⟨D,H,e⟩:=actual_third_data (k:=0) S orient deg
  have be : A*B=asReal (mix m P (-X^t) 4*D):=by rw [←e];exact (binary_lift S.bits).symm
  obtain ⟨lo,mt,_⟩:=actual_low (k:=1) S H.mon H.p0 H.d0 (mask_data S).2.2.2 be
  have tr:=short_actual_trace (k:=2) S deg orient
  have mt' : 0≤(P^3*D).coeff t:=by
    change (P^3*D).coeff t=1+m.coeff 3 at mt
    change -m.coeff 3=0 ∨ -m.coeff 3=1 at tr
    omega
  have large:=deep_quotient S au ap least deep H.d0 (fun i lt=>(lo i lt).1) mt'
  have extra:=quartic_cofactor S deg e (3*t+2*a)
  rw [show shifted D (3*t) (3*t+2*a)=D.coeff (2*a) by simp [shifted]] at extra
  exact seven_from_extra S au ap least (by omega) extra

theorem normalized_seven {A B : Poly} {t : ℕ} (S : Single A B t) : 7≤(weightValues B).card := by
  let m:=minpoly ℤ (A.coeff t)
  by_cases big : 5≤m.natDegree
  · have h:=normalized_spectrum S
    change 2*(m.natDegree-1)≤(weightValues B).card at h
    omega
  have ge4:=normalized_degree_ge_four S
  change 4≤m.natDegree at ge4
  have deg : m.natDegree=4:=by omega
  by_cases orient : t<A.natDegree-t
  · exact short_quartic_seven S orient deg
  · have ends:=S.ends
    have off:=(opposite_zero S).2
    have dr : A.reverse.natDegree=A.natDegree:=by
      apply le_antisymm (reverse_natDegree_le A)
      apply le_natDegree_of_ne_zero
      rw [coeff_reverse,revAt_le le_rfl,Nat.sub_self,S.a0];exact one_ne_zero
    have c : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
      rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
    rw [←Green28R18.reverse_values B]
    exact short_quartic_seven S.reflected (by rw [dr];omega) (by rw [c];exact deg)

/-- At least seven different strictly fractional values occur on the opposite
    side of any monic nonnegative real binary factorization with one fractional position. -/
theorem seven_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    7≤(weightValues B).card := by
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  obtain ⟨U,V,j,S,_,w⟩:=normalize_single ma mb ha hb bits sole
  rw [←w];exact normalized_seven S

theorem seven_fractional_values_right {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs B).card=1) :
    7≤(weightValues A).card:=seven_fractional_values mb ma hb ha (by rwa [mul_comm]) one

end Green28R22
