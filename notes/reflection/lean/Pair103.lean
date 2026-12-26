import Mirror103
noncomputable section
open Polynomial Finset
namespace G103.Poly
variable {a : ℝ} {S : Finset ℕ}

theorem triple_cap {b : ℝ} (f : ℕ → ℝ) (b0 : 0 ≤ b)
    (size : S.card ≤ 3)
    (one : ∀ i ∈ S, f i ≤ b)
    (two : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → f i+f j ≤ b) :
    2*(∑ i ∈ S, f i) ≤ 3*b := by
  have cases : S.card=0 ∨ S.card=1 ∨ S.card=2 ∨ S.card=3 := by omega
  rcases cases with e|e|e|e
  · rw [card_eq_zero.mp e,sum_empty];linarith
  · obtain ⟨u,rfl⟩ := card_eq_one.mp e
    rw [sum_singleton]
    linarith only [b0,one u (by simp)]
  · obtain ⟨u,v,uv,rfl⟩ := card_eq_two.mp e
    simp [uv]
    linarith only [b0,two u (by simp) v (by simp) uv]
  · obtain ⟨u,v,w,uv,uw,vw,rfl⟩ := card_eq_three.mp e
    simp [uv,uw,vw]
    linarith only [two u (by simp) v (by simp) uv,two u (by simp) w (by simp) uw,
      two v (by simp) w (by simp) vw]
end G103.Poly
