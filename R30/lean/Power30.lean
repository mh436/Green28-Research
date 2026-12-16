import Descent30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open FiniteDimensional

theorem integral_range {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B)) :
    ∀ x∈Set.range A.coeff, IsIntegral ℚ x := by
  rintro x ⟨i,rfl⟩
  exact (factor_integral ma mb bits i).tower_top

theorem finite_field {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B)) :
    FiniteDimensional ℚ (coeffField A) := by
  have fin : (Set.range A.coeff).Finite:=by
    apply (insert 0 (A.support.image A.coeff)).finite_toSet.subset
    rintro x ⟨i,rfl⟩
    by_cases z : A.coeff i=0
    · rw [z];exact mem_insert_self _ _
    exact mem_insert_of_mem (mem_image.mpr ⟨i,mem_support_iff.mpr z,rfl⟩)
  letI := fin.to_subtype
  exact IntermediateField.finiteDimensional_adjoin (integral_range ma mb bits)

theorem power_le_field (B : Poly) (m : ℕ) :
    coeffSpan B ^ m ≤ asSpace (coeffField B) := by
  induction m with
  | zero =>
    rw [pow_zero]
    exact Submodule.one_le.mpr (coeffField B).one_mem
  | succ m ih =>
    rw [pow_succ]
    exact Submodule.mul_le.mpr fun _ hx _ hy =>
      (coeffField B).mul_mem (ih hx) (span_le_field B hy)

theorem field_le_stable {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    {W : Space} (unit : (1:ℝ)∈W) (st : coeffSpan A * W ≤ W) :
    asSpace (coeffField A) ≤ W := by
  have alg : ∀ x∈Set.range A.coeff, IsAlgebraic ℚ x:=
    fun x h => (integral_range ma mb bits x h).isAlgebraic
  rw [asSpace,coeffField,IntermediateField.adjoin_algebraic_toSubalgebra alg]
  intro x hx
  change x∈Algebra.adjoin ℚ (Set.range A.coeff) at hx
  have closed : ∀ w∈W, x*w∈W:=by
    refine Algebra.adjoin_induction (p:=fun z => ∀ w∈W, z*w∈W) hx ?_ ?_ ?_ ?_
    · rintro _ ⟨i,rfl⟩ w hw
      exact st (Submodule.mul_mem_mul (inSpan A i) hw)
    · intro r w hw
      rw [←Algebra.smul_def]
      exact W.smul_mem _ hw
    · intro a b ha hb w hw
      rw [add_mul];exact W.add_mem (ha w hw) (hb w hw)
    intro a b ha hb w hw
    rw [mul_assoc];exact ha _ (hb _ hw)
  simpa only [mul_one] using closed 1 unit

/-- Any exponent at least the left coefficient dimension minus one works. -/
theorem power_eq_field {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    (m : ℕ) (budget : finrank ℚ (coeffSpan A) ≤ m+1) :
    coeffSpan B ^ m = asSpace (coeffField A) := by
  apply le_antisymm
  · rw [common_field ma mb bits]
    exact power_le_field B m
  apply field_le_stable ma mb bits _ (stable_power ma mb bits m budget).le
  simpa only [one_pow] using Submodule.pow_mem_pow (coeffSpan B) (span_one mb) m

theorem common_power {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B)) :
    FiniteDimensional ℚ (coeffField A) ∧ coeffField A=coeffField B ∧
    coeffSpan B ^ (finrank ℚ (coeffSpan A)-1) = asSpace (coeffField A) ∧
    coeffSpan A ^ (finrank ℚ (coeffSpan B)-1) = asSpace (coeffField A) := by
  refine ⟨finite_field ma mb bits,common_field ma mb bits,power_eq_field ma mb bits _ (by omega),?_⟩
  rw [common_field ma mb bits]
  exact power_eq_field mb ma (by rwa [mul_comm]) _ (by omega)

theorem distinct_power {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bits : Binary (A*B)) (m : ℕ) (num : (strictValues A).card ≤ m) :
    coeffSpan B ^ m = asSpace (coeffField A) := by
  rw [strictValues,strict_eq mb ha hb bits] at num
  exact power_eq_field ma mb bits m ((rank_le_weights A).trans (Nat.add_le_add_right num 1))

end Green28R30
