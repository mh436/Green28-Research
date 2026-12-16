import RealLetters34
import Mathlib.Tactic.LinearCombination

noncomputable section
open Polynomial Finset Green28
namespace Green28R34

variable {t : Row} {a : ℝ} {A B : Poly}

theorem productEntries (rel : Cubic t a) (ind : Independent3 a)
    (bits : Binary (A*B)) {L : ℕ → Letter} (la : ∀ i, A.coeff i = WeightA a (L i))
    (lb : ∀ i, B.coeff i = WeightB a (L i)) {U V P Q R D' T' : ZP}
    (u : ∀ i, U.coeff i = (L i).u) (v : ∀ i, V.coeff i = (L i).v)
    (w : ∀ i, P.coeff i = (L i).w) (q : ∀ i, Q.coeff i = (L i).q)
    (r : ∀ i, R.coeff i = (L i).r) (d : ∀ i, D'.coeff i = D t (L i))
    (e : ∀ i, T'.coeff i = T t (L i)) :
    U*Q = V*D' ∧ U*R = V*T' := by
  have key (i : ℕ) : (A*B).coeff i =
      (((U*P - C t.l * (V*R)).coeff i : ℤ) : ℝ) +
      a * ((V*D' - U*Q).coeff i : ℝ) + a^2 * ((U*R - V*T').coeff i : ℝ) := by
    simp only [coeff_sub, coeff_C_mul]
    simp only [coeff_mul]
    push_cast
    simp only [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    apply sum_congr rfl
    intro z _
    rw [la, lb, u, w, v, r, d, q, e]
    simp only [WeightA, WeightB, D, T]
    push_cast
    unfold Cubic at rel
    linear_combination ((L z.1).v : ℝ) * (L z.2).r * rel
  have both (i : ℕ) :
      (V*D' - U*Q).coeff i = 0 ∧ (U*R - V*T').coeff i = 0 := by
    have xi : ∃ z : ℤ, (A*B).coeff i = (z : ℝ) := by
      rcases bits i with g|g
      · exact ⟨0, by simpa using g⟩
      · exact ⟨1, by simpa using g⟩
    obtain ⟨z,hz⟩ := xi
    apply ind ((U*P - C t.l * (V*R)).coeff i - z)
    rw [Int.cast_sub, ← hz, key i]
    ring
  have h1 : V*D' - U*Q = 0 := by
    ext i
    rw [coeff_zero]
    exact (both i).1
  have h2 : U*R - V*T' = 0 := by
    ext i
    rw [coeff_zero]
    exact (both i).2
  exact ⟨(sub_eq_zero.mp h1).symm,sub_eq_zero.mp h2⟩

theorem vFlag (a : ℝ) (t : Row) (x : Letter) (h : x ∈ alphabet t) :
    (x.v = 0 ∧ (WeightA a x = 0 ∨ WeightA a x = 1)) ∨
    (x.v = 1 ∧ x.u = 0) := by
  simp only [alphabet, List.mem_cons,List.not_mem_nil] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|h <;>
    simp_all [zeroL,touch,WeightA]

theorem startingLetter (a : ℝ) (z : Letter) (ha : 0 < a) (oa : a < 1)
    (hl : 0 ≤ WeightB a z) (hu : WeightB a z ≤ 1) (u : z.u = 0) (v : z.v = 1)
    (q : z.q = 1) (r : z.r = 0) : z = touch := by
  have w : z.w = 1 := by
    simp only [WeightB,q,r,Int.cast_one,Int.cast_zero,mul_one,mul_zero,add_zero] at hl hu
    have h : (0 : ℝ) < z.w := by linarith
    have k : (z.w : ℝ) < 2 := by linarith
    norm_cast at h k
    omega
  cases z
  simp_all [touch]

end Green28R34
