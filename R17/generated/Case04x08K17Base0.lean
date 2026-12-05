import Case04x08K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h1 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.b 7 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.a 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 3=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h9 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h10 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h11 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h12 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h14 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h15 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h16 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h18 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h19 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h21 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h22 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h23 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h24 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h25 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h26 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h27 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h28 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h29 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h31 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h33 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h34 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h35 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h36 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h37 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h38 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h39 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h41 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h43 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h44 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h45 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h46 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h47 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h49 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h51 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h52 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h53 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h54 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h55 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h57 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h58 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h59 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h61 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h63 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h64 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h65 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h66 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h67 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h68 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h69 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h70 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h71 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h72 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h73 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h74 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h75 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h77 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h78 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h79 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h80 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h81 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h82 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h83 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h84 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h85 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h86 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h87 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h89 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h91 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h92 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h93 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h94 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h95 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h96 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h97 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h99 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h100 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h101 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h102 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h103 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h104 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h105 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h107 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h109 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h110 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h111 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h113 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h115 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h117 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h120 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h122 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h124 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h126 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h128 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h130 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h131 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h133 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h134 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h135 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h136 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h137 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h138 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h139 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h140 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h141 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h142 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h143 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h146 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h147 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h148 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h149 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h150 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h151 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h152 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h153 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h156 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h157 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h158 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h159 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h160 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h161 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h165 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h166 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h167 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h169 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h171 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h173 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h175 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h176 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h177 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h178 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h179 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h180 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h182 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h184 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h189 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h190 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h191 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h192 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h193 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h194 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h199 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h201 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h202 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h204 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h206 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h209 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h211 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h212 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h214 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h217 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h220 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h221 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h222 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h223 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h225 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h226 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h227 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h229 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h230 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h232 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h234 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h236 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h238 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h240 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h242 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h244 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h245 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h246 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h247 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h248 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h249 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h250 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h251 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h252 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h254 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h255 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h256 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h258 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h259 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h260 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h261 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h262 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h264 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h265 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h266 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h267 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h268 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h269 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h270 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h271 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h272 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h273 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h274 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h276 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h277 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h278 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h279 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h280 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h282 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h283 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h284 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h285 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h286 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h288 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h290 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h292 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h294 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h296 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h298 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h300 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h301 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h302 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h303 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h304 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h306 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h308 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h310 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h311 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h313 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h314 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h316 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h317 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h318 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h319 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h320 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h321 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h323 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h324 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h325 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h326 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h328 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h329 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

end Green28R16.Case04x08K17

