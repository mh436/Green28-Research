import Prefix30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open FiniteDimensional

/-- Drop one coefficient of the left prefix at the cost of one extra power.
The inner induction varies the actual exponent on the right. -/
theorem drop_prefix {A B : Poly} {i m : ℕ} (mb : B.Monic) (bits : Binary (A*B))
    (prev : coeffSpan A * coeffSpan B ^ m ≤ front A (i+1) * coeffSpan B ^ m) :
    coeffSpan A * coeffSpan B ^ (m+1) ≤ front A i * coeffSpan B ^ (m+1) := by
  let V:=coeffSpan B
  let T:=front A i * V^(m+1)
  have early (x : ℝ) (hx : x∈front A i) (y : ℝ) (hy : y∈V^m) (v : ℝ) (hv : v∈V) :
      x*y*v∈T:=by
    rw [mul_assoc]
    apply Submodule.mul_mem_mul hx
    rw [pow_succ];exact Submodule.mul_mem_mul hy hv
  conv_lhs => rw [pow_succ,←mul_assoc,mul_comm _ (coeffSpan B)]
  change coeffSpan B * (coeffSpan A * V^m) ≤ T
  apply coeff_mul_le
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro w hw
    rw [mul_comm]
    refine Submodule.mul_induction_on (C:=fun x => x*B.coeff j∈T) (prev hw) ?_ ?_
    · intro x hx y hy
      refine Submodule.span_induction (p:=fun z => z*y*B.coeff j∈T) hx ?_ ?_ ?_ ?_
      · rintro z (rfl|⟨k,hk,rfl⟩)
        · exact early _ (front_one A i) y hy _ (inSpan B j)
        change k<i+1 at hk
        by_cases lt : k<i
        · exact early _ (front_coeff A lt) y hy _ (inSpan B j)
        have ki : k=i:=by omega
        subst k
        rw [mul_right_comm]
        apply isolate
        · rcases bits (i+j) with h|h
          · rw [h,zero_mul];exact T.zero_mem
          rw [h]
          simpa only [mul_one] using early _ (front_one A i) y hy _ (span_one mb)
        intro a b eq ne
        rw [mul_right_comm]
        by_cases l : a<i
        · exact early _ (front_coeff A l) y hy _ (inSpan B b)
        rw [mul_comm _ (B.coeff b)]
        exact ih b (by omega) _ (Submodule.mul_mem_mul (inSpan A a) hy)
      · change 0*y*B.coeff j∈T
        rw [zero_mul,zero_mul];exact T.zero_mem
      · intro a b ha hb
        rw [add_mul,add_mul];exact T.add_mem ha hb
      intro c a ha
      rw [smul_mul_assoc,smul_mul_assoc];exact T.smul_mem c ha
    intro x y hx hy
    rw [add_mul];exact T.add_mem hx hy

/-- Descend through the prefix by codimension. Skipping a dependent coefficient
does not change the required exponent. -/
theorem prefix_power {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    (i m : ℕ) (budget : finrank ℚ (coeffSpan A) ≤ finrank ℚ (front A i)+m) :
    coeffSpan A * coeffSpan B ^ m = front A i * coeffSpan B ^ m := by
  letI := span_finite A
  generalize en : A.natDegree+1-i=n
  induction n using Nat.strong_induction_on generalizing i m with
  | h n ih =>
    by_cases done : A.natDegree<i
    · rw [front_full ma done]
    have less : A.natDegree+1-(i+1)<n:=by omega
    rcases (front_mono A (Nat.le_succ i)).eq_or_lt with same|strict
    · rw [same] at budget ⊢
      exact ih _ less _ _ budget rfl
    letI := Submodule.finiteDimensional_of_le (front_le ma (i+1))
    have gain : finrank ℚ (front A i)<finrank ℚ (front A (i+1)):=Submodule.finrank_lt_finrank_of_lt strict
    have upper:=Submodule.finrank_le_finrank_of_le (front_le ma (i+1))
    cases m with
    | zero => omega
    | succ m =>
      have e:=ih _ less (i+1) m (by omega) rfl
      exact le_antisymm (drop_prefix mb bits e.le) (Submodule.mul_le_mul (front_le ma i) le_rfl)

theorem stable_power {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    (m : ℕ) (budget : finrank ℚ (coeffSpan A) ≤ m+1) :
    coeffSpan A * coeffSpan B ^ m = coeffSpan B ^ m := by
  have cap : finrank ℚ (front A 0)=1:=by
    rw [front_zero,Submodule.one_eq_span]
    exact finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)
  simpa only [front_zero,one_mul] using prefix_power ma mb bits 0 m (by omega)

end Green28R30
