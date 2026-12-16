import DoubleMass34

noncomputable section
open Polynomial Finset Green28
namespace Green28R34

variable {t : Row} {a : ℝ} {A B : Poly} {n : ℕ}

theorem Fits.no_extra (c : Fits t a A B) (an : A.coeff n = a) (bn : B.coeff n = 1-a)
    {i j : ℕ} (eq : i+j=n) (hi : 0 < i) (u : A.coeff i = 1) : B.coeff j = 0 := by
  have neq : i ≠ n := by
    intro e
    rw [e,an] at u
    exact c.lt.ne u
  have hn : 0 < n := by omega
  let S : Finset (ℕ × ℕ) := {(i,j),(n,0),(0,n)}
  have sub : S ⊆ antidiagonal n := by
    intro x h
    simp only [S, mem_insert, mem_singleton] at h
    rcases h with rfl|rfl|rfl <;> simp [eq]
  have le := sum_le_sum_of_subset_of_nonneg
    (f:=fun x : ℕ × ℕ => A.coeff x.1 * B.coeff x.2) sub
    (fun x _ _ => mul_nonneg (c.ha x.1) (c.hb x.2))
  have bound : (A*B).coeff n ≤ 1 := by rcases c.bits n with h|h <;> simp [h]
  rw [coeff_mul] at bound
  have high := le.trans bound
  simp [S,neq,hi.ne',hn.ne',u,c.a0,c.b0,an,bn] at high
  exact le_antisymm (by linarith) (c.hb j)

theorem zeroData (ind : Independent3 a) {z : Letter} (h : WeightB a z = 0) :
    D t z = 0 := by
  unfold WeightB at h
  have eq := ind z.w (-z.q) z.r (by simp only [Int.cast_neg,mul_neg,← sub_eq_add_neg]; exact h)
  have q := neg_eq_zero.mp eq.1
  have r := eq.2
  simp [q,r] at h
  simp [D,h,r]

theorem Trace.slot_before (tr : Trace t) (last : LastTwo t)
    (c : Fits t a A B) (ind : Independent3 a)
    (la : ∀ i, A.coeff i = WeightA a (tr.L i))
    (lb : ∀ i, B.coeff i = WeightB a (tr.L i))
    (lo : Low (residual tr) n)
    (an : A.coeff n = a) (bn : B.coeff n = 1-a)
    (dn : doubled (tr.L (n+tr.p)) = true)
    {i j : ℕ} (eq : i+j=n+tr.p) (nz : tr.b.U.coeff i * tr.b.Q.coeff j ≠ 0) :
    0 < i ∧ i < tr.p ∧ A.coeff i = 1 := by
  have hu := left_ne_zero_of_mul nz
  have hq := right_ne_zero_of_mul nz
  have hi : 0 < i := by
    by_contra h
    apply hq
    simp only [doubled, Bool.and_eq_true,beq_iff_eq] at dn
    rw [show j=n+tr.p by omega, tr.q,dn.1.2]
  have u : tr.b.U.coeff i = 1 := by
    obtain ⟨g,h,_⟩ := tr.bounds last i
    omega
  have ai : A.coeff i = 1 := by
    rw [tr.u] at u
    rcases vFlag a t (tr.L i) (tr.legal i hi) with ⟨z,_⟩|⟨_,z⟩
    · simp [la,WeightA,u,z]
    · omega
  refine ⟨hi, ?_,ai⟩
  by_contra h
  have ip : tr.p < i := by
    by_contra hg
    rw [show i=tr.p by omega,tr.u,tr.first] at u
    exact zero_ne_one u
  have jn : j < n := by omega
  have tp : tr.b.T.coeff tr.p = 1 := by simp [tr.tail,tr.first,T,touch]
  have line := (readings (b:=tr.b) (W:=X^tr.p) (n:=j) tr.low tp
    (fun k hk => lo k (lt_trans hk jn))).1
  have rhs : (tr.b.V-X^tr.p*tr.b.U).coeff j = 0 := lo j jn
  rw [rhs,coeff_sub,sub_eq_zero,coeff_X_pow_mul'] at line
  apply hq
  rw [line]
  split
  · have eb := c.no_extra an bn (i:=i) (j:=j-tr.p) (by omega) hi ai
    rw [lb] at eb
    rw [tr.data]
    exact zeroData ind eb
  · rfl

theorem Trace.early_two (tr : Trace t) (last : LastTwo t)
    (c : Fits t a A B) (ind : Independent3 a)
    (la : ∀ i, A.coeff i = WeightA a (tr.L i))
    (lb : ∀ i, B.coeff i = WeightB a (tr.L i))
    (gt : tr.p < n) (bound : n < 3*tr.p) (lo : Low (residual tr) n)
    (jn : joint (tr.L n) = true) (dn : doubled (tr.L (n+tr.p)) = true) :
    ∃ i j, 0 < i ∧ i < j ∧ j < tr.p ∧ A.coeff i = 1 ∧ A.coeff j = 1 := by
  have two := tr.doubleMass last gt bound lo jn
  rw [coeff_mul] at two
  have bd (z : ℕ × ℕ) : tr.b.U.coeff z.1 * tr.b.Q.coeff z.2 ≤ 1 := by
    have a1 := (tr.bounds last z.1).2.1
    have b0 := (tr.bounds last z.2).2.2.2.1
    have b1 := (tr.bounds last z.2).2.2.2.2.1
    exact (mul_le_mul_of_nonneg_right a1 b0).trans (by simpa using b1)
  obtain ⟨⟨i,j⟩,hx,⟨k,l⟩,hy,ne,fx,fy⟩ := distinctSlots bd two
  have he : i+j=n+tr.p := mem_antidiagonal.mp hx
  have hf : k+l=n+tr.p := mem_antidiagonal.mp hy
  have neq : i ≠ k := by
    intro e
    apply ne
    exact Prod.ext e (show j=l by omega)
  simp only [joint,Bool.and_eq_true,beq_iff_eq] at jn
  have an : A.coeff n = a := by simp [la,WeightA,jn.1.1.1.1,jn.1.1.1.2]
  have bn : B.coeff n = 1-a := by simp [lb,WeightB,jn.1.1.2,jn.1.2,jn.2]
  obtain ⟨pi,ui,wi⟩ := tr.slot_before last c ind la lb lo an bn dn he fx
  obtain ⟨pk,uk,wk⟩ := tr.slot_before last c ind la lb lo an bn dn hf fy
  rcases lt_or_gt_of_ne neq with h|h
  · exact ⟨i,k,pi,h,uk,wi,wk⟩
  · exact ⟨k,i,pk,h,ui,wk,wi⟩

end Green28R34
