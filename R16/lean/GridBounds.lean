import OccupiedGrid

noncomputable section
open Polynomial Green28 Green28R06

namespace Green28R16

private theorem eq_of_rank_eq {r c s} (G : Grid r c s) {i j k l : Nat}
    (hi : i<r) (hj : j<c) (hk : k<r) (hl : l<c)
    (h : G.rank (G.x i+G.y j)=G.rank (G.x k+G.y l)) : G.x i+G.y j=G.x k+G.y l := by
  rcases lt_trichotomy (G.x i+G.y j) (G.x k+G.y l) with a|a|a
  · exact ((G.strict hi hj hk hl a).ne h).elim
  · exact a
  · exact ((G.strict hk hl hi hj a).ne h.symm).elim

/-- Unit pairs plus the number of distinct sums on any chosen fractional chain fit in the output. -/
theorem Grid.unit_chain_bound {r c s} (G : Grid r c s) (U V : Finset Nat) (D : Finset (Nat×Nat))
    (au : ∀ i∈U, i<r ∧ G.a i=1) (bv : ∀ j∈V, j<c ∧ G.b j=1)
    (hd : ∀ t∈D, t.1<r ∧ t.2<c ∧ (G.a t.1≠1 ∨ G.b t.2≠1))
    (distinct : Set.InjOn (fun t : Nat×Nat => G.x t.1+G.y t.2) (D : Set (Nat×Nat))) :
    U.card*V.card+D.card≤s := by
  classical
  let C := U ×ˢ V
  have dis : Disjoint C D := by
    apply Finset.disjoint_left.mpr
    rintro ⟨i,j⟩ h1 h2
    obtain ⟨a,b⟩ := Finset.mem_product.mp h1
    exact (hd _ h2).2.2.elim (fun e=>e (au _ a).2) (fun e=>e (bv _ b).2)
  let total := C∪D
  have valid (t : Nat×Nat) (ht : t∈total) : t.1<r ∧ t.2<c := by
    rcases Finset.mem_union.mp ht with a|a
    · obtain ⟨i,j⟩ := Finset.mem_product.mp a
      exact ⟨(au _ i).1,(bv _ j).1⟩
    · exact ⟨(hd _ a).1,(hd _ a).2.1⟩
  have inj (t w : Nat×Nat) (ht : t∈C) (hw : w∈total)
       (h : G.x w.1+G.y w.2=G.x t.1+G.y t.2) : w=t := by
    obtain ⟨a,b⟩ := Finset.mem_product.mp ht
    have v := valid w hw
    obtain ⟨e,f⟩ := G.unique (au _ a).1 (bv _ b).1 v.1 v.2 (au _ a).2 (bv _ b).2 h
    exact Prod.ext e f
  have card := Finset.card_le_card_of_injOn (s:=total) (t:=Finset.range s)
    (fun t=>G.rank (G.x t.1+G.y t.2))
    (fun t ht=>Finset.mem_range.mpr (G.bound (valid t ht).1 (valid t ht).2)) (by
      intro t ht w hw e
      have sum := eq_of_rank_eq G (valid t ht).1 (valid t ht).2 (valid w hw).1 (valid w hw).2 e
      rcases Finset.mem_union.mp ht with tU|tD
      · exact (inj t w tU hw sum.symm).symm
      rcases Finset.mem_union.mp hw with wU|wD
      · exact inj w t wU ht sum
      exact distinct tD wD sum)
  simpa only [total,C,Finset.card_union_of_disjoint dis,Finset.card_product,Finset.card_range] using card

/-- Equality of the first nonunit support exponents follows from saturation, in both axes. -/
theorem Grid.first_contact {r c s} (G : Grid r c s) {i j : Nat} (hi : i<r) (hj : j<c)
    (ai : G.a i≠1) (bj : G.b j≠1)
    (beforeA : ∀ t, t<i → G.a t=1) (beforeB : ∀ t, t<j → G.b t=1) : G.x i=G.y j := by
  have hr := G.minRows
  have hc := G.minCols
  by_contra neq
  rcases lt_or_gt_of_ne neq with lo|lo
  · obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate hi (show 0<c by omega) (Or.inl ai)
    rw [G.yZero,Nat.add_zero] at e
    have jmore : l<j := by
      by_contra! bad
      rcases Nat.eq_or_lt_of_le bad with eq|lt
      · subst l; omega
      have := G.yStrict lt hl
      omega
    have imore : k<i := by
      by_contra! bad
      have := G.xStrict (by omega : i<k) hk
      omega
    have := G.unique hk hl hi (show 0<c by omega) (beforeA _ imore) (beforeB _ jmore)
      (show G.x i+G.y 0=G.x k+G.y l by rw [G.yZero,Nat.add_zero,e])
    exact ki this.1.symm
  · obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (show 0<r by omega) hj (Or.inr bj)
    rw [G.xZero,Nat.zero_add] at e
    have imore : k<i := by
      by_contra! bad
      rcases Nat.eq_or_lt_of_le bad with eq|lt
      · subst k; omega
      have := G.xStrict lt hk
      omega
    have jmore : l<j := by
      have : l≠j := by
        intro eq
        subst l
        have := G.xStrict (show 0<k by omega) hk
        rw [G.xZero] at this
        omega
      by_contra! bad
      have := G.yStrict (by omega : j<l) hl
      omega
    have := G.unique hk hl (show 0<r by omega) hj (beforeA _ imore) (beforeB _ jmore)
      (show G.x 0+G.y j=G.x k+G.y l by rw [G.xZero,Nat.zero_add,e])
    exact ki this.1.symm

end Green28R16
