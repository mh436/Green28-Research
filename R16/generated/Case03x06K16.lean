import EqualityRules

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case03x06K16

theorem h1 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 5 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 1 = 1) → False := by
  intro v0
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 2=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption

theorem h17 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h19 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h25 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h27 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h29 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h31 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h33 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h35 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h38 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h40 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h42 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h53 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h63 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h65 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h68 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h70 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h72 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h74 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h78 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h80 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h86 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h88 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h92 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h100 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=2 ∧ l=0) by omega) with h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm

theorem h102 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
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

theorem h104 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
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

theorem h111 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=2 ∧ l=0) by omega) with h|h|h|h|h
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

theorem h113 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h115 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=3) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h116 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h117 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=4) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=4) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=5) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) ∨ (k=2 ∧ l=3) by omega) with h|h|h|h|h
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

theorem h124 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=1 ∧ l=5) by omega) with h|h|h|h|h|h|h|h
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
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v8 e

theorem h128 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=0 ∧ l=5) ∨ (k=1 ∧ l=4) ∨ (k=1 ∧ l=5) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e

theorem h130 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 4)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 4)) → False := by
  intro v0 v1 v2
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=4) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=4) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=5) ∨ (k=1 ∧ l=5) by omega) with h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e

theorem h133 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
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

theorem h135 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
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

theorem h136 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 by omega) with h|h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h138 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=4 ∨ t=5 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h141 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h144 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h145 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h146 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h148 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h150 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h151 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h152 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h153 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h154 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h155 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h156 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h157 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h159 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h160 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h162 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h164 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h165 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h167 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h169 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h170 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h172 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h173 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h174 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h176 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h178 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h179 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h180 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h186 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h187 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h188 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h189 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h190 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h191 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h194 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h195 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h196 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h202 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h17 G cap w0 v0 v1

theorem h203 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h19 G cap w0 v0 v1

theorem h205 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h23 G cap w0 w1 v0

theorem h206 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h25 G cap w0 v0 v1

theorem h207 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h27 G cap w0 v0 v1

theorem h208 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h29 G cap w0 w1 v0

theorem h209 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h31 G cap w0 v0 v1

theorem h210 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h33 G cap w0 w1 v0

theorem h211 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h35 G cap w0 w1 v0

theorem h213 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h38 G cap w0 w1 v0

theorem h215 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h40 G cap w0 w1 v0

theorem h217 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h42 G cap w0 w1 v0

theorem h227 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h53 G cap w0 w1 v0

theorem h235 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h63 G cap w0 w1 v0

theorem h236 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 5 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h65 G cap w0 w1 v0

theorem h237 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h68 G cap w0 w1 v0

theorem h238 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h70 G cap w0 w1 v0

theorem h239 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h72 G cap w0 w1 v0

theorem h240 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h74 G cap w0 w1 v0

theorem h242 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h78 G cap w0 v0 v1

theorem h243 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h80 G cap w0 v0 v1

theorem h246 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h86 G cap w0 v0 v1

theorem h247 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h88 G cap w0 v0 v1

theorem h249 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h92 G cap w0 v0 v1

theorem h252 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) := fun a => h213 G cap a
  exact h100 G cap v0 v1 w0

theorem h253 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h215 G cap a
  exact h102 G cap v0 v1 v2 w0 v3

theorem h254 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) := fun a => h217 G cap a
  exact h104 G cap v0 v1 v2 v3 w0 v4 v5

theorem h257 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 1)) := fun a => h205 G cap a
  have w2 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h237 G cap a
  exact h111 G cap w0 v0 v1 v2 w1 w2

theorem h259 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 2)) := fun a => h208 G cap a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h238 G cap a
  exact h113 G cap w0 v0 v1 w1 w2 v2

theorem h261 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) := fun a => h210 G cap a
  have w2 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h239 G cap a
  exact h115 G cap w0 v0 w1 w2 v1 v2

theorem h262 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) := fun a => h210 G cap a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h239 G cap a
  exact h116 G cap v0 v1 w0 w1 v2 v3

theorem h263 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) := fun a => h211 G cap a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 0)) := fun a => h240 G cap a
  exact h117 G cap w0 w1 w2 v0 v1 v2

theorem h266 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have w0 : (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) := fun a => h227 G cap a
  exact h124 G cap v0 v1 v2 v3 w0 v4 v5 v6 v7

theorem h268 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 3)) := fun a => h235 G cap a
  exact h128 G cap v0 v1 w0 v2 v3

theorem h269 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 4)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 4)) := fun a => h236 G cap a
  exact h130 G cap v0 w0 v1

theorem h270 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h133 G cap w0 v0 v1

theorem h272 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h135 G cap w0 v0 v1 v2

theorem h273 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h136 G cap w0 v0 v1 v2 v3

theorem h275 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  exact h138 G cap w0 v0 v1 v2

theorem h278 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h237 G cap a
  exact h156 G cap w0 v0 v1 v2

theorem h279 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h238 G cap a
  exact h178 G cap w0 v0 v1 v2

theorem h281 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 3)) := fun a => h210 G cap a
  exact h191 G cap w0 v0 v1 v2 v3

theorem h282 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h237 G cap a
  exact h194 G cap w0 v0 v1 v2

theorem h283 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v2
  have w1 : (¬ (G.b 1 = 1)) := fun a => h243 G cap a v0
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h159 G cap v0 a
  have w3 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h160 G cap v0 a
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h252 G cap w1 a)
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h167 G cap a w4
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h279 G cap v0 a w4
  have w7 : (G.x 0 + G.y 4 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h259 G cap w6 a w3)
  have w8 : (G.x 0 + G.y 3 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h254 G cap w0 w5 a w6 w2 v1)
  exact h173 G cap v2 v0 w7 w8

theorem h284 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (¬ (G.b 2 = 1)) := fun a => h246 G cap a v1
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h278 G cap v1 v0 a
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h189 G cap a v0
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h190 G cap v0 a
  exact h253 G cap w0 w1 w3 w2

theorem h285 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → (¬ (G.b 2 = 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h148 G cap v0 a
  have w1 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h167 G cap v0 a
  have w2 : (¬ (G.b 1 = 1)) := fun a => h272 G cap v1 a w0
  exact h270 G cap w2 w1

theorem h286 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.b 2 = 1)) := fun a => h246 G cap a v2
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h285 G cap a w0
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h284 G cap a v2
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h146 G cap v2 a
  have w4 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h283 G cap a w3 v3
  have w5 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h164 G cap v3 a
  have w6 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v3
  have w7 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h254 G cap w6 w1 w2 a v0 w3)
  have w8 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h153 G cap w7 a
  have w9 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h257 G cap a w2 w8)
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h144 G cap w9 a
  have w11 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h165 G cap a w9
  have w12 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) := fun a => h176 G cap v3 a w9
  have w13 : (¬ (G.b 1 = 1)) := fun a => h272 G cap w0 a w10
  exact h266 G cap w13 w11 v0 w12 v1 w4 w5 v4

theorem h287 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h284 G cap a v1
  have w1 : (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) := fun a => h179 G cap v3 a
  have w2 : (G.x 0 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h286 G cap a v0 v1 v2 w1)
  have w3 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h169 G cap w2 a
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h180 G cap v0 w2 a
  have w5 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h257 G cap a w0 w3)
  have w6 : (G.x 0 + G.y 4 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h259 G cap w4 a v0)
  exact h281 G cap v3 w2 w6 w5

theorem h288 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.b 2 = 1)) := fun a => h246 G cap a v0
  have w1 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h287 G cap a v0 v1 v2)
  have w2 : (¬ (G.b 1 = 1)) := fun a => h242 G cap a w1
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h157 G cap w1 a
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h252 G cap w2 a)
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h196 G cap a w4
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h282 G cap w1 a w4
  exact h253 G cap w0 w5 w6 w3

theorem h289 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v3
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h160 G cap a v0
  have w2 : (G.x 0 + G.y 4 = G.x 1 + G.y 3) := Classical.byContradiction (fun a => h262 G cap w0 a w1 v2)
  have w3 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h170 G cap w2 a
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h172 G cap v3 v0 w2 a
  exact h257 G cap v1 w4 w3

theorem h290 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 1) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v3
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h153 G cap a v0
  have w2 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h170 G cap a v0
  have w3 : (G.x 0 + G.y 4 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h259 G cap w1 a v1)
  have w4 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h262 G cap w0 w2 a v2)
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h188 G cap a w3
  exact h283 G cap w4 w5 v3

theorem h291 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v2
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h289 G cap a v0 v1 v2
  have w2 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h290 G cap a w1 v1 v2
  have w3 : (G.x 0 + G.y 3 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h257 G cap v0 a w2)
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h141 G cap a w3
  have w5 : (G.x 0 + G.y 4 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h259 G cap w4 a w1)
  have w6 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h152 G cap a w5
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h173 G cap v2 a w5 w3
  exact h262 G cap w0 w6 w7 v1

theorem h292 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.b 3 = 1)) → (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have w0 : (G.x 0 + G.y 4 = G.x 1 + G.y 3) := Classical.byContradiction (fun a => h262 G cap v7 a v0 v5)
  have w1 : (G.x 0 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h266 G cap v2 v4 a v3 v1 v0 v6 v8)
  have w2 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h152 G cap w0 a
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h180 G cap v1 w1 a
  exact h259 G cap w3 w2 v1

theorem h293 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 1)) := fun a => h179 G cap v1 a
  have w1 : (¬ (G.b 3 = 1)) := fun a => h249 G cap a v0
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h164 G cap v0 a
  have w3 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h288 G cap a v0 v1
  have w4 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h291 G cap a w3 v0)
  have w5 : (¬ (G.b 2 = 1)) := fun a => h202 G cap a w4
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h144 G cap w4 a
  have w7 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h165 G cap a w4
  have w8 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) := fun a => h176 G cap v0 a w4
  have w9 : (¬ (G.b 1 = 1)) := fun a => h272 G cap w5 a w6
  have w10 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h252 G cap w9 a)
  have w11 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h282 G cap a w4 w10
  have w12 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h292 G cap a w11 w9 w8 w7 w3 w2 w1 w0)
  have w13 : (G.x 0 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h283 G cap w12 a v0)
  have w14 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h279 G cap w12 a w10
  have w15 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h188 G cap w13 a
  exact h259 G cap w14 w15 w11

theorem h294 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h293 G cap a v2
  have w1 : (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) := fun a => h186 G cap v2 a
  have w2 : (G.x 0 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h268 G cap v0 a w0 w1)
  have w3 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h145 G cap w2 a
  have w4 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h150 G cap a w2
  have w5 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h262 G cap v0 w3 a v1)
  have w6 : (G.x 1 + G.y 4 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h263 G cap a w4 w0)
  exact h162 G cap w6 w5

theorem h295 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.b 2 = 1)) := fun a => h202 G cap a v0
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h144 G cap v0 a
  have w2 : (¬ (G.b 1 = 1)) := fun a => h272 G cap w0 a w1
  have w3 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h252 G cap w2 a)
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h282 G cap a v0 w3
  have w5 : (G.x 0 + G.y 4 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h259 G cap v1 a w4)
  have w6 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h152 G cap a w5
  have w7 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h261 G cap w6 a v2)
  have w8 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h162 G cap a w7
  have w9 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h195 G cap a w7 w5 v0
  exact h263 G cap w8 w9 v3

theorem h296 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h293 G cap a v1
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h294 G cap a v0 v1)
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h206 G cap w1 a
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h295 G cap a w2 v0 w0
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h203 G cap w1 a
  have w5 : (G.x 0 + G.y 4 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h257 G cap w3 w4 a)
  have w6 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h170 G cap a w5
  have w7 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h174 G cap a w5
  have w8 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h261 G cap w6 a v0)
  have w9 : (¬ (G.b 1 = 1)) := fun a => h243 G cap a w8
  have w10 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h162 G cap a w8
  have w11 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h252 G cap w9 a)
  have w12 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h263 G cap w10 a w0)
  have w13 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h196 G cap a w11
  have w14 : (¬ (G.b 2 = 1)) := fun a => h247 G cap a w12
  exact h253 G cap w14 w13 w3 w7

theorem h297 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h293 G cap a v0
  have w1 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h296 G cap a v0)
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h151 G cap a w1
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h187 G cap w1 a
  exact h263 G cap w3 w2 w0

theorem h298 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 4)) := fun a => h297 G cap a
  exact h269 G cap v0 w0

theorem h301 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h298 G cap a)
  exact h207 G cap w0 v0

theorem h302 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h298 G cap a)
  exact h209 G cap w0 v0

theorem h306 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h298 G cap a)
  have w1 : (¬ (G.b 2 = 1)) := fun a => h246 G cap a v0
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h151 G cap a v0
  have w3 : (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 2)) := fun a => h154 G cap a v0
  have w4 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h187 G cap v0 a
  have w5 : (¬ (G.b 3 = 1)) := fun a => h273 G cap w1 a w0 w3
  have w6 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h263 G cap w4 w2 a)
  have w7 : (G.x 1 + G.y 5 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h275 G cap w5 w0 a)
  exact h155 G cap w7 w6

theorem h307 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h306 G cap a
  have w1 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h302 G cap a
  exact h261 G cap w1 v0 w0

theorem h308 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.b 1 = 1) → False := by
  intro v0
  have w0 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h307 G cap a)
  exact h243 G cap v0 w0

theorem h310 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h307 G cap a)
  exact h160 G cap w0 v0

theorem h312 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0
  have w0 : (¬ (G.b 1 = 1)) := fun a => h308 G cap a
  exact h252 G cap w0 v0

theorem h313 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → False := by
  intro v0
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h310 G cap a
  have w1 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h301 G cap a
  exact h259 G cap v0 w1 w0

theorem h316 {s : Nat} (G : Grid 3 6 s) (cap : s≤16) :
    False := by
  have w0 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h313 G cap a)
  have w1 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h312 G cap a)
  have w2 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h307 G cap a)
  exact h279 G cap w2 w0 w1

theorem closed {s : Nat} (G : Grid 3 6 s) (cap : s≤16) : False := h316 G cap

end Green28R16.Case03x06K16

