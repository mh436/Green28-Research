import IntegerMasks
import Mathlib.RingTheory.Polynomial.GaussLemma

noncomputable section
open Polynomial Green28 Green28R17
namespace Green28R21

theorem binary_lift {F : Poly} (bits : Binary F) :
    (intMask F.support).map (Int.castRingHom ℝ)=F := by
  ext i
  rw [coeff_map,mask_coeff]
  rcases bits i with z|o
  · simp [mem_support_iff,z]
  · simp [mem_support_iff,o]

theorem factor_integral {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (bits : Binary (A*B)) (i : ℕ) : IsIntegral ℤ (A.coeff i) := by
  let F:=intMask (A*B).support
  have e : F.map (algebraMap ℤ ℝ)=A*B:=binary_lift bits
  have fm : F.Monic:=Polynomial.monic_of_injective (Int.cast_injective (α:=ℝ)) (e ▸ ma.mul mb)
  have lift:=integralClosure.mem_lifts_of_monic_of_dvd_map ℝ fm ma (e ▸ dvd_mul_right A B)
  obtain ⟨v,h⟩:=(lifts_iff_coeff_lifts A).mp lift i
  exact h ▸ v.property

end Green28R21
