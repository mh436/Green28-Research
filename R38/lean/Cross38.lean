import Prefix34

noncomputable section
open Polynomial Finset Green28R34
namespace Green28R38

def NN (P : ZP) : Prop := ∀ i, 0 ≤ P.coeff i

variable {M L N W : ZP}

theorem NN.add (a : NN M) (b : NN L) : NN (M+L) := by
  intro i
  rw [coeff_add]
  exact add_nonneg (a i) (b i)

theorem NN.mul (a : NN M) (b : NN L) : NN (M*L) := by
  intro i
  rw [coeff_mul]
  exact sum_nonneg fun z _ => mul_nonneg (a z.1) (b z.2)

theorem NN.cell (a : NN M) (b : NN L) (i j : ℕ) :
    M.coeff i * L.coeff j ≤ (M*L).coeff (i+j) := by
  rw [coeff_mul]
  exact single_le_sum (f:=fun z : ℕ × ℕ => M.coeff z.1 * L.coeff z.2)
    (fun z _ => mul_nonneg (a z.1) (b z.2)) (show (i,j) ∈ antidiagonal (i+j) from mem_antidiagonal.mpr rfl)

theorem NN.on (a : NN M) {i : ℕ} (hi : i∈M.support) : 1 ≤ M.coeff i := by
  have := a i
  rw [mem_support_iff] at hi
  omega

theorem total (P : ZP) : P.eval 1 = ∑ i∈P.support, P.coeff i := by
  simp [eval_eq_sum,Polynomial.sum]

theorem NN.mass (a : NN M) : 0 ≤ M.eval 1 := by
  rw [total]
  exact sum_nonneg fun i _ => a i

theorem NN.atMost (a : NN M) (i : ℕ) : M.coeff i ≤ M.eval 1 := by
  by_cases h : i∈M.support
  · rw [total]
    exact single_le_sum (fun j _ => a j) h
  simp only [mem_support_iff,not_not] at h
  rw [h]
  exact a.mass

/-- Fix the first position x. As j runs over L, the fiber x+j cannot
    reuse the same position k of N against M. Otherwise the two crossed
    representations give a collision in M*L. -/
theorem cross_unique (a : NN M) (b : NN L) (cap : ∀ i, (M*L).coeff i ≤ 1)
    {x k j t : ℕ} (hj : j∈L.support) (ht : t∈L.support)
    (lj : k ≤ x+j) (lt : k ≤ x+t)
    (mj : M.coeff (x+j-k) ≠ 0) (mt : M.coeff (x+t-k) ≠ 0) : j=t := by
  by_contra ne
  let n := x+j-k+t
  have sub : {(x+j-k,t),(x+t-k,j)} ⊆ antidiagonal n := by
    intro z hz
    simp only [mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl <;> rw [mem_antidiagonal]
    dsimp [n]
    omega
  have h := sum_le_sum_of_subset_of_nonneg
    (f:=fun z : ℕ × ℕ => M.coeff z.1*L.coeff z.2) sub
    (fun z _ _ => mul_nonneg (a z.1) (b z.2))
  have different : (x+j-k,t) ≠ (x+t-k,j) := fun e => ne (congrArg Prod.snd e).symm
  rw [sum_insert (by simpa using different),sum_singleton,←coeff_mul] at h
  have u := mul_le_mul (a.on (mem_support_iff.mpr mj)) (b.on ht) zero_le_one (a _)
  have v := mul_le_mul (a.on (mem_support_iff.mpr mt)) (b.on hj) zero_le_one (a _)
  exact (by dsimp at h; have := cap n; omega)

theorem spread (M N : ZP) (n : ℕ) :
    (M*N).coeff n = ∑ k∈N.support, N.coeff k * (if k ≤ n then M.coeff (n-k) else 0) := by
  conv_lhs => rw [mul_comm,N.as_sum_support_C_mul_X_pow]
  simp only [Finset.sum_mul,finset_sum_coeff,mul_assoc,coeff_C_mul,coeff_X_pow_mul']

theorem budget (a : NN M) (b : NN L) (c : NN N) (cap : ∀ i, (M*L).coeff i ≤ 1)
    (x : ℕ) : ∑ j∈L.support, (M*N).coeff (x+j) ≤ N.eval 1 := by
  simp_rw [spread]
  rw [sum_comm,total]
  apply sum_le_sum
  intro k _
  by_cases hit : ∃ j∈L.support, k ≤ x+j ∧ M.coeff (x+j-k) ≠ 0
  · obtain ⟨j,hj,le,mj⟩ := hit
    rw [sum_eq_single_of_mem j hj,if_pos le]
    · have d := a.cell b (x+j-k) j
      have e := mul_le_mul_of_nonneg_left (b.on hj) (a (x+j-k))
      have h : M.coeff (x+j-k) ≤ 1 := by have := cap (x+j-k+j); omega
      simpa only [mul_one] using mul_le_mul_of_nonneg_left h (c k)
    · intro t ht nt
      split
      · rename_i lt
        have h : M.coeff (x+t-k) = 0 := by
          by_contra mt
          exact nt (cross_unique a b cap hj ht le lt mj mt).symm
        rw [h,mul_zero]
      · exact mul_zero _
  · rw [sum_eq_zero]
    · exact c k
    intro j hj
    split
    · rename_i le
      have h : M.coeff (x+j-k) = 0 := by
        by_contra mj
        exact hit ⟨j,hj,le,mj⟩
      rw [h,mul_zero]
    · exact mul_zero _

end Green28R38
