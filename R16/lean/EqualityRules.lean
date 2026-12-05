import GridBounds

noncomputable section
namespace Green28R16

theorem Grid.cross {r c s} (G : Grid r c s) {i j k l}
    (hi : i<r) (hj : j<c) (hk : k<r) (hl : l<c) (ne : k≠i)
    (eq : G.x k+G.y l=G.x i+G.y j) : (k<i ∧ j<l) ∨ (i<k ∧ l<j) := by
  rcases lt_or_gt_of_ne ne with e|e
  · refine Or.inl ⟨e,?_⟩
    have x := G.xStrict e hi
    by_contra! bad
    rcases lt_or_eq_of_le bad with h|h
    · have := G.yStrict h hj
      omega
    · subst l; omega
  · refine Or.inr ⟨e,?_⟩
    have x := G.xStrict e hk
    by_contra! bad
    rcases lt_or_eq_of_le bad with h|h
    · have := G.yStrict h hl
      omega
    · subst l; omega

/-- The last fractional pair has the same distance from either top, before imposing a support cap. -/
theorem Grid.last_contact {r c s} (G : Grid r c s) {i j} (hi : i<r) (hj : j<c)
    (ai : G.a i≠1) (bj : G.b j≠1) (afterA : ∀ t, i<t → t<r → G.a t=1)
    (afterB : ∀ t, j<t → t<c → G.b t=1) :
    G.x i+G.y (c-1)=G.x (r-1)+G.y j := by
  have hr := G.minRows
  have hc := G.minCols
  have ir : r-1<r := by omega
  have jc : c-1<c := by omega
  by_contra neq
  rcases lt_or_gt_of_ne neq with lo|lo
  · obtain ⟨k,l,hk,hl,ne,e⟩ := G.mate ir hj (Or.inr bj)
    rcases G.cross ir hj hk hl ne e with ⟨_,jl⟩|⟨im,_⟩
    · have y : G.y l≤G.y (c-1) := by
        rcases lt_or_eq_of_le (show l≤c-1 by omega) with a|a
        · exact (G.yStrict a jc).le
        · rw [a]
      have ik : i<k := by
        by_contra! h
        rcases lt_or_eq_of_le h with a|a
        · have := G.xStrict a hi
          omega
        · subst k; omega
      have := G.unique hk hl ir hj (afterA _ ik hk) (afterB _ jl hl) e.symm
      exact ne this.1.symm
    · omega
  · obtain ⟨k,l,hk,hl,ne,e⟩ := G.mate hi jc (Or.inl ai)
    rcases G.cross hi jc hk hl ne e with ⟨_,jm⟩|⟨ik,_⟩
    · omega
    · have x : G.x k≤G.x (r-1) := by
        rcases lt_or_eq_of_le (show k≤r-1 by omega) with a|a
        · exact (G.xStrict a ir).le
        · rw [a]
      have jl : j<l := by
        by_contra! h
        rcases lt_or_eq_of_le h with a|a
        · have := G.yStrict a hj
          omega
        · subst l; omega
      have := G.unique hk hl hi jc (afterA _ ik hk) (afterB _ jl hl) e.symm
      exact ne this.1.symm

theorem Grid.rank_above {r c s} (G : Grid r c s) {i j k l} (ik : i≤k) (jl : j≤l)
    (hk : k<r) (hl : l<c) :
    G.rank (G.x i+G.y j)+(k-i)+(l-j)≤G.rank (G.x k+G.y l) := by
  induction k,ik using Nat.le_induction with
  | base =>
    induction l,jl using Nat.le_induction with
    | base => simp
    | succ t jt ih =>
      have := ih (by omega)
      have := G.strict hk (show t<c by omega) hk hl
        (Nat.add_lt_add_left (G.yStrict (Nat.lt_succ_self _) hl) _)
      omega
  | succ t it ih =>
    have := ih (by omega)
    have := G.strict (show t<r by omega) hl hk hl
      (Nat.add_lt_add_right (G.xStrict (Nat.lt_succ_self _) hk) _)
    omega

theorem Grid.rank_window {r c s} (G : Grid r c s) {i j} (hi : i<r) (hj : j<c) :
    i+j≤G.rank (G.x i+G.y j) ∧ G.rank (G.x i+G.y j)+r+c≤s+1+i+j := by
  have a := G.rank_above (i:=i) (j:=j) (k:=r-1) (l:=c-1) (by omega) (by omega) (by omega) (by omega)
  have b := G.bound (show r-1<r by omega) (show c-1<c by omega)
  exact ⟨G.chain hi hj,by omega⟩

/-- Distinct ranks for every unordered pair of a listed family require room for every cell. -/
theorem Grid.packing {r c s} (G : Grid r c s) (L : List (Nat×Nat))
    (bounds : ∀ z∈L, z.1<r ∧ z.2<c)
    (pairs : L.Pairwise (fun p q=>G.x p.1+G.y p.2≠G.x q.1+G.y q.2)) : L.length≤s := by
  classical
  let f := fun z : Nat×Nat=>G.rank (G.x z.1+G.y z.2)
  have nd : (L.map f).Nodup := by
    change (L.map f).Pairwise (· ≠ ·)
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ pairs
    intro a b ha hb h e
    have A := bounds a ha
    have B := bounds b hb
    rcases lt_or_gt_of_ne h with t|t
    · exact (G.strict A.1 A.2 B.1 B.2 t).ne e
    · exact (G.strict B.1 B.2 A.1 A.2 t).ne e.symm
  have sub : (L.map f).toFinset⊆Finset.range s := by
    intro z hz
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hz)
    exact Finset.mem_range.mpr (G.bound (bounds a ha).1 (bounds a ha).2)
  simpa only [List.toFinset_card_of_nodup nd,List.length_map,Finset.card_range]
    using Finset.card_le_card sub

end Green28R16
