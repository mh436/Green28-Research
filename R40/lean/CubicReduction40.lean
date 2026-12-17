import Pairs32
import AllCubic39

noncomputable section
open Polynomial Finset IntermediateField FiniteDimensional
open Green28 Green28R17 Green28R21 Green28R29 Green28R30 Green28R32 Green28R34 Green28R39
namespace Green28R40

variable {a : ℝ} {A B : Poly}

theorem single_field (left : ∀ i, LeftSet a (A.coeff i)) (used : ∃ i,A.coeff i=a) :
    coeffField A=ℚ⟮a⟯ := by
  apply le_antisymm
  · apply IntermediateField.adjoin_le_iff.mpr
    rintro _ ⟨i,rfl⟩
    rcases left i with e|e|e
    · rw [e];exact (ℚ⟮a⟯).zero_mem
    · rw [e];exact (ℚ⟮a⟯).one_mem
    · rw [e];exact IntermediateField.subset_adjoin ℚ _ (Set.mem_singleton a)
  apply IntermediateField.adjoin_le_iff.mpr
  intro x h
  rw [Set.mem_singleton_iff] at h
  obtain ⟨i,e⟩ := used
  rw [h,←e]
  exact coeff_in_field A i

theorem cubic_of_three (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3) (bad : ¬ (Binary A ∧ Binary B)) :
    (strictValues B).card=3 ∧ (minpoly ℤ a).natDegree=3 ∧
    ∃ k m l : ℤ, a^3+k*a^2+m*a+l=0 := by
  have nb : ¬ Binary A := fun b => bad ⟨b,binary_cofactor B A ma b hb ha (by rwa [mul_comm])⟩
  have use : ∃ i, A.coeff i=a := by
    by_contra h
    apply nb
    intro i
    rcases left i with z|o|e
    · exact .inl z
    · exact .inr o
    · exact (h ⟨i,e⟩).elim
  have dim : finrank ℚ (coeffSpan A)=2 := by
    apply two_of_le ma mb ha hb bits nb
    let S : Finset ℝ := {1,a}
    let W := Submodule.span ℚ (S:Set ℝ)
    have sub : coeffSpan A≤W := by
      apply Submodule.span_le.mpr
      rintro _ ⟨i,rfl⟩
      rcases left i with h|h|h
      · rw [h];exact W.zero_mem
      · rw [h];exact Submodule.subset_span (show (1:ℝ)∈S by simp [S])
      · rw [h];exact Submodule.subset_span (show a∈S by simp [S])
    exact (rank_le_card (S:=S) sub).trans card_le_two
  obtain ⟨_,_,_,lo,hi⟩ := affine_spectrum ma mb ha hb bits dim
  obtain ⟨i,e⟩ := use
  have ia : IsIntegral ℤ a := e ▸ factor_integral ma mb bits i
  have iq : IsIntegral ℚ a := ia.tower_top
  have eq : finrank ℚ (coeffField A)=(minpoly ℤ a).natDegree := by
    rw [single_field left ⟨i,e⟩,IntermediateField.adjoin.finrank iq,rational_min_degree ia]
  have deg : (minpoly ℤ a).natDegree=3 := by omega
  refine ⟨by omega,deg,(minpoly ℤ a).coeff 2,(minpoly ℤ a).coeff 1,(minpoly ℤ a).coeff 0,?_⟩
  have top : (minpoly ℤ a).coeff 3=1 := deg ▸ (minpoly.monic ia).coeff_natDegree
  have root := minpoly.aeval ℤ a
  rw [aeval_eq_sum_range' (show (minpoly ℤ a).natDegree<4 by omega) a] at root
  simp only [sum_range_succ,sum_range_zero,top,zsmul_eq_mul,Int.cast_one,one_mul,zero_add,pow_zero,mul_one,pow_one] at root
  linarith

end Green28R40
