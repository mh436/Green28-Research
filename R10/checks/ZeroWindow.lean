import FourthKernel

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R10
namespace Green28R10Checks

-- Instantiate the final theorem at the endpoint k=5 with an actual zero-start high window.
theorem zero_start_example : let P : Poly := X^6+1
    (down P 1).coeff 0=0 ∧ Fair (P+X^7*P) := by
  let P : Poly := X^6+1
  change (down P 1).coeff 0=0 ∧ Fair (P+X^7*P)
  have d : P.natDegree=6 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero
    · exact (natDegree_add_le _ _).trans (by simp)
    · norm_num [P,coeff_X_pow,coeff_one]
  have bits : Binary P := by
    intro i
    by_cases h0 : i=0
    · subst i; right; norm_num [P,coeff_X_pow,coeff_one]
    by_cases h6 : i=6
    · subst i; right; norm_num [P,coeff_X_pow,coeff_one]
    left
    simp [P,coeff_X_pow,coeff_one,h0,h6,Ne.symm h0,Ne.symm h6]
  have unit : P.coeff 0=1 := by norm_num [P,coeff_X_pow,coeff_one]
  have front := fair_degree_ten _ (cut_bin P (·≤5) bits)
    ((prefix_deg P 5).trans (by decide : 5≤10))
  have bb : Binary (down P 1) := fun i => (coeff_down P 1 i).symm ▸ bits _
  have back := fair_degree_ten _ bb (by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro i hi
    rw [coeff_down]
    exact coeff_eq_zero_of_natDegree_lt (by omega))
  exact ⟨by norm_num [P,coeff_down,coeff_X_pow,coeff_one],fourth_two_blocks_k P P 5 (by decide) d d bits bits
    unit unit (Or.inl (fair_degree_ten _ bits (by omega))) front back⟩

#check zero_start_example
#print axioms zero_start_example
end Green28R10Checks
