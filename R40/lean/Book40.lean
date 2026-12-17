import Letter40

noncomputable section
open Polynomial Finset Green28 Green28R34 Green28R38
namespace Green28R40

structure Book (t : Row) where
  p : ℕ
  hp : 0 < p
  b : System34
  L : ℕ → Letter
  start : L 0 = origin
  first : L p = touch
  legal : ∀ i, 0 < i → Rule (L i)
  quiet : Low b.V p
  low : Low b.T p
  u : ∀ i, b.U.coeff i = (L i).u
  v : ∀ i, b.V.coeff i = (L i).v
  q : ∀ i, b.Q.coeff i = (L i).q
  r : ∀ i, b.R.coeff i = (L i).r
  data : ∀ i, b.D.coeff i = D t (L i)
  tail : ∀ i, b.T.coeff i = T t (L i)

variable {a : ℝ} {A B : Poly} {t : Row}

theorem real_ends (a0 : A.coeff 0=1) (b0 : B.coeff 0=1)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) {i : ℕ} (hi : 0 < i) :
    A.coeff i + B.coeff i ≤ 1 := by
  let Z : Finset (ℕ × ℕ) := {(i,0),(0,i)}
  have sub : Z ⊆ antidiagonal i := by
    intro x h
    simp only [Z, mem_insert,mem_singleton] at h
    rcases h with rfl|rfl <;> simp
  have ne : (i,0) ≠ ((0,i) : ℕ × ℕ) := by simp [hi.ne']
  have le := sum_le_sum_of_subset_of_nonneg
    (f:=fun x : ℕ × ℕ => A.coeff x.1 * B.coeff x.2) sub
    (fun x _ _ => mul_nonneg (ha x.1) (hb x.2))
  have bound : (A*B).coeff i ≤ 1 := by rcases bits i with h|h <;> simp [h]
  rw [coeff_mul] at bound
  simpa [Z,ne,a0,b0] using le.trans bound

theorem pick_symbol {x y : ℝ} (hx : LeftSet a x) (hy : Rep a y) :
    ∃ z : Letter, Legal z ∧ x=WeightA a z ∧ y=WeightB a z := by
  obtain ⟨w,q,r,eq⟩ := hy
  rcases hx with rfl|rfl|rfl
  · exact ⟨⟨0,0,w,q,r⟩,.inl ⟨rfl,rfl⟩,by simp [WeightA],eq⟩
  · exact ⟨⟨1,0,w,q,r⟩,.inr (.inl ⟨rfl,rfl⟩),by simp [WeightA],eq⟩
  · exact ⟨⟨0,1,w,q,r⟩,.inr (.inr ⟨rfl,rfl⟩),by simp [WeightA],eq⟩

theorem pick_symbols (a0 : A.coeff 0=1) (b0 : B.coeff 0=1)
    (left : ∀ i, LeftSet a (A.coeff i)) (right : ∀ i, Rep a (B.coeff i)) :
    ∃ L : ℕ → Letter, L 0=origin ∧ (∀ i, Legal (L i)) ∧
      (∀ i, A.coeff i=WeightA a (L i)) ∧ (∀ i, B.coeff i=WeightB a (L i)) ∧
      ∃ N, ∀ i≥N, L i=zeroL := by
  let N := A.natDegree+B.natDegree+1
  have H (i : ℕ) : ∃ z : Letter, (i=0 → z=origin) ∧ Legal z ∧
      A.coeff i=WeightA a z ∧ B.coeff i=WeightB a z ∧ (N≤i → z=zeroL) := by
    by_cases iz : i=0
    · subst i
      exact ⟨origin, fun _ => rfl, by simp [Legal,origin], by simp [a0,WeightA,origin],
        by simp [b0,WeightB,origin], by dsimp [N];omega⟩
    by_cases hn : N≤i
    · have ha := coeff_eq_zero_of_natDegree_lt (p:=A) (n:=i) (by dsimp [N] at hn;omega)
      have hb := coeff_eq_zero_of_natDegree_lt (p:=B) (n:=i) (by dsimp [N] at hn;omega)
      exact ⟨zeroL, fun w => (iz w).elim, by simp [Legal,zeroL],
        by simp [ha,WeightA,zeroL], by simp [hb,WeightB,zeroL], fun _ => rfl⟩
    obtain ⟨z,h,e,f⟩ := pick_symbol (left i) (right i)
    exact ⟨z,fun w => (iz w).elim,h,e,f,fun w => (hn w).elim⟩
  choose L h using H
  exact ⟨L,(h 0).1 rfl,fun i => (h i).2.1,fun i => (h i).2.2.1,fun i => (h i).2.2.2.1,
    N,fun i => (h i).2.2.2.2⟩

theorem extract_book (pos : 0<a) (lt : a<1) (rel : Cubic t a) (ind : Independent3 a)
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ i, LeftSet a (A.coeff i)) (use : ∃ i,A.coeff i=a) :
    ∃ tr : Book t, (∀ i, A.coeff i=WeightA a (tr.L i)) ∧ (∀ i, B.coeff i=WeightB a (tr.L i)) := by
  classical
  obtain ⟨L,st,law,la,lb,N,fin⟩ := pick_symbols a0 b0 left
    (normalized_rep (k:=t.k) (m:=t.m) (l:=t.l) rel a0 bits left)
  have leg (i : ℕ) (h : 0<i) : Rule (L i) := unit_rule pos lt ind (law i)
    (by rw [←lb];exact hb _) (by rw [←lb,←la];exact real_ends a0 b0 ha hb bits h)
  obtain ⟨U,u⟩ := realize (fun i => (L i).u) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨V,v⟩ := realize (fun i => (L i).v) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨P,w⟩ := realize (fun i => (L i).w) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨Q,q⟩ := realize (fun i => (L i).q) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨R,r⟩ := realize (fun i => (L i).r) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨D',d⟩ := realize (fun i => D t (L i)) (N:=N) (by intro i h; simp [fin i h,D,zeroL])
  obtain ⟨T',e⟩ := realize (fun i => T t (L i)) (N:=N) (by intro i h; simp [fin i h,T,zeroL])
  obtain ⟨uq,ur⟩ := productEntries rel ind bits la lb u v w q r d e
  have u0 : U.coeff 0 = 1 := by rw [u,st]; rfl
  have d0 : D'.coeff 0 = 1 := by simp [d,st,D,origin]
  have t0 : T'.coeff 0 = 0 := by simp [e,st,T,origin]
  have ex : ∃ i, V.coeff i ≠ 0 := by
    obtain ⟨i,x⟩ := use
    refine ⟨i,?_⟩
    rw [v]
    rw [la,WeightA] at x
    rcases law i with ⟨hu,hv⟩|⟨hu,hv⟩|⟨_,hv⟩
    · simp [hu,hv] at x
      exact (pos.ne x).elim
    · simp [hu,hv] at x
      exact (lt.ne' x).elim
    · rw [hv];decide
  let p := Nat.find ex
  have nz : V.coeff p ≠ 0 := Nat.find_spec ex
  have hp : 0 < p := by
    by_contra h
    apply nz
    rw [show p = 0 by omega,v,st]; rfl
  have quiet : Low V p := fun i hi => by
    by_contra h
    exact (Nat.not_le_of_lt hi) (Nat.find_min' ex h)
  have pv : (L p).v = 1 ∧ (L p).u = 0 := by
    rw [v] at nz
    have := law p
    unfold Legal at this
    omega
  obtain ⟨lq,eq⟩ := transmit u0 uq quiet (s:=0) (fun i hi => by omega)
  obtain ⟨lr,er⟩ := transmit u0 ur quiet (s:=0) (fun i hi => by omega)
  have low : Low T' p := by
    intro i hi
    rw [e,T,← q,← r, lq i hi, lr i hi, mul_zero,add_zero]
  rw [Nat.add_zero,q,d0,mul_one,v,pv.1] at eq
  rw [Nat.add_zero,r,t0,mul_zero] at er
  have hh : 0 ≤ WeightB a (L p) := (lb p) ▸ hb p
  have hj : WeightB a (L p) ≤ 1 := by
    rw [← lb]
    exact (le_add_of_nonneg_left (ha p)).trans (real_ends a0 b0 ha hb bits hp)
  have first := startingLetter a (L p) pos lt hh hj pv.2 pv.1 eq er
  exact ⟨⟨p,hp,⟨U,V,Q,R,D',T',u0,d0,uq,ur⟩,L,st,first,leg,quiet,low,u,v,q,r,d,e⟩,la,lb⟩

end Green28R40
