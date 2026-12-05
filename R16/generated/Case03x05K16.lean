import EqualityRules

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case03x05K16

theorem h1 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 1 = 1) → False := by
  intro v0
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 2=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption

theorem h15 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h17 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h19 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h21 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h25 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h28 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h30 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h32 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h39 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h43 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h45 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h48 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h50 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h52 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h56 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h62 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h66 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h70 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=2 ∧ l=0) by omega) with h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm

theorem h72 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=1 ∧ l=1) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h74 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=1 ∧ l=1) ∨ (k=1 ∧ l=2) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm

theorem h79 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h81 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h83 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=3) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h90 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) by omega) with h|h|h|h|h|h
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

theorem h92 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e

theorem h94 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=1 ∧ l=4) by omega) with h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e

theorem h99 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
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

theorem h100 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h103 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h104 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h106 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h107 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h108 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h110 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h111 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h112 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h114 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h116 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h117 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h118 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h119 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h120 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h121 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h122 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h124 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h125 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h130 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h15 G cap w0 v0 v1

theorem h131 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h17 G cap w0 v0 v1

theorem h132 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h19 G cap w0 w1 v0

theorem h133 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h21 G cap w0 v0 v1

theorem h134 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h23 G cap w0 w1 v0

theorem h135 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h25 G cap w0 w1 v0

theorem h137 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h28 G cap w0 w1 v0

theorem h139 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h30 G cap w0 w1 v0

theorem h141 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h32 G cap w0 w1 v0

theorem h147 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h39 G cap w0 w1 v0

theorem h150 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h43 G cap w0 w1 v0

theorem h151 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h45 G cap w0 w1 v0

theorem h152 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h48 G cap w0 w1 v0

theorem h153 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h50 G cap w0 w1 v0

theorem h154 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h52 G cap w0 w1 v0

theorem h156 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h56 G cap w0 v0 v1

theorem h159 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h62 G cap w0 v0 v1

theorem h161 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h66 G cap w0 v0 v1

theorem h162 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) := fun a => h137 G cap a
  exact h70 G cap v0 v1 w0

theorem h163 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h139 G cap a
  exact h72 G cap v0 v1 v2 w0 v3

theorem h164 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) := fun a => h141 G cap a
  exact h74 G cap v0 v1 v2 v3 w0 v4 v5

theorem h166 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h132 G cap a
  have w2 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h152 G cap a
  exact h79 G cap w0 v0 v1 w1 w2

theorem h168 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h134 G cap a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h153 G cap a
  exact h81 G cap w0 v0 w1 w2 v1

theorem h170 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h135 G cap a
  have w2 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h154 G cap a
  exact h83 G cap w0 w1 w2 v0 v1

theorem h173 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) := fun a => h147 G cap a
  exact h90 G cap v0 v1 v2 w0 v3 v4 v5

theorem h174 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) := fun a => h150 G cap a
  exact h92 G cap v0 v1 w0 v2 v3

theorem h175 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) := fun a => h151 G cap a
  exact h94 G cap v0 w0 v1

theorem h178 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h99 G cap w0 v0 v1 v2

theorem h179 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h100 G cap w0 v0 v1 v2

theorem h182 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h135 G cap a
  exact h119 G cap w0 v0 v1 v2 v3

theorem h183 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h120 G cap a v1 v0)
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h104 G cap w0 a
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h182 G cap v2 v0 w0 a
  exact h166 G cap w2 w1

theorem h184 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h110 G cap v1 a
  have w1 : (¬ (G.b 2 = 1)) := fun a => h159 G cap a v1
  have w2 : (¬ (G.b 3 = 1)) := fun a => h161 G cap a v2
  have w3 : (¬ (G.b 1 = 1)) := fun a => h156 G cap a v0
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h162 G cap w3 a)
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h111 G cap a w4
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h121 G cap a w4
  have w7 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h183 G cap a v0 v2
  have w8 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h124 G cap w7 v0 a
  have w9 : (G.x 0 + G.y 3 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h164 G cap w2 w5 a w8 w7 w0)
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h103 G cap w9 a
  have w11 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h107 G cap a w9
  exact h163 G cap w1 w6 w10 w11

theorem h185 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have w0 : (¬ (G.b 2 = 1)) := fun a => h159 G cap a v0
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h117 G cap v0 a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h125 G cap v0 a
  have w3 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h184 G cap a v0 v1
  have w4 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h168 G cap a w3)
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h118 G cap w3 a w4
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h104 G cap w4 a
  have w7 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h166 G cap a w6)
  have w8 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h106 G cap w7 a
  have w9 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h108 G cap a w7
  have w10 : (¬ (G.b 1 = 1)) := fun a => h178 G cap w0 a w8
  exact h173 G cap w10 w9 w5 w3 w1 w2

theorem h186 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h116 G cap v0 a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h185 G cap a v0
  have w2 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h170 G cap a w1)
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h112 G cap w2 a
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h114 G cap w2 a
  have w5 : (G.b 2 = 1) := Classical.byContradiction (fun a => h174 G cap a w3 w1 w0)
  have w6 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h168 G cap a w4)
  have w7 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h130 G cap w5 a
  have w8 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h104 G cap w6 a
  exact h166 G cap w7 w8

theorem h187 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h186 G cap a
  exact h175 G cap v0 w0

theorem h189 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h187 G cap a)
  exact h131 G cap w0 v0

theorem h190 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h187 G cap a)
  exact h133 G cap w0 v0

theorem h193 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h189 G cap a
  exact h166 G cap v0 w0

theorem h194 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h190 G cap a
  exact h168 G cap w0 v0

theorem h195 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.b 2 = 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h193 G cap a)
  exact h130 G cap v0 w0

theorem h199 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h194 G cap a)
  exact h114 G cap v0 w0

theorem h201 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → False := by
  intro v0
  have w0 : (¬ (G.b 2 = 1)) := fun a => h195 G cap a
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h187 G cap a)
  exact h179 G cap w0 w1 v0

theorem h203 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h199 G cap a
  exact h170 G cap w0 v0

theorem h204 {s : Nat} (G : Grid 3 5 s) (cap : s≤16) :
    False := by
  have w0 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h201 G cap a)
  have w1 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h203 G cap a)
  exact h122 G cap w0 w1

theorem closed {s : Nat} (G : Grid 3 5 s) (cap : s≤16) : False := h204 G cap

end Green28R16.Case03x05K16

