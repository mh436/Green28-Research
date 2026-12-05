import EqualityRules

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case04x04K16

theorem h1 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.a 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 3=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h6 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.b 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.bFrac
  have lo := G.bZero
  have hi : G.b 3=1 := G.bLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h13 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h15 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h17 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h20 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h21 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h22 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h25 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h27 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h29 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h32 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h39 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h44 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h46 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h49 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h50 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h51 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h53 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h56 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h58 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h62 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h63 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h68 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h70 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h74 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h77 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h78 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h82 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=2 ∧ l=0) ∨ (k=3 ∧ l=0) by omega) with h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm

theorem h89 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=2 ∧ l=0) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h90 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=2 ∧ l=0) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h91 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h92 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h97 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h98 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h99 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=1 ∧ l=3) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h106 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=3) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=3) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=2 ∧ l=2) ∨ (k=2 ∧ l=3) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e

theorem h111 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2
  have equal := G.first_contact (i:=1) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v2 equal'

theorem h113 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have equal := G.first_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v3 equal'

theorem h118 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 3=1 := G.bLast
    rw [show t=3 by omega]; assumption)
  exact v2 equal

theorem h122 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h125 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h126 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h130 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h134 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h136 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h138 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h139 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h142 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h143 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h144 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h147 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h148 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h154 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h13 G cap w0 v0 v1

theorem h155 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h15 G cap w0 w1 v0

theorem h156 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h17 G cap w0 w1 v0

theorem h158 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h20 G cap v0 w0 v1

theorem h159 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h21 G cap w0 v0 v1

theorem h160 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h22 G cap v0 w0 v1

theorem h162 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h25 G cap w0 v0 v1

theorem h163 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h27 G cap w0 w1 v0

theorem h164 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h29 G cap w0 w1 v0

theorem h166 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h32 G cap w0 w1 v0

theorem h172 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h39 G cap w0 w1 v0

theorem h174 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h44 G cap v0 w0 v1

theorem h175 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h46 G cap v0 w0 v1

theorem h178 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h51 G cap v0 w0 v1

theorem h179 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h53 G cap v0 w0 v1

theorem h180 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h56 G cap w0 w1 v0

theorem h181 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h58 G cap w0 w1 v0

theorem h184 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h62 G cap w0 v0 v1

theorem h185 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h63 G cap v0 w0 v1

theorem h189 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h68 G cap w0 w1 v0

theorem h190 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h70 G cap w0 w1 v0

theorem h193 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h74 G cap w0 v0 v1

theorem h196 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h77 G cap v0 w0 v1

theorem h197 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h78 G cap w0 v0 v1

theorem h198 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 1 = G.x 3 + G.y 0)) := fun a => h166 G cap a
  exact h82 G cap v0 v1 v2 w0

theorem h201 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h155 G cap a
  have w1 : (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) := fun a => h180 G cap a
  exact h89 G cap v0 v1 w0 v2 w1

theorem h202 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h155 G cap a
  have w1 : (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) := fun a => h180 G cap a
  exact h90 G cap v0 v1 w0 v2 w1

theorem h203 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h156 G cap a
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) := fun a => h181 G cap a
  exact h91 G cap v0 w0 v1 v2 w1 v3

theorem h204 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h156 G cap a
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) := fun a => h181 G cap a
  exact h92 G cap v0 w0 v1 v2 w1 v3

theorem h207 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h163 G cap a
  have w1 : (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) := fun a => h189 G cap a
  exact h97 G cap v0 v1 w0 v2 v3 w1

theorem h208 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h163 G cap a
  have w1 : (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) := fun a => h189 G cap a
  exact h98 G cap v0 v1 w0 v2 v3 w1

theorem h209 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h164 G cap a
  have w1 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) := fun a => h190 G cap a
  exact h99 G cap v0 w0 v1 w1 v2

theorem h212 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) := fun a => h172 G cap a
  exact h106 G cap v0 v1 w0 v2 v3 v4 v5

theorem h214 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) := fun a => h172 G cap a
  exact h136 G cap w0 v0 v1

theorem h216 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h156 G cap a
  exact h147 G cap w0 v0 v1 v2

theorem h217 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (¬ (G.b 2 = 1)) := fun a => h197 G cap a v1
  have w1 : (¬ (G.b 1 = 1)) := fun a => h193 G cap a v0
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h122 G cap v0 a
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h216 G cap v1 v0 a
  have w4 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h202 G cap w1 w3 a)
  have w5 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h139 G cap a w4
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h144 G cap w3 w4 a
  have w7 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h204 G cap w0 w5 a w2)
  have w8 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h148 G cap w6 w7 a
  have w9 : (G.x 1 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h142 G cap a v1 w7)
  have w10 : (G.a 1 = 1) := Classical.byContradiction (fun a => h111 G cap a w1 w8)
  exact h185 G cap w10 w9

theorem h218 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0
  have w0 : (¬ (G.a 2 = 1)) := fun a => h196 G cap a v0
  have w1 : (¬ (G.b 2 = 1)) := fun a => h197 G cap a v0
  have w2 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h125 G cap v0 a
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h214 G cap v0 a
  have w4 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h217 G cap a v0
  have w5 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h209 G cap w0 a w4)
  have w6 : (¬ (G.a 1 = 1)) := fun a => h179 G cap a w5
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h143 G cap w4 a w5
  have w8 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h142 G cap w7 v0 a
  have w9 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h207 G cap w0 w3 w8 a)
  have w10 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h134 G cap a w9
  have w11 : (G.x 1 + G.y 2 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h204 G cap w1 a w8 w10)
  have w12 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h130 G cap w11 a
  have w13 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h139 G cap w11 a
  have w14 : (G.b 1 = 1) := Classical.byContradiction (fun a => h212 G cap a w12 w10 w7 w4 w2)
  have w15 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h201 G cap w6 a w13)
  have w16 : (G.x 0 + G.y 2 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h113 G cap w6 w1 w14 a)
  exact h138 G cap w15 w16

theorem h219 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h218 G cap a
  have w1 : (¬ (G.a 2 = 1)) := fun a => h175 G cap a v0
  have w2 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h139 G cap v0 a
  have w3 : (G.b 2 = 1) := Classical.byContradiction (fun a => h118 G cap w1 a w0)
  have w4 : (¬ (G.b 1 = 1)) := fun a => h6 G cap a w3
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h154 G cap w3 a
  exact h202 G cap w4 w5 w2

theorem h220 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h219 G cap a
  have w1 : (G.b 2 = 1) := Classical.byContradiction (fun a => h204 G cap a w0 v0 v1)
  have w2 : (G.a 1 = 1) := Classical.byContradiction (fun a => h203 G cap a w0 v0 v1)
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h162 G cap w1 a
  have w4 : (¬ (G.a 2 = 1)) := fun a => h5 G cap w2 a
  have w5 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h178 G cap w2 a
  exact h207 G cap w4 w3 v0 w5

theorem h221 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (¬ (G.b 1 = 1)) := fun a => h6 G cap a v0
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h159 G cap v0 a
  have w2 : (¬ (G.a 1 = 1)) := fun a => h49 G cap a v0 v1
  have w3 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h111 G cap w2 w0 a)
  exact h148 G cap w1 v1 w3

theorem h222 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h218 G cap a
  have w1 : (¬ (G.b 2 = 1)) := fun a => h221 G cap a v0
  have w2 : (G.a 2 = 1) := Classical.byContradiction (fun a => h118 G cap a w1 w0)
  have w3 : (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) := fun a => h158 G cap w2 a
  have w4 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h160 G cap w2 a
  have w5 : (¬ (G.b 1 = 1)) := fun a => h50 G cap w2 a v0
  have w6 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h198 G cap w5 a w3)
  exact h148 G cap w4 v0 w6

theorem h223 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h222 G cap a
  exact h220 G cap w0 v0

theorem h224 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 1 = 1) → False := by
  intro v0
  have w0 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h223 G cap a)
  exact h184 G cap v0 w0

theorem h226 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h223 G cap a)
  exact h134 G cap w0 v0

theorem h227 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h226 G cap a
  have w1 : (¬ (G.b 1 = 1)) := fun a => h224 G cap a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h222 G cap a
  exact h208 G cap w1 v0 w2 w0

theorem h228 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.b 2 = 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h227 G cap a)
  exact h162 G cap v0 w0

theorem h229 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h227 G cap a)
  exact h126 G cap w0 v0

theorem h231 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  have w0 : (¬ (G.b 2 = 1)) := fun a => h228 G cap a
  have w1 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h218 G cap a
  exact h118 G cap v0 w0 w1

theorem h233 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h229 G cap a
  have w1 : (¬ (G.b 1 = 1)) := fun a => h224 G cap a
  exact h202 G cap w1 w0 v0

theorem h238 {s : Nat} (G : Grid 4 4 s) (cap : s≤16) :
    False := by
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h231 G cap a)
  have w1 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h233 G cap a)
  exact h174 G cap w0 w1

theorem closed {s : Nat} (G : Grid 4 4 s) (cap : s≤16) : False := h238 G cap

end Green28R16.Case04x04K16

