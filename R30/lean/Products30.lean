import Prefix30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

/-- Repeated values of a product are counted once. -/
def pairs (S : Finset ℝ) : Finset ℝ := (S ×ˢ S).image (fun p=>p.1*p.2)

theorem pair_mem {x y : ℝ} {S : Finset ℝ} (hx : x∈S) (hy : y∈S) : x*y ∈ pairs S :=
  mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,rfl⟩

theorem pairs_card (S : Finset ℝ) : 2*(pairs S).card ≤ S.card*(S.card+1) := by
  induction S using Finset.induction_on with
  | empty => simp [pairs]
  | @insert a S ha ih =>
    let H:=(insert a S).image (a*·)
    have sub : pairs (insert a S) ⊆ pairs S ∪ H:=by
      intro v hv
      obtain ⟨⟨x,y⟩,hxy,rfl⟩:=mem_image.mp hv
      obtain ⟨hx,hy⟩:=mem_product.mp hxy
      change x*y∈pairs S ∪ H
      change x∈insert a S at hx
      change y∈insert a S at hy
      rcases mem_insert.mp hx with h|h
      · subst x;exact mem_union_right _ (mem_image.mpr ⟨y,hy,rfl⟩)
      rcases mem_insert.mp hy with k|k
      · subst y;exact mem_union_right _ (mem_image.mpr ⟨x,hx,mul_comm a x⟩)
      exact mem_union_left _ (pair_mem h k)
    have u:=(card_le_card sub).trans (card_union_le _ _)
    have v : H.card≤(insert a S).card:=card_image_le
    rw [card_insert_of_not_mem ha] at v ⊢
    nlinarith

/-- The smaller generating set retains the linear terms, discards every
product containing f, then discards the square of g. -/
def reduced (S : Finset ℝ) (f g : ℝ) : Finset ℝ :=
  insert 1 S ∪ (pairs (S.erase f)).erase (g*g)

theorem reduced_card {S : Finset ℝ} {f g : ℝ} (hf : f∈S) (hg : g∈S) (ne : g≠f) :
    (reduced S f g).card ≤ S.card*(S.card+1)/2 := by
  have g' : g∈S.erase f:=mem_erase.mpr ⟨ne,hg⟩
  have eq:=card_erase_add_one (pair_mem g' g')
  have q:=card_erase_add_one hf
  have bound:=pairs_card (S.erase f)
  have both : (reduced S f g).card≤(insert 1 S).card+((pairs (S.erase f)).erase (g*g)).card:=
    card_union_le _ _
  have cap : 2*(reduced S f g).card≤S.card*(S.card+1):=by
    rw [←q]
    nlinarith [card_insert_le 1 S]
  omega

def small (B : Poly) (f g : ℝ) : Space :=
  Submodule.span ℚ (↑(reduced (weightValues B) f g) : Set ℝ)

theorem small_linear (B : Poly) (f g : ℝ) : coeffSpan B ≤ small B f g := by
  apply (span_weights B).trans
  exact Submodule.span_mono (fun _ h => mem_union_left _ h)

theorem inSpan_weight {B : Poly} {y : ℝ} (h : y∈weightValues B) : y∈coeffSpan B := by
  obtain ⟨i,_,rfl⟩:=mem_image.mp h
  exact inSpan B i

theorem small_product {B : Poly} {f g x y : ℝ} (sq : g*g∈coeffSpan B)
    (hx : x∈(weightValues B).erase f) (hy : y∈(weightValues B).erase f) :
    x*y∈small B f g := by
  by_cases e : x*y=g*g
  · rw [e];exact small_linear B f g sq
  apply Submodule.subset_span
  exact mem_union_right _ (mem_erase.mpr ⟨e,pair_mem hx hy⟩)

theorem square_le {B : Poly} {W : Space}
    (h : ∀ i j, B.coeff i*B.coeff j∈W) : coeffSpan B ^ 2 ≤ W := by
  rw [pow_two,coeffSpan,Submodule.span_mul_span]
  apply Submodule.span_le.mpr
  rintro _ ⟨_,⟨i,rfl⟩,_,⟨j,rfl⟩,rfl⟩
  exact h i j

end Green28R30
