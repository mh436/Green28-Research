import Actual106R

/- The two probabilities can be given as they occur on the die.
   Any common positive scaling of either set of weights is allowed. -/
noncomputable section
open Polynomial Finset
namespace G106Audit

/-- Two attainable sums have strictly different masses. The ratio is
    computed from the two positive weights rather than provided separately. -/
theorem unequal_sums {S T : Finset ℤ} {f g : ℤ → ℝ} {v z : ℝ}
    (pv : 0 < v) (vz : v < z) (degree : (minpoly ℚ (v/z)).natDegree = 3)
    (two : ∀ x ∈ S, f x = z ∨ f x = v)
    (heavy : ∃ x ∈ S, f x = z) (light : ∃ x ∈ S, f x = v)
    (test : (weightSet S f v).card ≤ 3 ∨ SymmetricLabels (weightSet S f v))
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y) :
    ∃ x ∈ S, ∃ y ∈ T, ∃ x' ∈ S, ∃ y' ∈ T,
      sumMass S T f g (x+y) < sumMass S T f g (x'+y') := by
  have pz := pv.trans vz
  have eq : z*(v/z)=v := by rw [mul_comm,div_mul_cancel₀ _ pz.ne']
  have hh : ∀ x ∈ S, f x = z ∨ f x = z*(v/z) := by rwa [eq]
  obtain ⟨i,hi,fi⟩ := light
  obtain ⟨j,jt⟩ := anyT
  have nonempty : (weightSet S f (z*(v/z))).Nonempty :=
    ⟨i,mem_filter.mpr ⟨hi,fi.trans eq.symm⟩⟩
  by_contra! h
  have flat : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = sumMass S T f g (i+j) :=
    fun x xs y yt => le_antisymm (h i hi j jt x xs y yt) (h x xs y yt i hi j jt)
  obtain ⟨_,bound,asym⟩ := necessary_conditions (div_pos pv pz) ((div_lt_one pz).mpr vz)
    pz degree hh heavy nonempty ⟨j,jt⟩ pg flat
  rw [eq] at bound asym
  exact test.elim (fun few => by omega) asym

end G106Audit
