import LeafCases

noncomputable section
namespace Green28R07

theorem unit_of_positive_diagonal {f s : ℝ} (bit : f = 0 ∨ f = 1)
    (expand : f = s) (pos : 0 < s) : s = 1 := by
  subst f
  exact bit.resolve_left (ne_of_gt pos)

/-- A signed sum of vanishing equations cannot cancel a strictly positive sum. -/
theorem impossible_positive_identity {errors positive : ℝ}
    (all_zero : errors = 0) (strict : 0 < positive) (identity : errors + positive = 0) : False := by
  linarith

end Green28R07
