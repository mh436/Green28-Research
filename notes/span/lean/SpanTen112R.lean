import UEnd112R
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit G108 G109Audit G110
namespace G112Audit

variable {S T : Finset ℤ} {z c a : ℝ} {f g : ℤ → ℝ}
theorem span_ten (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (size : S.card ≤ 10) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  rcases G112.dice_ten pa la hz two heavy light anyT pg uniform degree size with h|⟨_,_,_,ex⟩
  · exact h
  exact (no_exception ex).elim

end G112Audit
#print G108.Endpoints
#print G108.Bounds
#print G108.Conclusion
#check G112Audit.span_ten
#print axioms G112Audit.span_ten
