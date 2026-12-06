import LastRead23
import GapResult23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem long_quartic_eight {A B : Poly} {r a : ℕ} (S : Single A B r)
    (long : 2*a<r) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (dg : (minpoly ℤ (A.coeff r)).natDegree=4) : 8≤(weightValues B).card := by
  by_contra! small
  have lower:=normalized_seven S
  have count : (weightValues B).card=7:=by omega
  have alg:=factor_integral S.ma S.mb S.bits r
  obtain ⟨tr',sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree alg).trans dg)
  have tr : (minpoly ℤ (A.coeff r)).coeff 3= -1:=by omega
  obtain ⟨D,H⟩:=side_exists (k:=0) S dg
  have dbl:=double_read H long au ap least tr sec
  dsimp only at dbl
  have ⟨letters,squares⟩:=catalogue_reads S dg H.actual au ap least (by omega : 3≤D.coeff (2*a)) count
  exact last_read_contradiction H long au ap least tr sec letters squares

theorem short_to_long_eight {A B : Poly} {t : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (dg : (minpoly ℤ (A.coeff t)).natDegree=4) : 8≤(weightValues B).card := by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S orient au ap least dg
  have rm : unitMask A.reverse=(unitMask A).reverse:=by
    ext i;simp only [unitMask_coeff,coeff_reverse,(mask_data S).2.1,unitMask_coeff]
  have same : units A.reverse=units A:=by
    ext p
    have e:=congrArg (fun M:ℤ[X]=>M.coeff p) (rm.trans pal.symm)
    dsimp only at e;rw [unitMask_coeff,unitMask_coeff] at e
    rw [mem_units,mem_units]
    by_cases v : A.reverse.coeff p=1 <;> by_cases w : A.coeff p=1
    · exact iff_of_true v w
    · rw [if_pos v,if_neg w] at e;exact (one_ne_zero e).elim
    · rw [if_neg v,if_pos w] at e;exact (zero_ne_one e).elim
    · exact iff_of_false v w
  have ed:=S.ends
  have val : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
    rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  rw [←Green28R18.reverse_values B]
  exact long_quartic_eight S.reflected (by omega) (same ▸ au) ap (same ▸ least) (by rwa [val])

theorem normalized_eight {A B : Poly} {t : ℕ} (S : Single A B t) : 8≤(weightValues B).card := by
  by_cases big : 5≤(minpoly ℤ (A.coeff t)).natDegree
  · have bound:=normalized_spectrum S
    omega
  have lo:=normalized_degree_ge_four S
  have dg : (minpoly ℤ (A.coeff t)).natDegree=4:=by omega
  by_cases ori : t<A.natDegree-t
  · exact short_to_long_eight S ori dg
  · have ed:=S.ends
    have off:=(opposite_zero S).2
    have dr:=reverse_degree_eq S.a0
    have val : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
      rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
    rw [←Green28R18.reverse_values B]
    exact short_to_long_eight S.reflected (by rw [dr];omega) (by rwa [val])

/-- At least eight distinct strictly fractional cofactor values, with arbitrary initial zero coefficients. -/
theorem eight_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    8≤(weightValues B).card := by
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  obtain ⟨U,V,j,S,_,w⟩:=normalize_single ma mb ha hb bits sole
  rw [←w];exact normalized_eight S

theorem eight_fractional_values_right {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs B).card=1) :
    8≤(weightValues A).card:=eight_fractional_values mb ma hb ha (by rwa [mul_comm]) one

theorem opposite_spectrum_bound {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    max 8 (2*((minpoly ℚ (A.coeff t)).natDegree-1))≤(weightValues B).card := by
  apply max_le
  · exact eight_fractional_values ma mb ha hb bits (by rw [sole,card_singleton])
  · exact single_fraction_spectrum ma mb ha hb bits sole

end Green28R23
