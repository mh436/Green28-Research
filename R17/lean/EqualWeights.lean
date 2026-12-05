import FractionEnds

noncomputable section
open Finset Polynomial Green28
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

/-- A second fractional value occurs even when the number of fractional columns is unbounded. -/
theorem unequal_weights : ∃ p∈fracs B,B.coeff p≠1-A.coeff t := by
  classical
  by_contra! same
  obtain ⟨ht,bt,_⟩:=H.first_weight
  let S:=fiber (units A) (fracs B) (t+t)
  have eq:=H.equation (mem_support_iff.mpr (mem_fracs.mp ht).1)
  have sum : (∑ j∈S,B.coeff j)=(S.card:ℝ)*(1-A.coeff t) := by
    calc
      _=∑ _j∈S,(1-A.coeff t) := sum_congr rfl (fun j h=>same j (mem_fiber.mp h).1)
      _=_ := by simp
  change (∑ j∈S,B.coeff j)+A.coeff t*B.coeff t=1 at eq
  rw [sum,bt] at eq
  obtain ⟨p,hp,w⟩:=H.compensating
  have val:=same p hp
  have half : A.coeff t=1/2 := by linarith
  rw [half] at eq
  have integer : (2:ℝ)*S.card=3 := by linarith
  have parity : 2*S.card=3 := by exact_mod_cast integer
  omega
end Green28R17.Single
