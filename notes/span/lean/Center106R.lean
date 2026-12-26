import Endpoint106R
import Dice103

/- The centre is represented by the sum of a reflected pair. It can lie
   midway between two integer labels. -/
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104
namespace G106Audit

def SymmetricLabels (L : Finset ℤ) : Prop :=
  ∃ b : ℤ, ∀ x ∈ L, b-x ∈ L

def SymmetricMask (V : ZP) : Prop :=
  ∃ b : ℤ, ∀ i ∈ V.support, ∃ j ∈ V.support, (i:ℤ)+j=b

theorem transport_center {V : ZP} {D : ℕ}
    (width : V.natDegree ≤ D) (sym : SymmetricMask V) :
    SymmetricMask (reflect D V) := by
  obtain ⟨b,hb⟩ := sym
  refine ⟨2*(D:ℤ)-b,?_⟩
  intro i hi
  rw [reflect_support] at hi
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hi
  obtain ⟨y,hy,he⟩ := hb x hx
  refine ⟨revAt D y,?_,?_⟩
  · rw [reflect_support]
    exact mem_image_of_mem _ hy
  have xx := (le_natDegree_of_ne_zero (mem_support_iff.mp hx)).trans width
  have yy := (le_natDegree_of_ne_zero (mem_support_iff.mp hy)).trans width
  rw [revAt_le xx,revAt_le yy]
  omega

theorem centred_shift {L : Finset ℤ} {l : ℤ} (lo : ∀ x ∈ L, l ≤ x)
    (sym : SymmetricLabels L) : SymmetricMask (indic l L) := by
  obtain ⟨b,hb⟩ := sym
  refine ⟨b-2*l,?_⟩
  intro i hi
  rw [indic,mask_support,at_label lo] at hi
  have h := hb _ hi
  refine ⟨off l (b-(l+i)),?_,?_⟩
  · rw [indic,mask_support]
    exact mem_image_of_mem _ h
  rw [off_cast (lo _ h)]
  omega

end G106Audit
