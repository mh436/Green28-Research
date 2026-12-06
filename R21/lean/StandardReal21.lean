import FactorIntegers21
import RealEmbeddingFactors20
import Mathlib.NumberTheory.NumberField.Embeddings
import Mathlib.RingTheory.Polynomial.RationalRoot

noncomputable section
open Finset Polynomial Green28 NumberField
open scoped NumberField
namespace Green28R21

private theorem twice_sub_ne {K : Type*} [Field K] [NumberField K] (x : 𝓞 K) :
    2*x-1≠0 := by
  intro z
  have e : (algebraMap ℚ K) (1/2)=(x:K):=by
    have eq:=congrArg (algebraMap (𝓞 K) K) (sub_eq_zero.mp z)
    simp only [map_mul,map_ofNat,map_one] at eq
    rw [map_div₀,map_one,map_ofNat]
    change (2:K)*(x:K)=1 at eq
    linear_combination -eq/2
  have hi : IsIntegral ℤ ((1/2):ℚ):=(isIntegral_algHom_iff (algebraMap ℚ K).toIntAlgHom
    (algebraMap ℚ K).injective).mp (e ▸ x.property)
  obtain ⟨a,ha⟩:=UniqueFactorizationMonoid.integer_of_integral hi
  change (a:ℚ)=1/2 at ha
  have bad : 2*a=1 := by exact_mod_cast (show 2*(a:ℚ)=1 by rw [ha];norm_num)
  omega

theorem integral_field_norm_bound {K : Type*} [Field K] [NumberField K]
    (real : ∀ σ : K →+* ℂ, ComplexEmbedding.IsReal σ) (x : 𝓞 K) :
    1 ≤ ∏ σ : K →ₐ[ℚ] ℂ, (2*(real σ.toRingHom).embedding (x:K)-1)^2 := by
  classical
  let y : 𝓞 K:=2*x-1
  let z : ℤ:=Algebra.norm ℤ y
  have zn : z≠0:=Algebra.norm_ne_zero_iff.mpr (twice_sub_ne x)
  have eq : (∏ σ : K →ₐ[ℚ] ℂ, (2*(real σ.toRingHom).embedding (x:K)-1))=(z:ℝ) := by
    apply Complex.ofReal_injective
    push_cast
    simp only [ComplexEmbedding.IsReal.coe_embedding_apply]
    have h:=Algebra.norm_eq_prod_embeddings ℚ ℂ (y:K)
    rw [←Algebra.coe_norm_int] at h
    have val : (y:K) = 2*(x:K)-1 := by change (algebraMap (𝓞 K) K) (2*x-1)=_;rw [map_sub,map_mul,map_ofNat,map_one]
    rw [val] at h
    simpa only [map_sub,map_mul,map_ofNat,map_one] using h.symm
  rw [Finset.prod_pow,eq]
  exact_mod_cast (show (1:ℤ) ≤ z^2 by have :=sq_pos_of_ne_zero zn;omega)

/-- One factor is defined over a totally real number field. There is no integrality
    or norm premise on its coefficients, and either factor may have initial zeros. -/
theorem binary_factors_of_totally_real {K : Type*} [Field K] [NumberField K]
    (ι : K →+* ℝ) (real : ∀ σ : K →+* ℂ, ComplexEmbedding.IsReal σ)
    {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (inside : ∀ i, ∃ x : K, ι x=A.coeff i) : Binary A ∧ Binary B := by
  classical
  let S:=(integralClosure ℤ K).toSubring.map ι
  let v : K →ₐ[ℚ] ℂ := ((algebraMap ℝ ℂ).comp ι).toRatAlgHom
  apply Green28R20.binary_factors_of_real_norm v ι S _ (fun j=>(real j.toRingHom).embedding) _ ma mb ha hb bits
  · intro i
    obtain ⟨x,e⟩:=inside i
    refine ⟨x,?_,e⟩
    exact (isIntegral_algHom_iff ι.toIntAlgHom ι.injective).mp (e ▸ factor_integral ma mb bits i)
  · rintro x ⟨k,_,h⟩
    exact ⟨k,h⟩
  · rintro x ⟨k,m,h⟩
    have eq:=ι.injective h
    subst k
    exact integral_field_norm_bound real ⟨x,m⟩

end Green28R21
