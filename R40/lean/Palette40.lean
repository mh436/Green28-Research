import Book40
import CubicReduction40

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38
namespace Green28R40

variable {a : ℝ} {B : Poly} {t : Row}

def label (z : Letter) : ℤ × ℤ := (z.q,z.r)

/-- A cofactor with three different strict values can use only three nonzero
    ordered pairs of the last two integer coordinates. -/
def Small (b : Book t) : Prop :=
  ∀ i j n d, label (b.L i)≠(0,0) → label (b.L j)≠(0,0) →
    label (b.L n)≠(0,0) → label (b.L d)≠(0,0) →
    label (b.L i)≠label (b.L j) → label (b.L i)≠label (b.L n) →
    label (b.L j)≠label (b.L n) →
    label (b.L d)=label (b.L i) ∨ label (b.L d)=label (b.L j) ∨ label (b.L d)=label (b.L n)

theorem strict_of_label (ind : Independent3 a) {z : Letter}
    (nonzero : label z ≠ (0,0)) {j : ℕ} (eq : B.coeff j=WeightB a z)
    (lo : 0≤B.coeff j) (up : B.coeff j≤1) : WeightB a z ∈ strictValues B := by
  have z0 : B.coeff j≠0 := by
    intro h
    have he : WeightB a z=WeightB a zeroL := by rw [←eq,h];simp [WeightB,zeroL]
    obtain ⟨v,w,_⟩ := coordinate_unique ind he
    exact nonzero (Prod.ext v w)
  have z1 : B.coeff j≠1 := by
    intro h
    have he : WeightB a z=WeightB a origin := by rw [←eq,h];simp [WeightB,origin]
    obtain ⟨v,w,_⟩ := coordinate_unique ind he
    exact nonzero (Prod.ext v w)
  apply mem_image.mpr
  exact ⟨j,mem_filter.mpr ⟨mem_support_iff.mpr z0,lt_of_le_of_ne lo z0.symm,
    lt_of_le_of_ne up z1⟩,eq⟩

theorem small_of_three (ind : Independent3 a) (b : Book t)
    (few : (strictValues B).card ≤ 3) (src : ∀ i, B.coeff (i+B.natTrailingDegree)=WeightB a (b.L i))
    (lo : Nonneg B) (up : ∀ i, B.coeff i≤1) : Small b := by
  intro i j n d hi hj hn hd ij ik jk
  let f := fun i => WeightB a (b.L i)
  have h (k : ℕ) (ne : label (b.L k)≠(0,0)) : f k ∈ strictValues B :=
    strict_of_label ind ne (src k) (lo _) (up _)
  have uniq (x y : ℕ) (he : f x=f y) : label (b.L x)=label (b.L y) := by
    obtain ⟨q,r,_⟩ := coordinate_unique ind he
    exact Prod.ext q r
  have u : f i ≠ f j := fun e => ij (uniq i j e)
  have v : f i ≠ f n := fun e => ik (uniq i n e)
  have w : f j ≠ f n := fun e => jk (uniq j n e)
  have ss : ({f i,f j,f n}:Finset ℝ) ⊆ strictValues B := by
    intro x hx
    rw [mem_insert,mem_insert,mem_singleton] at hx
    rcases hx with e|e|e
    · exact e.symm ▸ h i hi
    · exact e.symm ▸ h j hj
    · exact e.symm ▸ h n hn
  have same : ({f i,f j,f n}:Finset ℝ) = strictValues B := by
    apply Finset.eq_of_subset_of_card_le ss
    have card : ({f i,f j,f n}:Finset ℝ).card=3 := by simp [u,v,w]
    exact few.trans card.ge
  have mem := h d hd
  rw [←same,mem_insert,mem_insert,mem_singleton] at mem
  exact mem.imp (uniq _ _) (Or.imp (uniq _ _) (uniq _ _))

end Green28R40
