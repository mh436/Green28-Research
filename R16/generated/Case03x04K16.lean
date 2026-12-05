import EqualityRules

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case03x04K16

theorem h1 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 1 = 1) → False := by
  intro v0
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 2=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption

theorem h13 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h15 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h27 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h29 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h32 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h53 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=2 ∧ l=0) by omega) with h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm

theorem h64 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0 v1 v2
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=1 ∧ l=3) by omega) with h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e

theorem h71 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h75 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h13 G cap w0 v0 v1

theorem h76 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h15 G cap w0 w1 v0

theorem h85 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h27 G cap w0 w1 v0

theorem h86 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h29 G cap w0 w1 v0

theorem h87 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 2 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h32 G cap w0 w1 v0

theorem h96 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.a 1 = 1)) := fun a => h5 G cap a
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h76 G cap a
  have w2 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h87 G cap a
  exact h53 G cap w0 v0 w1 w2

theorem h97 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (G.b 2 = 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h96 G cap a)
  exact h75 G cap v0 w0

theorem h102 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → False := by
  intro v0
  have w0 : (¬ (G.b 2 = 1)) := fun a => h97 G cap a
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h86 G cap a
  exact h64 G cap w0 w1 v0

theorem h103 {s : Nat} (G : Grid 3 4 s) (cap : s≤16) :
    False := by
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h85 G cap a
  have w1 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h102 G cap a)
  have w2 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h96 G cap a)
  exact h71 G cap w0 w1 w2

theorem closed {s : Nat} (G : Grid 3 4 s) (cap : s≤16) : False := h103 G cap

end Green28R16.Case03x04K16

