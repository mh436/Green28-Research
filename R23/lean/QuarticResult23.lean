import UnitBand23
import SumGaps23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

/-- All locations are measured after stripping at the bottom and choosing the short orientation. -/
def QuarticRestrictions (A : Poly) (t : ℕ) : Prop :=
  let s:=A.natDegree-t
  let h:=s-t
  t<s ∧ unitMask A=(unitMask A).reverse ∧
  ∃a,a∈units A ∧ a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧ 2*a≤t ∧ s+a<2*t ∧
    (∀p,a<p → p<2*a → p∉units A) ∧
    (∀p∈units A,h≠p ∧ h≠a+p) ∧
    ∀p₀∈units A,∀p₁∈units A,∀p₂∈units A,0<p₁ → 0<p₂ → p₁+p₂<3*a → h≠p₀+p₁+p₂

theorem quartic_restrictions {A B : Poly} {t : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : QuarticRestrictions A t := by
  obtain ⟨_,pal,a,au,ap,least,deep,sharp,forbid⟩:=short_gap_geometry S orient deg
  exact ⟨orient,pal,a,au,ap,least,deep,sharp,(fun _ lo hi=>no_unit_between S pal au ap least lo hi),
    forbid,(fun _ un _ v _ w pos₁ pos₂ cut=>sum_gap S orient au ap least deg un v w pos₁ pos₂ cut)⟩

theorem single_quartic_restrictions {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r : ℕ,∃U V : Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      (QuarticRestrictions U j ∨ QuarticRestrictions U.reverse (U.natDegree-j)) := by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_gap ma mb ha hb bits sole deg
  have dg : (minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rcases geo with front|back
  · exact Or.inl (quartic_restrictions S front.1 dg)
  · have ed:=S.ends
    have rv' : U.reverse.coeff (U.natDegree-j)=U.coeff j:=by
      rw [coeff_reverse,revAt_le (by omega),show U.natDegree-(U.natDegree-j)=j by omega]
    exact Or.inr (quartic_restrictions S.reflected back.1 (by rwa [rv']))

end Green28R23
