import QuarticEndpoint25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R25

def QuarticHoleData (A:Poly) (r q:ℕ) : Prop :=
  r<A.natDegree-r ∧ ∃a:ℕ,a∈units A ∧ a≠0 ∧ (∀i∈units A,i≠0 → a≤i) ∧
    3*a≤r ∧ (unitMask A).coeff (r-a)=0 ∧
    ((unitMask A).coeff (2*a)=0 → 10≤q) ∧
    (r=3*a → (unitMask A).coeff (2*a)=0 ∧ 10≤q)

theorem quartic_data {A B:Poly} {r:ℕ} (S:Single A B r) (short:r<A.natDegree-r)
    (deg:(minpoly ℤ (A.coeff r)).natDegree=4) : QuarticHoleData A r (weightValues B).card :=by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  exact ⟨short,a,au,ap,least,short_quartic_three S short au ap least deg,
    short_quartic_hole S short au ap least deg,short_quartic_ten_of_hole S short au ap least deg,
    short_quartic_endpoint S short au ap least deg⟩

theorem single_fraction_quartic_hole {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs A={t})
    (deg:(minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r:ℕ,∃U V:Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      (QuarticHoleData U j (weightValues B).card ∨
       QuarticHoleData U.reverse (U.natDegree-j) (weightValues B).card) :=by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_gap ma mb ha hb bits sole deg
  have dg:(minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rw [←vals]
  rcases geo with front|back
  · exact Or.inl (quartic_data S front.1 dg)
  · right;rw [←Green28R18.reverse_values V]
    exact quartic_data S.reflected back.1 (by rwa [reversed_weight S])

end Green28R25
