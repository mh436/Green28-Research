import Line32
import StandardReal21

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

open NumberField NumberField.ComplexEmbedding

theorem small_real (K : Type*) [Field K] [NumberField K] (v : K →+* ℝ)
    (small : finrank ℚ K≤2) (σ : K →+* ℂ) : IsReal σ := by
  classical
  let τ : K →+* ℂ:=(algebraMap ℝ ℂ).comp v
  have tr : IsReal τ:=by
    rw [isReal_iff]
    ext x
    rw [conjugate_coe_eq]
    simp [τ]
  by_contra bad
  have diff : conjugate σ≠σ:=fun eq=>bad (isReal_iff.mpr eq)
  have n : σ≠τ:=by rintro rfl;exact bad tr
  have m : conjugate σ≠τ:=by
    intro e
    exact bad (isReal_conjugate_iff.mp (e.symm ▸ tr))
  have card := card_le_univ ({conjugate σ,σ,τ} : Finset (K →+* ℂ))
  rw [Embeddings.card] at card
  simp [diff,n,m] at card
  omega

theorem degree_three {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) : 3≤finrank ℚ (coeffField A) := by
  by_contra! small
  let K:=coeffField A
  letI : FiniteDimensional ℚ K:=finite_field ma mb bits
  letI : NumberField K:={}
  let v : K →+* ℝ:=K.val.toRingHom
  have real:=small_real K v (by exact Nat.le_of_lt_succ small)
  have ok:=binary_factors_of_totally_real v real ma mb ha hb bits
    (fun i=>⟨⟨A.coeff i,coeff_in_field A i⟩,rfl⟩)
  have :=binary_dim ok.1
  omega

end Green28R32
