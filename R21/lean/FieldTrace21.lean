import SingleResults21
import Mathlib.FieldTheory.Adjoin
import Mathlib.RingTheory.Trace.Basic

noncomputable section
open Polynomial Finset IntermediateField Green28 Green28R17
namespace Green28R21

/-- Field-degree and field-trace formulation in the simple subextension of the reals. -/
theorem single_fraction_field_invariants {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    let u:=A.coeff t
    let K:=ℚ⟮u⟯
    4≤FiniteDimensional.finrank ℚ K ∧ FiniteDimensional.finrank ℚ K<(weightValues B).card ∧
    (Algebra.trace ℚ K (AdjoinSimple.gen ℚ u)=0 ∨ Algebra.trace ℚ K (AdjoinSimple.gen ℚ u)=1) := by
  let u:=A.coeff t
  have hi : IsIntegral ℤ u:=factor_integral ma mb bits t
  have hq : IsIntegral ℚ u:=hi.tower_top
  have degree:=single_fraction_degree ma mb ha hb bits sole
  have tr:=(single_fraction_trace_coefficients ma mb ha hb bits sole).1
  dsimp only
  rw [IntermediateField.adjoin.finrank hq]
  refine ⟨degree.1,degree.2,?_⟩
  have e:=(IntermediateField.adjoin.powerBasis hq).trace_gen_eq_nextCoeff_minpoly
  rw [IntermediateField.adjoin.powerBasis_gen,IntermediateField.minpoly_gen ℚ u,
    nextCoeff_of_natDegree_pos (minpoly.natDegree_pos hq),rational_min_degree hi,
    minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hi,coeff_map] at e
  change Algebra.trace ℚ ℚ⟮u⟯ (AdjoinSimple.gen ℚ u)=0 ∨ Algebra.trace ℚ ℚ⟮u⟯ (AdjoinSimple.gen ℚ u)=1
  rw [e]
  rw [←map_neg]
  change (-(minpoly ℤ u).coeff ((minpoly ℤ u).natDegree-1)=0 ∨ -(minpoly ℤ u).coeff ((minpoly ℤ u).natDegree-1)=1) at tr
  rcases tr with h|h
  · exact Or.inl (by rw [h,map_zero])
  · exact Or.inr (by rw [h,map_one])

end Green28R21
