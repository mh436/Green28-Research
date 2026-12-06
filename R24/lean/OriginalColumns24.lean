import ManyColumns24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def DirectionalColumns (U : Poly) (r n q : ℕ) : Prop :=
  ∃a,a∈units U ∧ a≠0 ∧ (∀i∈units U,i≠0 → a≤i) ∧
    (∀m,m*a<r → (m+1)*(n-1)+(if 2≤m then 6 else 0)-m*(m+1)*(m+2)/3≤q) ∧
    (2*a<r → 3*n-5≤q)

theorem normalized_columns {A B : Poly} {r : ℕ} (S : Single A B r) :
    DirectionalColumns A r (minpoly ℤ (A.coeff r)).natDegree (weightValues B).card := by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  exact ⟨a,au,ap,least,multiple_column_spectrum S au ap least,three_column_spectrum S au ap least⟩

/-- Both choices of direction refer to the same set of real values of the original cofactor. -/
theorem single_fraction_columns {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    let n:=(minpoly ℚ (A.coeff t)).natDegree
    let q:=(weightValues B).card
    ∃l r : ℕ,∃U V : Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      DirectionalColumns U j n q ∧ DirectionalColumns U.reverse (U.natDegree-j) n q := by
  obtain ⟨l,r,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  have inj : Function.Injective (l+·):=fun _ _ e=>Nat.add_left_cancel e
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨j,ok⟩:=card_eq_one.mp one
  have atj : l+j=t:=by simpa [←su,fracs_shift,ok] using sole
  have S : Single U V j:=⟨N,ok⟩
  have val : U.coeff j=A.coeff t:=by rw [←su,←atj,coeff_X_pow_mul',if_pos (by omega),show l+j-l=j by omega]
  have w : weightValues V=weightValues B:=by rw [←sv,weightValues_shift]
  have ed:=S.ends
  have rev : U.reverse.coeff (U.natDegree-j)=U.coeff j:=by
    rw [coeff_reverse,revAt_le (by omega),show U.natDegree-(U.natDegree-j)=j by omega]
  have back:=normalized_columns S.reflected
  rw [Green28R18.reverse_values,rev] at back
  refine ⟨l,r,U,V,j,su,sv,atj,S,val,w,?_⟩
  rw [rational_min_degree (factor_integral ma mb bits t),←val,←w]
  exact ⟨normalized_columns S,back⟩

end Green28R24
