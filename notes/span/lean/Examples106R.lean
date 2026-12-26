import Actual106R

noncomputable section
open Polynomial Finset
namespace G106Audit

def wideHeavy : Finset ℤ := {-25,-23,-21,-1,21,23,25}
def wideLight : Finset ℤ := {-16,-14,15}

theorem wide_shape : wideLight.card = 3 ∧
    (-1:ℤ) ∈ wideHeavy ∧ (1:ℤ) ∉ wideHeavy ∧
    (∀ i : ℕ, i ≤ 22 → ((i:ℤ)-25 ∈ wideHeavy ↔ 25-(i:ℤ) ∈ wideHeavy)) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  intro i hi
  simp only [wideHeavy,mem_insert,mem_singleton]
  omega

theorem wide_example {z a : ℝ} (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (p : ℤ → ℝ) (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∀ n : ℤ, G103.sumWeight wideHeavy wideLight z a p n = 0 ∨
      G103.sumWeight wideHeavy wideLight z a p n = c :=
  few_lights_labels (H:=wideHeavy) (L:=wideLight) pa la hz degree (by exact ⟨25,by decide⟩) (by exact ⟨15,by decide⟩)
    (by decide) (by decide) nonneg positive finite

def exampleHeavy : Finset ℤ := {-10,-9,9}
def exampleLight : Finset ℤ := {-4,-1,2,5}

theorem symmetric_example {z a : ℝ} (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (p : ℤ → ℝ) (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∀ n : ℤ, G103.sumWeight exampleHeavy exampleLight z a p n = 0 ∨
      G103.sumWeight exampleHeavy exampleLight z a p n = c := by
  have sym : SymmetricLabels exampleLight := by
    refine ⟨1,?_⟩
    intro i hi
    simp only [exampleLight,mem_insert,mem_singleton] at hi ⊢
    omega
  exact symmetric_lights_impossible (H:=exampleHeavy) (L:=exampleLight) pa la hz degree (by exact ⟨9,by decide⟩)
    (by exact ⟨5,by decide⟩) (by decide) sym nonneg positive finite
end G106Audit
