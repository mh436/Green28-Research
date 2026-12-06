import RealEmbeddingFactors20
import IntegralOrbit20

noncomputable section
open Green28
namespace Green28R20

/-- Integral reverse orbit polynomials for elements of one coefficient ring suffice. -/
theorem binary_factors_of_integral_orbits {σ K : Type*} [Fintype σ] [Field K] (v : σ)
    (ι : K →+* ℝ) (S : Subring ℝ) (sub : ∀ x∈S, ∃y,ι y=x) (φ : σ → K →+* ℝ)
    (integral : ∀ x : K, ι x∈S → IntegralOrbit (fun j=>φ j x))
    {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (inside : ∀i,A.coeff i∈S) : Binary A ∧ Binary B :=
  binary_factors_of_real_norm v ι S sub φ (fun x hx=>integral_orbit_bound (integral x hx))
    ma mb ha hb bits inside

end Green28R20
