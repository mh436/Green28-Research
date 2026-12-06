import ContactBand26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

/-- Geometry in the shorter direction after deleting the two initial monomials. -/
def QuarticGeometry (A B:Poly) (t:ℕ) : Prop :=
  t<A.natDegree-t ∧ ∃a∈units A,a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧ 3*a<t ∧
    (¬InverseAt (unitMask A) (stepMask a) (t+1)) ∧
    ((unitMask A).coeff (2*a)=1 → (unitMask A).coeff (3*a)=1 → 4*a<t) ∧
    ∀x h:ℕ,t=3*a+x → x<a → A.natDegree=t+(t+h) →
      (((unitMask A).coeff (2*a)=1 → h<x) ∧
       (x<h → ∃p∈units A,2*a<p ∧ p<2*a+x ∧ B.coeff (p-2*a)=1 ∧ (unitMask A).coeff (2*a)=0))

theorem short_geometry {A B:Poly} {t:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : QuarticGeometry A B t :=by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨no,after,_⟩:=short_mask_facts S short au ap least deg
  refine ⟨short,a,au,ap,least,short_quartic_strict S short au ap least deg,no,after,?_⟩
  intro x h place small dim
  exact ⟨strict_shift_of_second S short au ap least deg place small dim,wide_unit S short au ap least deg place small dim⟩

theorem single_fraction_quartic_geometry {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs A={t})
    (deg:(minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r:ℕ,∃U V:Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧ U.coeff j=A.coeff t ∧
      weightValues V=weightValues B ∧
      (QuarticGeometry U V j ∨ QuarticGeometry U.reverse V.reverse (U.natDegree-j)) :=by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_gap ma mb ha hb bits sole deg
  have dg:(minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rcases geo with front|back
  · exact Or.inl (short_geometry S front.1 dg)
  · exact Or.inr (short_geometry S.reflected back.1 (by rwa [Green28R25.reversed_weight S]))

end Green28R26
