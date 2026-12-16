import Spacing38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

variable {a : ℝ} {A B : Poly}

/-- R34's first deviation now requires a right unit strictly inside
    the residual gap, as well as two left units. -/
theorem forced04 (rel : Cubic row04 a) (c : Fits row04 a A B) :
    ∃ p n : ℕ, 6 ≤ p ∧ p < n ∧ n+2 ≤ 2*p ∧
      (∀ j < p, A.coeff j = 0 ∨ A.coeff j = 1) ∧
      A.coeff p = a ∧ B.coeff p = 1-a ∧ A.coeff n = a ∧ B.coeff n = 1-a ∧
      B.coeff (n+p) = 2*a^2-1 ∧
      (∃ u v, 0 < u ∧ u < v ∧ v < p ∧ A.coeff u = 1 ∧ A.coeff v = 1) ∧
      ∃ i j s y, 0<i ∧ i<p ∧ i+j=n+p ∧ A.coeff i=1 ∧ B.coeff j=1-a ∧
        n≤s ∧ 0<y ∧ s+y=i+p ∧ A.coeff s=a ∧ B.coeff y=1 ∧
        n+y<2*p ∧ (A.coeff (i+p)=0 ∨ A.coeff (i+p)=1) := by
  have ind := independent_of_check (t:=row04) (by rfl) rel
  obtain ⟨tr,la,lb⟩ := c.trace rel ind
  obtain ⟨n,gt,bd,_,_,lo,jn,dn⟩ := tr.next_joint local_laws.1
  have two := tr.doubleMass (.inl rfl) gt bd lo jn
  have early := tr.early_two (.inl rfl) c ind la lb gt bd lo jn dn
  have jp := jn
  simp only [joint,Bool.and_eq_true,beq_iff_eq] at jp
  have ap : A.coeff tr.p=a := by simp [la,tr.first,touch,WeightA]
  have bp : B.coeff tr.p=1-a := by simp [lb,tr.first,touch,WeightB]
  have an : A.coeff n=a := by simp [la,WeightA,jp.1.1.1.1,jp.1.1.1.2]
  have bn : B.coeff n=1-a := by simp [lb,WeightB,jp.1.1.2,jp.1.2,jp.2]
  have one := one_after tr rel c la lb n (by rw [tr.v,jp.1.1.1.2])
  obtain ⟨i,j,eq,ui,qj,miss⟩ := lost_slot tr two one
  obtain ⟨pi,ip,ai⟩ := tr.slot_before (.inl rfl) c ind la lb lo an bn dn eq
    (by rw [ui,qj];decide)
  obtain ⟨s,y,ns,py,sy,as1,wy⟩ := gap_witness tr c la lb lo ip ui ai miss
  have gap : n+y<2*tr.p := by omega
  have six : 6≤tr.p := by
    obtain ⟨u,v,pu,uv,vp,au,av⟩ := early
    exact spacing c gt ap bp an bn pu uv vp au av py gap wy
  have bit (x : ℕ) (hx : tr.b.V.coeff x=0) : A.coeff x=0 ∨ A.coeff x=1 := by
    by_cases pos : x=0
    · exact .inr (pos ▸ c.a0)
    rw [la]
    rw [tr.v] at hx
    exact ((vFlag a row04 (tr.L x) (tr.legal x (Nat.pos_of_ne_zero pos))).resolve_right
      (fun h => zero_ne_one (hx.symm.trans h.1))).2
  refine ⟨tr.p,n,six,gt,by omega,fun x hx => bit x (tr.quiet x hx),ap,bp,an,bn,?_,early,
    i,j,s,y,pi,ip,eq,ai,?_,ns,py,sy,as1,wy,gap,bit _ miss⟩
  · simp only [doubled,Bool.and_eq_true,beq_iff_eq] at dn
    simp [lb,WeightB,dn.1.1,dn.1.2,dn.2]
    ring
  · rw [tr.q] at qj
    have law := tr.legal j (by omega)
    rw [lb,WeightB]
    generalize tr.L j = l at law qj ⊢
    simp only [alphabet,List.mem_cons,List.not_mem_nil,or_false] at law
    rcases law with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      norm_num [row04,zeroL,touch] at qj ⊢

end Green28R38
