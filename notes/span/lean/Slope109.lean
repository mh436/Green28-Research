import Dice108
noncomputable section
open G103.Algebra G103.Data G108
namespace G109
variable {a : ℝ} {k m : ℕ}
theorem negU : negative vU4 4 289 3 217 = true := by rfl
theorem negA : negative vE2 764 661 1000 1000 = true := by rfl
theorem negB : negative vE3 1004 787 1000 1000 = true := by rfl
theorem more (ha : G103.Root a) (kp : 0<k) (slope : 289*k≤217*m) : Condition a m k := by
  by_cases h : 4*k≤3*m
  · exact by_count ha kp h
  rintro ⟨u⟩
  have x : 289*(k:ℝ) ≤ 217*m := by exact_mod_cast slope
  have y : 3*(m:ℝ) < 4*k := by exact_mod_cast lt_of_not_ge h
  apply obstruction ha u (passU4 ha) balU4 (by simp)
  apply negmix ha negU _ _ (217*(m:ℝ)-289*k) (4*(k:ℝ)-3*m) <;> norm_num <;> linarith

def Band (m k : ℕ) : Prop :=
  (661*k≤1000*m ∧ 1000*m<764*k) ∨ (787*k≤1000*m ∧ 1000*m<1004*k)

theorem reject (ha : G103.Root a) (band : Band m k) (u : ArrayProof a m k ℕ)
    (cap : ∀ i ∈ u.T, 2*(u.D i).w a ≤ 3*(1+a^2)) : False := by
  have rows (i : ℕ) (hi : i ∈ u.T) : (u.D i).Good a true := by
    have e := u.rows i hi
    exact ⟨e.Cbit,e.Hbit,e.Ylow,e.Yhigh,e.Wlow,fun _ => cap i hi⟩
  rcases band with ⟨l,h⟩|⟨l,h⟩
  · have L : 661*(k:ℝ)≤1000*m := by exact_mod_cast l
    have H : 1000*(m:ℝ)<764*k := by exact_mod_cast h
    have n := total_nonneg ha (passE2 ha) balE2 u.T u.D u.f u.g _ _ _ u.positive rows u.col u.tot u.gram
    apply (not_lt.mpr n)
    apply negmix ha negA _ _ ((1000*(m:ℝ)-661*k)/103000) ((764*(k:ℝ)-1000*m)/103000)
    all_goals norm_num <;> linarith
  · have L : 787*(k:ℝ)≤1000*m := by exact_mod_cast l
    have H : 1000*(m:ℝ)<1004*k := by exact_mod_cast h
    have n := total_nonneg ha (passE3 ha) balE3 u.T u.D u.f u.g _ _ _ u.positive rows u.col u.tot u.gram
    apply (not_lt.mpr n)
    apply negmix ha negB _ _ ((1000*(m:ℝ)-787*k)/217000) ((1004*(k:ℝ)-1000*m)/217000)
    all_goals norm_num <;> linarith
end G109
