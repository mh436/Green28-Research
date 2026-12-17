import Strip39
import StandardReal21
import Mathlib.FieldTheory.Adjoin

noncomputable section
open Polynomial Green28 Green28R34 Green28R38 Green28R21
open IntermediateField NumberField NumberField.ComplexEmbedding
namespace Green28R39

/-- A real monic factorization that is not binary yields a nonreal
    conjugate of the weight. This only uses the alphabet on A. -/
theorem nonreal_weight {a : ℝ} {A B : Poly}
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (bad : ¬(Binary A ∧ Binary B)) :
    ∃ σ : ℚ⟮a⟯ →+* ℂ, (σ (AdjoinSimple.gen ℚ a)).im ≠ 0 := by
  have use : ∃ i, A.coeff i=a := by
    by_contra h
    have bt : Binary A := by
      intro i
      rcases left i with z|o|e
      · exact .inl z
      · exact .inr o
      · exact (h ⟨i,e⟩).elim
    exact bad ⟨bt,binary_cofactor B A ma bt hb ha (by rwa [mul_comm])⟩
  obtain ⟨i,e⟩ := use
  have ia : IsIntegral ℚ a := (show IsIntegral ℤ a by rw [←e];exact factor_integral ma mb bits i).tower_top
  letI : FiniteDimensional ℚ ℚ⟮a⟯ := IntermediateField.adjoin.finiteDimensional ia
  letI : NumberField ℚ⟮a⟯ := ⟨⟩
  by_contra h
  have real (σ : ℚ⟮a⟯ →+* ℂ) : IsReal σ := by
    apply isReal_iff.mpr
    have he : (conjugate σ).toRatAlgHom = σ.toRatAlgHom := by
      apply (IntermediateField.adjoin.powerBasis ia).algHom_ext
      rw [IntermediateField.adjoin.powerBasis_gen]
      change conjugate σ (AdjoinSimple.gen ℚ a) = σ (AdjoinSimple.gen ℚ a)
      rw [conjugate_coe_eq,Complex.conj_eq_iff_im]
      exact not_ne_iff.mp (fun hn => h ⟨σ,hn⟩)
    exact congrArg AlgHom.toRingHom he
  apply bad
  apply binary_factors_of_totally_real (algebraMap ℚ⟮a⟯ ℝ) real ma mb ha hb bits
  intro j
  rcases left j with z|o|f
  · exact ⟨0,by rw [map_zero,z]⟩
  · exact ⟨1,by rw [map_one,o]⟩
  · exact ⟨AdjoinSimple.gen ℚ a,f.symm⟩

end Green28R39
