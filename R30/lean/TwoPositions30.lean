import Power30
import Reduce30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open FiniteDimensional

def pairField (a b : ℝ) : IntermediateField ℚ ℝ :=
  IntermediateField.adjoin ℚ ({a,b} : Set ℝ)

theorem field_of_pair {A : Poly} {p r : ℕ} (two : fracs A={p,r}) :
    coeffField A=pairField (A.coeff p) (A.coeff r) := by
  apply le_antisymm
  · apply IntermediateField.adjoin_le_iff.mpr
    rintro _ ⟨i,rfl⟩
    by_cases z : A.coeff i=0
    · rw [z];exact (pairField _ _).zero_mem
    by_cases o : A.coeff i=1
    · rw [o];exact (pairField _ _).one_mem
    have pos:=mem_fracs.mpr ⟨z,o⟩
    rw [two,mem_insert,mem_singleton] at pos
    apply IntermediateField.subset_adjoin
    rcases pos with h|h <;> simp [h]
  apply IntermediateField.adjoin_le_iff.mpr
  rintro x (rfl|e)
  · exact coeff_in_field A p
  rw [Set.mem_singleton_iff] at e
  rw [e];exact coeff_in_field A r

theorem two_square {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic)
    (bits : Binary (A*B)) (two : fracs A={p,r}) :
    coeffSpan B ^ 2=asSpace (coeffField A) := by
  apply power_eq_field ma mb bits
  apply (rank_le_weights A).trans
  rw [weightValues,two]
  exact Nat.add_le_add_right (card_image_le.trans card_le_two) 1

theorem equal_pair {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic)
    (bits : Binary (A*B)) (two : fracs A={p,r}) (eq : A.coeff p=A.coeff r) :
    coeffSpan B=asSpace (coeffField A) ∧
    finrank ℚ (coeffField A) ≤ (weightValues B).card+1 := by
  have bound : finrank ℚ (coeffSpan A)≤1+1:=by
    apply (rank_le_weights A).trans
    simp [weightValues,two,eq]
  have v:=power_eq_field ma mb bits 1 bound
  rw [pow_one] at v
  refine ⟨v,?_⟩
  change finrank ℚ (asSpace (coeffField A)) ≤ _
  rw [←v]
  exact rank_le_weights B

/-- Two specified strict fractional positions. The right-hand count is the
cardinality of a set of real values and ignores repetitions. -/
theorem two_positions {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (lt : p<r)
    (two : strictPositions A={p,r}) :
    FiniteDimensional ℚ (coeffField A) ∧ coeffField A=coeffField B ∧
    coeffField A=pairField (A.coeff p) (A.coeff r) ∧
    coeffSpan B ^ 2=asSpace (coeffField A) ∧
    (A.coeff p≠A.coeff r →
      finrank ℚ (coeffField A) ≤ (strictValues B).card*((strictValues B).card+1)/2) ∧
    (A.coeff p=A.coeff r → coeffSpan B=asSpace (coeffField A) ∧
      finrank ℚ (coeffField A) ≤ (strictValues B).card+1) := by
  rw [strict_eq mb ha hb bits] at two
  rw [strictValues,strict_eq ma hb ha (by rwa [mul_comm])]
  have sq:=two_square ma mb bits two
  refine ⟨finite_field ma mb bits,common_field ma mb bits,field_of_pair two,sq,?_,
    equal_pair ma mb bits two⟩
  intro ne
  change finrank ℚ (asSpace (coeffField A)) ≤ _
  rw [←sq]
  exact sharp_span ma mb ha hb bits lt two ne

/-- Cardinality-only entry point. It chooses the two positions in increasing order. -/
theorem exactly_two {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (count : (strictPositions A).card=2) :
    FiniteDimensional ℚ (coeffField A) ∧ coeffField A=coeffField B ∧
    coeffSpan B ^ 2=asSpace (coeffField A) ∧
    ∃ p r : ℕ, p<r ∧ strictPositions A={p,r} ∧
      coeffField A=pairField (A.coeff p) (A.coeff r) ∧
      (A.coeff p≠A.coeff r →
        finrank ℚ (coeffField A) ≤ (strictValues B).card*((strictValues B).card+1)/2) ∧
      (A.coeff p=A.coeff r → coeffSpan B=asSpace (coeffField A) ∧
        finrank ℚ (coeffField A) ≤ (strictValues B).card+1) := by
  have ordered : ∃ p r : ℕ, p<r ∧ strictPositions A={p,r}:=by
    obtain ⟨p,r,ne,e⟩:=card_eq_two.mp count
    rcases ne.lt_or_lt with h|h
    · exact ⟨p,r,h,e⟩
    exact ⟨r,p,h,e.trans (Finset.pair_comm _ _)⟩
  obtain ⟨p,r,lt,two⟩:=ordered
  obtain ⟨fin,common,key,sq,diff,eq⟩:=two_positions ma mb ha hb bits lt two
  exact ⟨fin,common,sq,p,r,lt,two,key,diff,eq⟩

end Green28R30
