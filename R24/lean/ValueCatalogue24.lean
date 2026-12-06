import TowerCatalogue24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def Witnessed (A B : Poly) (r : ℕ) (T : Finset (ℕ×ℤ)) : Prop:=∀x∈T,
  0<x.1 ∧ x.1<(minpoly ℤ (A.coeff r)).natDegree ∧ x.2≠0 ∧ ∃i,Rep (A.coeff r) x.1 x.2 (B.coeff i)

theorem tag_map {A B : Poly} {r : ℕ} (S : Single A B r) {T} (good : Witnessed A B r T) :
    ∃f:↥T → ↥(weightValues B),Function.Injective f ∧ ∀x,Rep (A.coeff r) x.val.1 x.val.2 (f x).val := by
  classical
  let idx (x:↥T):=Classical.choose (good x x.property).2.2.2
  have spec (x:↥T):Rep (A.coeff r) x.val.1 x.val.2 (B.coeff (idx x)):=Classical.choose_spec (good x x.property).2.2.2
  let f (x:↥T):↥(weightValues B):=⟨_,mem_image_of_mem _ (fractional_rep S (good x x.property).1 (good x x.property).2.1 (good x x.property).2.2.1 (spec x))⟩
  refine ⟨f,?_,spec⟩
  intro x y h
  have same : B.coeff (idx x)=B.coeff (idx y):=congrArg Subtype.val h
  have v:=spec x
  rw [same] at v
  exact Subtype.ext (degrees_and_leads (factor_integral S.ma S.mb S.bits r) (good x x.property).2.1 (good y y.property).2.1
    (good x x.property).2.2.1 (good y y.property).2.2.1 v (spec y))

theorem tag_bound {A B : Poly} {r : ℕ} (S : Single A B r) {T} (good : Witnessed A B r T) :
    T.card≤(weightValues B).card := by
  obtain ⟨f,inj,_⟩:=tag_map S good
  simpa using Fintype.card_le_of_injective f inj

theorem full_tags {A B : Poly} {r : ℕ} (S : Single A B r) {T} (good : Witnessed A B r T)
    (full : T.card=(weightValues B).card) :
    ∃v:ℕ×ℤ→ℝ,∀k i c,0<k → k<(minpoly ℤ (A.coeff r)).natDegree → c≠0 →
      Rep (A.coeff r) k c (B.coeff i) → (k,c)∈T ∧ B.coeff i=v (k,c) := by
  classical
  obtain ⟨f,inj,rr⟩:=tag_map S good
  have sur:=(Fintype.bijective_iff_injective_and_card f).mpr ⟨inj,by simpa using full⟩
  let v (x:ℕ×ℤ):ℝ:=if h:x∈T then (f ⟨x,h⟩).val else 0
  refine ⟨v,?_⟩
  intro k i c kp kn nz rep
  obtain ⟨x,hit⟩:=sur.2 ⟨B.coeff i,mem_image_of_mem _ (fractional_rep S kp kn nz rep)⟩
  have e : (f x).val=B.coeff i:=congrArg Subtype.val hit
  have other:=rr x
  rw [e] at other
  have tag:=(degrees_and_leads (factor_integral S.ma S.mb S.bits r) kn (good x x.property).2.1 nz
    (good x x.property).2.2.1 rep other)
  change (k,c)=x.val at tag
  rw [tag]
  exact ⟨x.property,by simpa [v,x.property] using e.symm⟩

end Green28R24
