import RankRules

namespace Green28R16

/-- Both off-diagonal unit corners give two extra classes beyond a full monotone chain. -/
theorem Grid.two_extra {r c s} (G : Grid r c s) : r+c+1≤s := by
  classical
  have hr := G.minRows
  have hc := G.minCols
  let cell (t : Nat) : Nat×Nat :=
    if t<r-1 then (t,1) else if t<r+c-1 then (r-1,t-(r-1)) else if t=r+c-1 then (0,0) else (0,c-1)
  have bounds {t} (ht : t<r+c+1) : (cell t).1<r ∧ (cell t).2<c := by
    simp only [cell]
    split_ifs <;> simp only [Prod.fst,Prod.snd] <;> constructor <;> omega
  have distinct {t w} (ht : t<r+c+1) (hw : w<r+c+1) (h : cell t=cell w) : t=w := by
    have a := congrArg Prod.fst h
    have b := congrArg Prod.snd h
    simp only [cell] at a b
    split_ifs at a b <;> simp only [Prod.fst,Prod.snd] at * <;> omega
  have form {t} (_ht : t<r+c+1) :
      (G.a (cell t).1=1 ∧ G.b (cell t).2=1) ∨
      ((cell t).1<r-1 ∧ (cell t).2=1) ∨ ((cell t).1=r-1 ∧ 0<(cell t).2) := by
    by_cases e : t<r-1
    · exact Or.inr (Or.inl (by simpa only [cell,if_pos e] using And.intro e (rfl : (1:Nat)=1)))
    by_cases f : t<r+c-1
    · simp only [cell,if_neg e,if_pos f]
      by_cases z : t-(r-1)=0
      · exact Or.inl ⟨G.aLast,by rw [z]; exact G.bZero⟩
      · exact Or.inr (Or.inr ⟨trivial,by omega⟩)
    by_cases z : t=r+c-1
    · exact Or.inl (by simpa only [cell,if_neg e,if_neg f,if_pos z] using And.intro G.aZero G.bZero)
    · exact Or.inl (by simpa only [cell,if_neg e,if_neg f,if_neg z] using And.intro G.aZero G.bLast)
  have monoX {i k} (hi : i<r) (hk : k<r) (e : G.x i=G.x k) : i=k := by
    rcases lt_trichotomy i k with h|h|h
    · exact ((G.xStrict h hk).ne e).elim
    · exact h
    · exact ((G.xStrict h hi).ne e.symm).elim
  have monoY {i k} (hi : i<c) (hk : k<c) (e : G.y i=G.y k) : i=k := by
    rcases lt_trichotomy i k with h|h|h
    · exact ((G.yStrict h hk).ne e).elim
    · exact h
    · exact ((G.yStrict h hi).ne e.symm).elim
  have mix {a b : Nat×Nat} (x : a.1<r-1 ∧ a.2=1) (y : b.1=r-1 ∧ 0<b.2)
      (hb : b.2<c) : G.x a.1+G.y a.2<G.x b.1+G.y b.2 := by
    have xx := G.xStrict (show a.1<b.1 by omega) (show b.1<r by omega)
    have yy : G.y a.2≤G.y b.2 := by
      rcases lt_or_eq_of_le (show a.2≤b.2 by omega) with lt|eq
      · exact (G.yStrict lt hb).le
      · rw [eq]
    omega
  have pack := Finset.card_le_card_of_injOn (s:=Finset.range (r+c+1)) (t:=Finset.range s)
    (fun t=>G.rank (G.x (cell t).1+G.y (cell t).2)) (by
      intro t ht
      have h := bounds (Finset.mem_range.mp ht)
      exact Finset.mem_range.mpr (G.bound h.1 h.2)) (by
      intro t ht w hw same
      have t0 := Finset.mem_range.mp ht
      have w0 := Finset.mem_range.mp hw
      have T := bounds t0
      have W := bounds w0
      have eq := equal_of_rank G T.1 T.2 W.1 W.2 same
      apply distinct t0 w0
      rcases form t0 with un|tail
      · obtain ⟨i,j⟩ := G.unique T.1 T.2 W.1 W.2 un.1 un.2 eq.symm
        exact Prod.ext i.symm j.symm
      rcases form w0 with un|rest
      · obtain ⟨i,j⟩ := G.unique W.1 W.2 T.1 T.2 un.1 un.2 eq
        exact Prod.ext i j
      rcases tail with a|a <;> rcases rest with b|b
      · have sameY := a.2.trans b.2.symm
        rw [sameY] at eq
        exact Prod.ext (monoX T.1 W.1 (Nat.add_right_cancel eq)) sameY
      · exact ((mix a b W.2).ne eq).elim
      · exact ((mix b a T.2).ne eq.symm).elim
      · have sameX := a.1.trans b.1.symm
        rw [sameX] at eq
        exact Prod.ext sameX (monoY T.2 W.2 (Nat.add_left_cancel eq)))
  simpa only [Finset.card_range] using pack

end Green28R16
