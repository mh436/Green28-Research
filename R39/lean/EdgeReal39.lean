import EdgeMask39

noncomputable section
open Polynomial Green28 Green28R34 Green28R38
namespace Green28R39

variable {a : ℝ} {A B : Poly}

theorem exclude_edge (pos : 0<a) (lt : a<1)
    (rel : a^3+2*a^2-2=0) (ind : Independent3 a)
    (hi : 2-a<1+a^2) (box : ∀ i, 0≤B.coeff i ∧ B.coeff i≤1)
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (bits : Binary (A*B))
    (left : ∀ i, LeftSet a (A.coeff i)) (right : ∀ i, LinearBit a (B.coeff i))
    (used : ∃ i,A.coeff i=a) : False := by
  obtain ⟨L,st,law,la,lb,N,fin⟩ := choose_letters a0 b0 left right
  obtain ⟨U,u⟩ := realize (fun i => (L i).u) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨V,v⟩ := realize (fun i => (L i).v) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨W,w⟩ := realize (fun i => (L i).w) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨Q,q⟩ := realize (fun i => (L i).q) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨R,r⟩ := realize (fun i => (L i).r) (N:=N) (by intro i h;simp [fin i h,zeroL])
  let t : Row := ⟨-2,0,2,0,0,0,0,0,0⟩
  have cube : Cubic t a := by norm_num [Cubic,t];linarith
  obtain ⟨uq,ur⟩ := productEntries cube ind bits la lb u v w q r
    (D':=W) (T':=Q+R+R)
    (fun i => by simp [D,t,w]) (fun i => by simp [T,t,q,r];ring)
  refine edge_mask pos lt hi (by rw [u,st];rfl) (by rw [v,st];rfl)
    (by rw [w,st];rfl) (by rw [q,st];rfl) ?_ ?_ ?_ ?_ ?_ uq ur
    (edge_cap rel bits la lb u v w q r uq ur)
  · intro i
    rw [u]
    have := (law i).1
    omega
  · intro i
    rw [v]
    have := (law i).1
    omega
  · obtain ⟨i,x⟩ := used
    refine ⟨i,?_⟩
    rw [v]
    rw [la,WeightA] at x
    rcases (law i).1 with ⟨hu,hv⟩|⟨hu,hv⟩|⟨_,hv⟩
    · simp [hu,hv] at x
      exact (pos.ne x).elim
    · simp [hu,hv] at x
      exact (lt.ne' x).elim
    · rw [hv];decide
  · intro i
    rw [q]
    exact (law i).2
  · intro i
    have h := box i
    rw [lb,WeightB] at h
    rw [w,q,r]
    exact h

theorem binary_edge (pos : 0<a) (lt : a<1)
    (rel : a^3+2*a^2-2=0) (ind : Independent3 a) (hi : 2-a<1+a^2)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, LinearBit a (B.coeff j)) : Binary A ∧ Binary B := by
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  let P := down A x
  let S := down B y
  have bs : Binary (P*S) := shiftedProduct bits
  have hp : Nonneg P := fun j => by simp only [P,coeff_down]; exact ha _
  have hs : Nonneg S := fun j => by simp only [S,coeff_down]; exact hb _
  have swap : Binary (B*A) := by rwa [mul_comm]
  have h0 : P.coeff 0 ≠ 0 := by
    simpa only [P,x,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have g0 : S.coeff 0 ≠ 0 := by
    simpa only [S,y,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have r0 := bs 0
  rw [mul_coeff_zero] at r0
  have up : P.coeff 0 ≤ 1 := by simp only [P,coeff_down]; exact coeff_bound A B mb ha hb bits _
  have us : S.coeff 0 ≤ 1 := by simp only [S,coeff_down]; exact coeff_bound B A ma hb ha swap _
  obtain ⟨sp,ss⟩ := one_pair (hp 0) (hs 0) up us (r0.resolve_left (mul_ne_zero h0 g0))
  have binary : Binary A := by
    intro j
    rcases left j with zero|one|given
    · exact .inl zero
    · exact .inr one
    have hj : x ≤ j := by
      by_contra h
      have z : A.coeff j = 0 := coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp h)
      exact pos.ne (z.symm.trans given)
    have box (i : ℕ) : 0≤S.coeff i ∧ S.coeff i≤1 := by
      refine ⟨hs i,?_⟩
      simp only [S,coeff_down]
      exact coeff_bound B A ma hb ha swap _
    exact (exclude_edge (A:=P) (B:=S) pos lt rel ind hi box sp ss bs
      (fun n => by simp only [P,coeff_down]; exact left _)
      (fun n => by simp only [S,coeff_down]; exact right _)
      ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

end Green28R39
