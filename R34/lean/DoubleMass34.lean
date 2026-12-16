import Contact34

noncomputable section
open Polynomial Finset Green28
namespace Green28R34

variable {t : Row} {n : ℕ}

def LastTwo (t : Row) := t = row04 ∨ t = row05

theorem Trace.bounds (a : Trace t) (last : LastTwo t) (i : ℕ) :
    0 ≤ a.b.U.coeff i ∧ a.b.U.coeff i ≤ 1 ∧ 0 ≤ a.b.V.coeff i ∧
    0 ≤ a.b.Q.coeff i ∧ a.b.Q.coeff i ≤ 1 ∧
    (a.b.R.coeff i ≤ 1 → 0 ≤ a.b.D.coeff i) := by
  rw [a.u,a.v,a.q,a.r,a.data]
  by_cases hi : i=0
  · simp [hi,a.start,origin,D]
  have h := a.legal i (Nat.pos_of_ne_zero hi)
  generalize a.L i = z at h ⊢
  rcases last with rfl|rfl <;>
    simp only [alphabet,List.mem_cons,List.not_mem_nil] at h <;>
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|h <;>
    first | contradiction | decide

theorem Trace.nonnegativeData (a : Trace t) (last : LastTwo t)
    (bound : n < 3*a.p) (lo : Low (residual a) n) {i : ℕ} (hi : i ≤ n) :
    0 ≤ a.b.D.coeff i := by
  apply (a.bounds last i).2.2.2.2.2
  have hp := a.hp
  have tp : a.b.T.coeff a.p = 1 := by simp [a.tail,a.first,T,touch]
  have low := (readings (W:=X^a.p) a.low tp (n:=n) lo).2.1
  have r := low i (by omega)
  rw [coeff_sub,coeff_X_pow_mul',sub_eq_zero] at r
  rw [r]
  split
  · have er := (transmit a.b.u a.b.r a.quiet a.low).1 (i-a.p) (by omega)
    rw [a.tail,T,← a.r,er,mul_zero,add_zero,← a.q]
    exact (a.bounds last _).2.2.2.2.1
  · decide

theorem Trace.doubleMass (a : Trace t) (last : LastTwo t)
    (gt : a.p < n) (bound : n < 3*a.p) (lo : Low (residual a) n)
    (jn : joint (a.L n) = true) :
    2 ≤ (a.b.U*a.b.Q).coeff (n+a.p) := by
  rw [a.b.q,coeff_mul]
  let S : Finset (ℕ × ℕ) := {(n,a.p),(a.p,n)}
  have sub : S ⊆ antidiagonal (n+a.p) := by
    intro x h
    simp only [S,mem_insert,mem_singleton] at h
    rcases h with rfl|rfl <;> simp [add_comm]
  have nonneg (z : ℕ × ℕ) (hz : z ∈ antidiagonal (n+a.p)) (_ : z ∉ S) :
      0 ≤ a.b.V.coeff z.1 * a.b.D.coeff z.2 := by
    by_cases hj : z.1 < a.p
    · rw [a.quiet _ hj, zero_mul]
    have he : z.1 + z.2 = n+a.p := mem_antidiagonal.mp hz
    exact mul_nonneg (a.bounds last _).2.2.1 (a.nonnegativeData last bound lo (by omega))
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg sub nonneg)
  have hne : (n,a.p) ≠ (a.p,n) := by simp [gt.ne,gt.ne']
  simp only [joint,Bool.and_eq_true,beq_iff_eq] at jn
  simp [S,hne,gt.ne,gt.ne',a.v,a.data,D,a.first,touch,jn.1.1.1.2,jn.1.1.2,jn.2]

theorem distinctSlots {S : Finset (ℕ × ℕ)} {f : ℕ × ℕ → ℤ}
    (bd : ∀ z, f z ≤ 1) (two : 2 ≤ ∑ z ∈ S, f z) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ f x ≠ 0 ∧ f y ≠ 0 := by
  obtain ⟨x,hx,px⟩ := exists_ne_zero_of_sum_ne_zero (show ∑ z ∈ S, f z ≠ 0 by omega)
  by_contra h
  have only (y : ℕ × ℕ) (hy : y ∈ S) (hne : y ≠ x) : f y = 0 := by
    by_contra py
    exact h ⟨x,hx,y,hy,hne.symm,px,py⟩
  rw [sum_eq_single_of_mem x hx only] at two
  have := bd x
  omega

end Green28R34
