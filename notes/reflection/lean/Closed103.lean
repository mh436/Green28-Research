import RowsDone103
import Balances103
import Mix103
namespace G103.Algebra
open G103.Data
open Finset
variable {a : ℝ} {ι : Type*}

structure ArrayProof (a : ℝ) (m k : ℕ) (ι : Type*) where
  T : Finset ι
  D : ι → Col
  f : ι → Exp → ℝ
  g : Exp → ℝ
  H : ℝ
  positive : 0 < H
  rows : ∀ i ∈ T, (D i).Good a (decide (k ≤ 3))
  col : ∀ i ∈ T, (D i).vec = exps.map (f i)
  tot : ∀ p ∈ exps, ∑ i ∈ T, f i p = H * mon m k p
  gram : products T f g exps

theorem obstruction {m k : ℕ} (ha : Root a) (u : ArrayProof a m k ι)
    {cap : Bool} {S : Q} {v : Lin} (hp : Pass a cap S) (bal : balanced S v = true)
    (hc : cap = true → k ≤ 3)
    (neg : lin a v (powers m k) < 0) : False := by
  apply (not_lt.mpr _ neg)
  refine total_nonneg ha hp bal u.T u.D u.f u.g _ _ _ u.positive ?_ u.col u.tot u.gram
  intro i hi
  have e := u.rows i hi
  exact ⟨e.Cbit,e.Hbit,e.Ylow,e.Yhigh,e.Wlow,fun eq => e.Whigh (decide_eq_true (hc eq))⟩

theorem high_slope {m k : ℕ} (ha : Root a) (u : ArrayProof a m k ι)
    (hk : 0 < k) (slope : 4*k ≤ 3*m) : False := by
  have h : (0:ℝ) < k := by exact_mod_cast hk
  have f : 4*(k:ℝ) ≤ 3*m := by exact_mod_cast slope
  by_cases b : 3*(m:ℝ) < 5*k
  · apply obstruction ha u (passU4 ha) balU4 (by simp)
    apply negmix ha neg45 _ _ ((m:ℝ)-4*k/3) (5*(k:ℝ)/3-m) <;> norm_num <;> linarith
  by_cases c : 3*(m:ℝ) < 6*k
  · apply obstruction ha u (passU5 ha) balU5 (by simp)
    apply negmix ha neg56 _ _ ((m:ℝ)-5*k/3) (6*(k:ℝ)/3-m) <;> norm_num <;> linarith
  by_cases d : 3*(m:ℝ) < 7*k
  · apply obstruction ha u (passU6 ha) balU6 (by simp)
    apply negmix ha neg67 _ _ ((m:ℝ)-6*k/3) (7*(k:ℝ)/3-m) <;> norm_num <;> linarith
  · apply obstruction ha u (passU7 ha) balU7 (by simp)
    apply negmix ha neg7plus _ _ ((m:ℝ)-7*k/3) ((k:ℝ)/3) <;> norm_num <;> linarith

theorem ruled_out {m k : ℕ} (ha : Root a) (u : ArrayProof a m k ι)
    (hm : 2 ≤ m) (hk : 0 < k) (bound : k ≤ 3 ∨ 4*k ≤ 3*m) : False := by
  by_cases slope : 4*k ≤ 3*m
  · exact high_slope ha u hk slope
  have cases : m=2 ∧ k=2 ∨ m=2 ∧ k=3 ∨ m=3 ∧ k=3 := by omega
  rcases cases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · apply obstruction ha u (passE3 ha) balE3 (by simp)
    simpa using negAt ha at22
  · apply obstruction ha u (passE2 ha) balE2 (by simp)
    simpa using negAt ha at23
  · apply obstruction ha u (passE3 ha) balE3 (by simp)
    simpa using negAt ha at33

/- A second route for the historical three-light-positions input, with
   no use of the four uncapped scores. -/
theorem three_only {m : ℕ} (ha : Root a) (u : ArrayProof a m 3 ι)
    (hm : 2 ≤ m) : False := by
  by_cases big : 9 ≤ m
  · have up : (9:ℝ) ≤ m := by exact_mod_cast big
    apply obstruction ha u (passD9 ha) balD9 (by simp)
    apply negmix ha neg9plus _ _ ((m:ℝ)-9) 1 <;> norm_num <;> linarith
  have cases : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 := by omega
  rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · apply obstruction ha u (passE2 ha) balE2 (by simp)
    simpa using negAt ha at23
  · apply obstruction ha u (passE3 ha) balE3 (by simp)
    simpa using negAt ha at33
  · apply obstruction ha u (passD4 ha) balD4 (by simp)
    simpa using negAt ha at43
  · apply obstruction ha u (passD4 ha) balD4 (by simp)
    simpa using negAt ha at53
  · apply obstruction ha u (passD6 ha) balD6 (by simp)
    simpa using negAt ha at63
  · apply obstruction ha u (passD6 ha) balD6 (by simp)
    simpa using negAt ha at73
  · apply obstruction ha u (passD6 ha) balD6 (by simp)
    simpa using negAt ha at83
end G103.Algebra
