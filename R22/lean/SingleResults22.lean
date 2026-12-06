import QuarticShape22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

/-- Geometry in the orientation in which the unique fractional position
    precedes its reflection. The unit mask retains only coefficients equal to one. -/
def ShortQuarticGeometry (A : Poly) (t : ℕ) : Prop :=
  t<A.natDegree-t ∧ unitMask A=(unitMask A).reverse ∧
    ∃ a,a∈units A ∧ a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧ 2*a≤t ∧ A.natDegree-t<2*t+a

theorem normalized_quartic_geometry {A B : Poly} {t : ℕ} (S : Single A B t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) :
    ShortQuarticGeometry A t ∨ ShortQuarticGeometry A.reverse (A.natDegree-t) := by
  have finish {U V : Poly} {j : ℕ} (H : Single U V j) (dv : (minpoly ℤ (U.coeff j)).natDegree=4)
      (orient : j<U.natDegree-j) : ShortQuarticGeometry U j:=by
    obtain ⟨a,au,ap,least⟩:=least_positive_unit H
    obtain ⟨deep,sep,pal⟩:=short_quartic_shape H orient au ap least dv
    exact ⟨orient,pal,a,au,ap,least,deep,sep⟩
  by_cases orient : t<A.natDegree-t
  · exact Or.inl (finish S deg orient)
  · have ends:=S.ends
    have nz:=(opposite_zero S).2
    have dr:=reverse_degree_eq S.a0
    have val : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
      rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
    exact Or.inr (finish S.reflected (by rwa [val]) (by rw [dr];omega))

/-- The factors displayed here are the actual factors after removal of
    their lowest monomials. Either the first factor or its reversal has the
    stated short-oriented geometry. -/
theorem single_fraction_quartic_geometry {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃ l r : ℕ,∃ U V : Poly,∃ j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      (ShortQuarticGeometry U j ∨ ShortQuarticGeometry U.reverse (U.natDegree-j)) := by
  obtain ⟨l,r,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  have inj : Function.Injective (l+·):=fun _ _ e=>Nat.add_left_cancel e
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨j,ok⟩:=card_eq_one.mp one
  have atj : l+j=t:=by simpa [←su,fracs_shift,ok] using sole
  have S : Single U V j:=⟨N,ok⟩
  have val : U.coeff j=A.coeff t:=by rw [←su,←atj,coeff_X_pow_mul',if_pos (by omega),show l+j-l=j by omega]
  have dg : (minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  exact ⟨l,r,U,V,j,su,sv,atj,S,val,by rw [←sv,weightValues_shift],normalized_quartic_geometry S dg⟩

end Green28R22
