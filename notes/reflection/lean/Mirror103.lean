import Independent103
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.RingTheory.Polynomial.Content
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Algebra.BigOperators.NatAntidiagonal

noncomputable section
open Polynomial Finset
namespace G103.Poly

abbrev ZP := Polynomial ℤ
abbrev RP := Polynomial ℝ
def Bits (P : ZP) : Prop := ∀ i : ℕ, P.coeff i = 0 ∨ P.coeff i = 1

variable {D : ℕ} {P Q U F L : ZP}
theorem reflected_le (d : P.natDegree ≤ D) : (reflect D P).natDegree ≤ D := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro n hn
  rw [coeff_reflect,revAt_eq_self_of_lt hn]
  exact coeff_eq_zero_of_natDegree_lt (d.trans_lt hn)

@[simp] theorem twice (D : ℕ) (P : ZP) : reflect D (reflect D P) = P := by
  ext i; rw [coeff_reflect,coeff_reflect,revAt_invol]

theorem sum_coeff (d : P.natDegree ≤ D) :
    ∑ i ∈ range (D+1), P.coeff i = P.eval 1 := by
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le d)];simp

theorem eval_flip (d : P.natDegree ≤ D) : (reflect D P).eval 1 = P.eval 1 := by
  rw [←sum_coeff (reflected_le d),←sum_coeff d,←sum_range_reflect (fun i => P.coeff i) (D+1)]
  apply Finset.sum_congr rfl
  intro i hi
  rw [coeff_reflect, revAt_le (show i ≤ D from Nat.le_of_lt_succ (mem_range.mp hi))]
  simp

theorem scalar (P Q : ZP) (D : ℕ) :
    (P * reflect D Q).coeff D = ∑ i ∈ range (D+1), P.coeff i * Q.coeff i := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j => P.coeff i * (reflect D Q).coeff j)]
  apply Finset.sum_congr rfl
  intro i hi
  have h : i ≤ D := Nat.le_of_lt_succ (mem_range.mp hi)
  rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self h]

theorem flip_autocorr {E : ℕ} (d : P.natDegree ≤ D) (e : Q.natDegree ≤ E) :
    (reflect D P*Q) * reflect (D+E) (reflect D P*Q) =
    (P*Q) * reflect (D+E) (P*Q) := by
  rw [reflect_mul _ _ (reflected_le d) e,reflect_mul _ _ d e,twice]
  ring

theorem flip_bits {E : ℕ} (d : P.natDegree ≤ D) (e : Q.natDegree ≤ E)
    (bits : Bits (P*Q)) : Bits (reflect D P*Q) := by
  let A := reflect D P*Q
  let n := D+E
  have db : (P*Q).natDegree ≤ n := natDegree_mul_le.trans (Nat.add_le_add d e)
  have da : A.natDegree ≤ n := natDegree_mul_le.trans (Nat.add_le_add (reflected_le d) e)
  have corr : A * reflect n A = (P*Q) * reflect n (P*Q) := flip_autocorr d e
  have sums : ∑ i ∈ range (n+1), (A.coeff i*A.coeff i-A.coeff i) = 0 := by
    rw [sum_sub_distrib,←scalar, corr,scalar,sum_coeff da]
    have same : A.eval 1 = (P*Q).eval 1 := by
      dsimp only [A];rw [eval_mul,eval_mul,eval_flip d]
    rw [same,←sum_coeff db,sub_eq_zero]
    apply Finset.sum_congr rfl
    intro i _
    rcases bits i with f|f <;> rw [f] <;> norm_num
  have nn : ∀ i ∈ range (n+1), 0 ≤ A.coeff i*A.coeff i-A.coeff i := by
    intro i _
    rcases le_or_gt (A.coeff i) 0 with h|h
    · exact sub_nonneg.mpr (h.trans (mul_self_nonneg _))
    · exact sub_nonneg.mpr (le_mul_of_one_le_right h.le (by omega))
  intro i
  by_cases hi : i ≤ n
  · have f := (sum_eq_zero_iff_of_nonneg nn).mp sums i (mem_range.mpr (Nat.lt_succ_of_le hi))
    rw [← mul_sub_one,mul_eq_zero,sub_eq_zero] at f
    exact f
  · exact Or.inl (coeff_eq_zero_of_natDegree_lt (da.trans_lt (lt_of_not_ge hi)))

theorem pair_unique (p : Bits P) (q : Bits Q) (u : Bits U) (u0 : U.coeff 0 = 1)
    (eq : P*Q = U*U) : P = U ∧ Q = U := by
  have init : P.coeff 0=1 ∧ Q.coeff 0=1 := by
    have e := congrArg (fun A : ZP => A.coeff 0) eq
    simp only [coeff_zero_eq_eval_zero,eval_mul] at e
    simp only [← coeff_zero_eq_eval_zero,u0,one_mul] at e
    rcases p 0 with a|a <;> rcases q 0 with b|b <;> simp [a,b] at e ⊢
  have hh (n : ℕ) : P.coeff n=U.coeff n ∧ Q.coeff n=U.coeff n := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      cases n with
      | zero => exact ⟨init.1.trans u0.symm,init.2.trans u0.symm⟩
      | succ m =>
        have e := congrArg (fun A : ZP => A.coeff (m+1)) eq
        change (P*Q).coeff (m+1) = (U*U).coeff (m+1) at e
        rw [coeff_mul,coeff_mul,
          Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => P.coeff i*Q.coeff j),
          Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => U.coeff i*U.coeff j),
          sum_range_succ,sum_range_succ _ (m+1),sum_range_succ' _ m,sum_range_succ' _ m] at e
        have z : ∑ i ∈ range m, P.coeff (i+1) * Q.coeff (m+1-(i+1)) =
                 ∑ i ∈ range m, U.coeff (i+1) * U.coeff (m+1-(i+1)) := by
          apply Finset.sum_congr rfl
          intro i hi
          have k := mem_range.mp hi
          rw [(ih (i+1) (by omega)).1,(ih (m+1-(i+1)) (by omega)).2]
        rw [z] at e
        simp only [Nat.sub_self,Nat.sub_zero,init.1,init.2,u0,one_mul,mul_one] at e
        have := p (m+1)
        have := q (m+1)
        have := u (m+1)
        omega
  exact ⟨Polynomial.ext fun i => (hh i).1, Polynomial.ext fun i => (hh i).2⟩
end G103.Poly
