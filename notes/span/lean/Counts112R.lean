import SpanTen112R
import Small109R
noncomputable section
open Finset G103.Label G106Audit G108 G109Audit G103.Algebra.Zones109
namespace G112Audit
variable {S T : Finset ℤ} {z c a : ℝ} {f g : ℤ → ℝ}

/-- Four lighter labels, no restriction on the number of heavier ones. -/
theorem span_four_light (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (four : (weightSet S f (z*a)).card = 4) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  have num := count_input pa la hz two heavy light anyT pg uniform degree
  by_cases size : S.card≤10
  · exact span_ten pa la hz two heavy light anyT pg uniform degree size
  apply interval_bounds pa la hz two heavy light anyT pg uniform degree
  unfold Counts
  omega

/-- Exhaust the count alternatives at the first size beyond the theorem.
No realizability assertion is made for either of the residual pairs. -/
theorem eleven_boundary (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (size : S.card ≤ 11) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) ∨
    (S.card = 11 ∧
      (((weightSet S f z).card = 2 ∧ (weightSet S f (z*a)).card = 9) ∨
       ((weightSet S f z).card = 6 ∧ (weightSet S f (z*a)).card = 5))) := by
  have num := count_input pa la hz two heavy light anyT pg uniform degree
  by_cases small : S.card≤10
  · exact .inl (span_ten pa la hz two heavy light anyT pg uniform degree small)
  by_cases ok : Counts (weightSet S f z).card (weightSet S f (z*a)).card
  · exact .inl (interval_bounds pa la hz two heavy light anyT pg uniform degree ok)
  unfold Counts at ok
  right
  omega

end G112Audit
#check G112Audit.span_four_light
#print axioms G112Audit.span_four_light
#check G112Audit.eleven_boundary
#print axioms G112Audit.eleven_boundary
