import Real106

/- Shrink the endpoint assumptions to disjoint, nonempty masks and an
   arbitrary nonzero partner. All three polynomials may start with zeros. -/
noncomputable section
open Polynomial Finset G103.Poly G104
namespace G106Audit

variable {a : ℝ} {U V : ZP} {B : RP}

def Apart (U V : ZP) : Prop :=
  ∀ i, U.coeff i = 1 → V.coeff i = 0

theorem occupancy (pa : 0 < a) (la : a < 1) (hu : Bits U) (hv : Bits V)
    (sep : Apart U V) (i : ℕ) :
    ((act a U V).coeff i=0 ∨ (act a U V).coeff i=1 ∨ (act a U V).coeff i=a) ∧
    ((act a U V).coeff i=1 ↔ U.coeff i=1) ∧ ((act a U V).coeff i=a ↔ V.coeff i=1) := by
  rw [realAct]
  rcases hu i with u|u
  · rcases hv i with v|v <;> simp [u,v,pa.ne,pa.ne',la.ne,la.ne']
  simp [u,sep _ u,la.ne,la.ne']

theorem light_width (pa : 0 < a) (la : a < 1) (hu : Bits U) (hv : Bits V)
    (nv : V ≠ 0) (sep : Apart U V) : V.natDegree ≤ (act a U V).natDegree :=
  le_natDegree_of_ne_zero (((occupancy pa la hu hv sep _).2.2.mpr
    (mono_of_bit hv nv).coeff_natDegree).trans_ne pa.ne')

theorem reflected_count (D : ℕ) (U : ZP) :
    (reflect D U).support.card = U.support.card := by
  rw [reflect_support]
  exact Finset.card_image_of_injective _ (revAt D).injective

/-- Keep both original masks visible in the reversal used by R106. -/
theorem normalise (pa : 0 < a) (la : a < 1)
    (hu : Bits U) (hv : Bits V) (nu : U ≠ 0) (nv : V ≠ 0)
    (sep : Apart U V) (pos : NN B) (nb : B ≠ 0) (prod : Bin (act a U V * B)) :
    Input a (reflect (act a U V).natDegree U) (reflect (act a U V).natDegree V)
      B.reverse := by
  have h := occupancy pa la hu hv sep
  have heavy := (h _).2.1.mpr (mono_of_bit hu nu).coeff_natDegree
  have light := (h _).2.2.mpr (mono_of_bit hv nv).coeff_natDegree
  have m := G106.unshift pa la (fun i => (h i).1) ⟨_,heavy⟩
    ⟨_,(G106.place pa.ne' _ _).mpr light⟩ nb pos prod
  have top : mask (G106.places (act a U V).reverse 1) = reflect (act a U V).natDegree U := by
    ext i
    simp only [mask_at,G106.place one_ne_zero,coeff_reverse,coeff_reflect,(h _).2.1]
    rcases hu (revAt (act a U V).natDegree i) with u|u <;> simp [u]
  have bottom : mask (G106.places (act a U V).reverse a) = reflect (act a U V).natDegree V := by
    ext i
    simp only [mask_at,G106.place pa.ne',coeff_reverse,coeff_reflect,(h _).2.2]
    rcases hv (revAt (act a U V).natDegree i) with v|v <;> simp [v]
  rwa [top,bottom] at m

theorem polynomial_ratio (pa : 0 < a) (la : a < 1)
    (hu : Bits U) (hv : Bits V) (nu : U ≠ 0) (nv : V ≠ 0)
    (sep : Apart U V) (pos : NN B) (nb : B ≠ 0) (prod : Bin (act a U V * B))
    (degree : (minpoly ℚ a).natDegree = 3) : a^3+a=1 :=
  G104.ratio (normalise pa la hu hv nu nv sep pos nb prod) degree

end G106Audit
