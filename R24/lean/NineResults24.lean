import QuarticParity24
import FifthResult24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem normalized_nine {A B : Poly} {t : ℕ} (S : Single A B t) : 9≤(weightValues B).card := by
  have lo:=normalized_degree_ge_four S
  have base:=normalized_spectrum S
  by_cases four : (minpoly ℤ (A.coeff t)).natDegree=4
  · by_cases short : t<A.natDegree-t
    · exact quartic_short_nine S short four
    have diff:=(opposite_zero S).2
    have ends:=S.ends
    have rd:=reverse_degree_eq S.a0
    have val : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
      rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
    rw [←Green28R18.reverse_values B]
    exact quartic_short_nine S.reflected (by rw [rd];omega) (by rwa [val])
  by_cases five : (minpoly ℤ (A.coeff t)).natDegree=5
  · exact fifth_normalized S five
  omega

/-- One fractional position in one real factor forces nine distinct strictly fractional
    values in the other. Initial zero coefficients in either input are allowed. -/
theorem nine_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    9≤(weightValues B).card := by
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  obtain ⟨U,V,j,S,_,w⟩:=normalize_single ma mb ha hb bits sole
  rw [←w];exact normalized_nine S

theorem nine_fractional_values_right {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs B).card=1) :
    9≤(weightValues A).card:=nine_fractional_values mb ma hb ha (by rwa [mul_comm]) one

end Green28R24
