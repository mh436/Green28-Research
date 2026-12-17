import Final41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem pos_A (u : Input a A B) {i : ℕ}
    (hi : (u.b.L i).u=1 ∨ (u.b.L i).v=1) : 0<WeightA a (u.b.L i) := by
  obtain ⟨x,y⟩ := uv u.b i
  unfold WeightA
  rcases x with x|x <;> rcases y with y|y <;> rw [x,y] at hi ⊢ <;>
    push_cast <;> first | linarith [u.pos] | omega

theorem touch_zero (v : Live u) (d : Deviation u.b) {i l : ℕ}
    (hi : 0<i) (hl : 0<l) (e : i+l=d.j)
    (hit : (u.b.L i).u=1 ∨ (u.b.L i).v=1) :
    (u.b.L l).w=0 ∧ (u.b.L l).q=0 ∧ (u.b.L l).r=0 := by
  have h1 : 0<d.j := by omega
  have e1 : pair a u.b (0,d.j) = 1-a := by
    simp [pair,u.b.start,origin,WeightA,WeightB,d.wj,d.qj,d.rj]
  have e2 : pair a u.b (d.j,0) = a := by
    have u0 := (u.b.legal _ h1).occupied (.inr (by rw [d.qj];decide))
    simp [pair,u.b.start,origin,WeightA,WeightB,d.vj,u0]
  let S : Finset (ℕ×ℕ) := {(0,d.j),(d.j,0),(i,l)}
  have sub : S⊆antidiagonal d.j := by
    intro z h
    simp only [S,mem_insert,mem_singleton] at h
    rcases h with rfl|rfl|rfl <;> rw [mem_antidiagonal] <;> dsimp <;> omega
  have le := sum_le_sum_of_subset_of_nonneg (f:=pair a u.b) sub (fun z _ _ => v.nn z)
  have n : (0,d.j)∉({(d.j,0),(i,l)}:Finset (ℕ×ℕ)) := by
    simp only [mem_insert,mem_singleton,Prod.mk.injEq];omega
  have m : (d.j,0)∉({(i,l)}:Finset (ℕ×ℕ)) := by
    simp only [mem_singleton,Prod.mk.injEq];omega
  have top : mass a u.b d.j≤1 := by rcases v.row d.j with z|z <;> simp [z]
  have h : (∑ z∈S,pair a u.b z)≤1 := le.trans top
  rw [show S={(0,d.j),(d.j,0),(i,l)} from rfl,sum_insert n,sum_insert m,sum_singleton,e1,e2] at h
  have z : WeightB a (u.b.L l)=0 := by
    by_contra ne
    have p : 0<pair a u.b (i,l) := mul_pos (pos_A u hit) (lt_of_le_of_ne (v.lo l) (Ne.symm ne))
    linarith only [h,p]
  have eq : WeightB a (u.b.L l)=WeightB a zeroL := by rw [z];simp [WeightB,zeroL]
  obtain ⟨q,r,w⟩ := coordinate_unique u.ind eq
  exact ⟨w,q,r⟩

theorem before_v {b : Book t} {i : ℕ} (e : (b.L i).v=1) : b.p≤i := by
  by_contra h
  rw [←b.v,b.quiet i (by omega)] at e
  contradiction

theorem between (v : Live u) (d : Deviation u.b) {i l : ℕ}
    (e : i+l=u.b.p+d.j) (x : (u.b.L i).v=1) (np : i≠u.b.p) (nj : i≠d.j) :
    (u.b.L l).r=0 ∧ (u.b.L l).q=0 := by
  have p := before_v x
  have h := d.hi
  by_cases hi : d.j<i
  · obtain ⟨r,q,_⟩ := before_p u.b (show l<u.b.p by omega)
    exact ⟨r,q⟩
  by_cases lt : i<2*u.b.p
  · obtain ⟨y,hy,rfl⟩ : ∃ y, y<u.b.p ∧ i=y+u.b.p := ⟨i-u.b.p,by omega,by omega⟩
    have m := (d.matches hy (by omega)).1
    have z := touch_zero v d (i:=y) (l:=l) (by omega) (by omega) (by omega)
      (.inl (m.symm.trans x))
    exact ⟨z.2.2,z.2.1⟩
  obtain ⟨y,hy,rfl⟩ : ∃ y, y<u.b.p ∧ l=y+u.b.p := ⟨l-u.b.p,by omega,by omega⟩
  have z := touch_zero v d (i:=i) (l:=y) (by omega) (by omega) (by omega) (.inr x)
  obtain ⟨_,r,q,_⟩ := d.matches hy (by omega)
  exact ⟨r,q.trans z.1⟩

structure Front (b : Book t) (n : ℕ) : Prop where
  pos : 0<(b.L n).r
  off : ∀ i l, i+l=n → (b.L i).v=1 → (b.L l).r=0
  paid : (b.b.U*b.b.R).coeff n=(b.L n).r

theorem front2 (b : Book t) : Front b (2*b.p) := by
  have r := b.second.2
  refine ⟨by omega,?_,?_⟩
  · intro i l e x
    have := before_v x
    have := b.hp
    exact (b.r l).symm.trans (b.second.1 l (by omega))
  have h : Low b.b.U 0 := fun _ e => (Nat.not_lt_zero _ e).elim
  have z := (firstProduct h b.second.1).2
  rw [zero_add,b.b.u,one_mul,b.r] at z
  exact z

theorem frontj (v : Live u) (d : Deviation u.b) : Front u.b (u.b.p+d.j) := by
  have lo := d.lo
  refine ⟨by rw [d.hit];decide,?_,?_⟩
  · intro i l e x
    by_cases p : i=u.b.p
    · rw [show l=d.j by omega,d.rj]
    by_cases j : i=d.j
    · rw [show l=u.b.p by omega,u.b.first];rfl
    exact (between v d e x p j).1
  let S : Finset (ℕ×ℕ) := {(u.b.p,d.j),(d.j,u.b.p)}
  have sub : S⊆antidiagonal (u.b.p+d.j) := by
    intro z h
    simp only [S,mem_insert,mem_singleton] at h
    rcases h with rfl|rfl
    · exact mem_antidiagonal.mpr rfl
    exact mem_antidiagonal.mpr (Nat.add_comm _ _)
  rw [u.b.b.r,coeff_mul,d.hit,←sum_subset sub]
  · have n : (u.b.p,d.j)∉({(d.j,u.b.p)}:Finset (ℕ×ℕ)) := by
      simp only [mem_singleton,Prod.mk.injEq];omega
    simp only [S,sum_insert n,sum_singleton,u.b.v,u.b.tail,T,u.b.first,touch,d.qj,d.vj,d.rj]
    ring
  rintro ⟨i,l⟩ h n
  have e : i+l=u.b.p+d.j := mem_antidiagonal.mp h
  simp only [S,mem_insert,mem_singleton,Prod.mk.injEq] at n
  simp only [u.b.v,u.b.tail,T]
  rcases (uv u.b i).2 with x|x
  · rw [x,zero_mul]
  obtain ⟨r,q⟩ := between v d e x (by omega) (by omega)
  rw [r,q,mul_zero,add_zero,mul_zero]

end Green28R42
