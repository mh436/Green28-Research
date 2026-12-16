import Coefficient30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open FiniteDimensional

def front (A : Poly) (i : ℕ) : Space :=
  Submodule.span ℚ (insert 1 (A.coeff '' {j : ℕ | j<i}))

theorem front_one (A : Poly) (i : ℕ) : (1:ℝ)∈front A i :=
  Submodule.subset_span (Set.mem_insert _ _)

theorem front_coeff (A : Poly) {i j : ℕ} (lt : j<i) : A.coeff j∈front A i :=
  Submodule.subset_span (Set.mem_insert_of_mem _ ⟨j,lt,rfl⟩)

theorem front_zero (A : Poly) : front A 0 = 1 := by
  rw [front, Submodule.one_eq_span]
  simp

theorem front_mono (A : Poly) {i j : ℕ} (le : i≤j) : front A i ≤ front A j := by
  apply Submodule.span_le.mpr
  rintro x (rfl|⟨k,hk,rfl⟩)
  · exact front_one A j
  exact front_coeff A (lt_of_lt_of_le hk le)

theorem front_le {A : Poly} (ma : A.Monic) (i : ℕ) : front A i ≤ coeffSpan A := by
  apply Submodule.span_le.mpr
  rintro x (rfl|⟨k,_,rfl⟩)
  · exact span_one ma
  exact inSpan A k

theorem front_full {A : Poly} (ma : A.Monic) {i : ℕ} (hi : A.natDegree<i) :
    front A i = coeffSpan A := by
  refine le_antisymm (front_le ma i) (Submodule.span_le.mpr ?_)
  rintro x ⟨k,rfl⟩
  by_cases hk : k<i
  · exact front_coeff A hk
  rw [coeff_eq_zero_of_natDegree_lt (by omega : A.natDegree<k)]
  exact (front A i).zero_mem

theorem weight_member {P : Poly} {i : ℕ} (h0 : P.coeff i≠0) (h1 : P.coeff i≠1) :
    P.coeff i∈weightValues P :=
  mem_image.mpr ⟨i,mem_fracs.mpr ⟨h0,h1⟩,rfl⟩

theorem span_weights (P : Poly) :
    coeffSpan P ≤ Submodule.span ℚ (↑(insert 1 (weightValues P)) : Set ℝ) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨i,rfl⟩
  by_cases z : P.coeff i=0
  · rw [z];exact Submodule.zero_mem _
  apply Submodule.subset_span
  by_cases o : P.coeff i=1
  · rw [o];exact mem_insert_self _ _
  exact mem_insert_of_mem (weight_member z o)

theorem span_finite (P : Poly) : FiniteDimensional ℚ (coeffSpan P) :=
  Submodule.finiteDimensional_of_le (span_weights P)

theorem rank_le_card {M : Space} {S : Finset ℝ}
    (sub : M ≤ Submodule.span ℚ (S : Set ℝ)) : finrank ℚ M ≤ S.card :=
  (Submodule.finrank_le_finrank_of_le sub).trans (finrank_span_finset_le_card (R:=ℚ) S)

theorem rank_le_weights (P : Poly) : finrank ℚ (coeffSpan P) ≤ (weightValues P).card+1 :=
  (rank_le_card (span_weights P)).trans (card_insert_le _ _)

theorem coeff_mul_le {W T : Space} (B : Poly)
    (h : ∀ i w, w∈W → B.coeff i*w∈T) : coeffSpan B * W ≤ T := by
  apply Submodule.mul_le.mpr
  intro x hx w hw
  refine Submodule.span_induction (p:=fun z => z*w∈T) hx ?_ ?_ ?_ ?_
  · rintro _ ⟨i,rfl⟩
    exact h i w hw
  · change 0*w∈T
    rw [zero_mul];exact T.zero_mem
  · intro a b ha hb
    rw [add_mul];exact T.add_mem ha hb
  intro c a ha
  rw [smul_mul_assoc];exact T.smul_mem c ha

end Green28R30
