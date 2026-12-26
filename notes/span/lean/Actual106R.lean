import Symmetry106R
import Closed106

/- All inputs are actual finite weights. The absence of a light-label
   count on the other die is deliberate. -/
noncomputable section
open Polynomial Finset G103.Poly G104
open scoped Classical
namespace G106Audit
variable {a z : ℝ} {U V : ZP} {B : RP} {H L S T : Finset ℤ} {f g p : ℤ → ℝ}

theorem few_lights_polynomial (pa : 0 < a) (la : a < 1)
    (degree : (minpoly ℚ a).natDegree = 3)
    (hu : Bits U) (hv : Bits V) (nu : U ≠ 0) (nv : V ≠ 0)
    (sep : Apart U V) (few : V.support.card ≤ 3) (pos : NN B) (nb : B ≠ 0) :
    ¬ Bin (act a U V * B) := by
  intro prod
  have size := G106.four_or_more (normalise pa la hu hv nu nv sep pos nb prod) degree
  rw [reflected_count] at size
  omega

theorem few_lights_labels (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (major : H.Nonempty) (minor : L.Nonempty) (sep : Disjoint H L)
    (few : L.card ≤ 3)
    (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∀ n : ℤ, G103.sumWeight H L z a p n = 0 ∨
      G103.sumWeight H L z a p n = c := by
  rintro ⟨c,hc,uni⟩
  obtain ⟨_,_,_,m,_,size,_⟩ := from_integer_labels pa la hz major minor sep
    nonneg positive finite hc uni
  have lo := G106.four_or_more m degree
  omega

/-- Uniformity for actual finite dice forces at least four light labels,
    a nonsymmetric light set, and the fixed real cubic ratio. -/
theorem necessary_conditions (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    {c : ℝ} (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c) :
    a^3+a = 1 ∧ 4 ≤ (weightSet S f (z*a)).card ∧
        ¬ SymmetricLabels (weightSet S f (z*a)) := by
  obtain ⟨_,_,_,m,_,size,turn⟩ := of_dice pa la hz two heavy light anyT pg uniform
  have lo := G106.four_or_more m degree
  exact ⟨G104.ratio m degree,by omega,fun sym => asymmetric_light_mask m degree (turn sym)⟩

/-- At most three light labels. Both supports may contain negative integers. -/
theorem few_lights_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (few : (weightSet S f (z*a)).card ≤ 3)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y) :
    ¬ ∃ c : ℝ, ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c := by
  rintro ⟨c,flat⟩
  have h := (necessary_conditions pa la hz degree two heavy light anyT pg flat).2.1
  omega

end G106Audit
