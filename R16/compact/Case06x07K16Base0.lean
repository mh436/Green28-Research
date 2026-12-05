import Case06x07K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K16

theorem h1 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 5 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.b 6 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → (G.a 4 = 1) → False := by
  intro v0 v1 v2 v3
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 5=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 by omega) with h|h|h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h10 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h12 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h14 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h20 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h21 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h23 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h25 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h28 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h31 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h36 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h38 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h40 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h42 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h44 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h46 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h48 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h51 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h53 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h60 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h63 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h65 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h67 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h70 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h74 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h75 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h76 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h77 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h78 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h82 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h84 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h86 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h88 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h90 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h93 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h97 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h99 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h102 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h110 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h112 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h118 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h120 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h126 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h130 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h132 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h139 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h141 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h143 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h144 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h152 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h154 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h162 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h168 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h172 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h174 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h177 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h179 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h181 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h183 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h185 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h186 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h194 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h195 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h196 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h202 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h204 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h210 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h214 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h216 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h219 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h228 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h232 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h257 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h259 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h262 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h295 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h299 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h306 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h308 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h310 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h331 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h341 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h343 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h346 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h348 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h350 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h352 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h354 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h356 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h362 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h364 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h365 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h366 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h372 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h373 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h374 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h379 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h397 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h428 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h433 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h435 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h470 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h473 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h475 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h477 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h479 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h481 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h483 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h487 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h489 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h491 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h499 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h506 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠2) no.1

theorem h507 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h515 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h517 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h524 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h555 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h558 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h560 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h562 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h564 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h566 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h568 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h570 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h572 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h580 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h590 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h595 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠3) no.1

theorem h596 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=4) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h600 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h602 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h604 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h608 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h609 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.x 4 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=4) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=5) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h613 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h615 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h619 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h623 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h627 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h631 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 4 + G.y 4 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h633 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h637 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 4 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h641 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 5 = 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h645 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p14 G) → (¬p35 G) → (¬p56 G) → (¬p77 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h647 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p15 G) → (¬p20 G) → (¬p36 G) → (¬p41 G) → (¬p57 G) → (¬p62 G) → (¬p78 G) → (¬p83 G) → (¬p99 G) → (¬p104 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h649 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p16 G) → (¬p21 G) → (¬p25 G) → (¬p37 G) → (¬p42 G) → (¬p46 G) → (¬p58 G) → (¬p63 G) → (¬p67 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h651 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p17 G) → (¬p22 G) → (¬p26 G) → (¬p29 G) → (¬p38 G) → (¬p43 G) → (¬p47 G) → (¬p50 G) → (¬p59 G) → (¬p64 G) → (¬p68 G) → (¬p71 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h653 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p12 G) → (¬p18 G) → (¬p23 G) → (¬p27 G) → (¬p30 G) → (¬p32 G) → (¬p39 G) → (¬p44 G) → (¬p48 G) → (¬p51 G) → (¬p53 G) → (¬p60 G) → (¬p65 G) → (¬p69 G) → (¬p72 G) → (¬p74 G) → (¬p81 G) → (¬p86 G) → (¬p90 G) → (¬p93 G) → (¬p95 G) → (¬p102 G) → (¬p107 G) → (¬p111 G) → (¬p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v25),(Ne.symm v24),(Ne.symm v23),(Ne.symm v22),(Ne.symm v21),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h656 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h658 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p119 G) → (¬p140 G) → (¬p161 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h659 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p119 G) → (¬p140 G) → (¬p161 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h660 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p120 G) → (¬p125 G) → (¬p141 G) → (¬p146 G) → (¬p162 G) → (¬p167 G) → (¬p183 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h666 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p34 G) → (¬p123 G) → (¬p128 G) → (¬p132 G) → (¬p135 G) → (¬p137 G) → (¬p144 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → (¬p158 G) → (¬p165 G) → (¬p170 G) → (¬p174 G) → (¬p177 G) → (¬p179 G) → (¬p186 G) → (¬p191 G) → (¬p195 G) → (¬p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h670 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p40 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p122 G) → (¬p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h684 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p61 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → (¬p144 G) → (¬p145 G) → (¬p203 G) → (¬p204 G) → (¬p205 G) → (¬p206 G) → (¬p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h696 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p271 G) → (¬p276 G) → (¬p280 G) → (¬p283 G) → (¬p285 G) → (¬p286 G) → (¬p292 G) → (¬p297 G) → (¬p301 G) → (¬p304 G) → (¬p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h708 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p5 G) → (¬p97 G) → (¬p181 G) → (¬p244 G) → (¬p286 G) → (¬p312 G) → (¬p317 G) → (¬p321 G) → (¬p324 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=4) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h710 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p5 G) → (¬p313 G) → (¬p318 G) → (¬p322 G) → (¬p325 G) → (¬p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=4) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h715 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p108 G) → (¬p188 G) → (¬p189 G) → (¬p190 G) → (¬p191 G) → (¬p192 G) → (¬p251 G) → (¬p252 G) → (¬p253 G) → (¬p254 G) → (¬p255 G) → (¬p293 G) → (¬p294 G) → (¬p295 G) → (¬p296 G) → (¬p297 G) → (¬p314 G) → (¬p315 G) → (¬p316 G) → (¬p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 => missing_partner (i:=5) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v25,v24,v23,v22,v21,True.intro,True.intro,True.intro⟩,⟨v20,v19,v18,v17,v16,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h721 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p116 G) → (¬p117 G) → (¬p200 G) → (¬p201 G) → (¬p263 G) → (¬p264 G) → (¬p305 G) → (¬p306 G) → (¬p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=5) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h723 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p12 G) → (¬p118 G) → (¬p202 G) → (¬p265 G) → (¬p307 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=5) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h726 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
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

theorem h728 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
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

theorem h736 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have equal := G.first_contact (i:=2) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v3 equal'

theorem h746 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (¬ (G.x 0 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=3) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h758 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 4 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.first_contact (i:=4) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 4+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v6 equal'

theorem h760 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → (¬ (G.b 3 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 4 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have equal := G.first_contact (i:=4) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 4+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v7 equal'

theorem h762 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → (¬ (G.b 4 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 0 + G.y 4 = G.x 4 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have equal := G.first_contact (i:=4) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 4=G.x 4+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v8 equal'

theorem h763 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → (¬ (G.b 4 = 1)) → (G.b 5 = 1) → (¬ (G.x 4 + G.y 6 = G.x 5 + G.y 4)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=4) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 5=1 := G.aLast
    rw [show t=5 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h765 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → (¬ (G.b 5 = 1)) → (¬ (G.x 4 + G.y 6 = G.x 5 + G.y 5)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=4) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 5=1 := G.aLast
    rw [show t=5 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v2 equal

theorem h777 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p335 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h778 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p332 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p332 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p335 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p335 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p338 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p342 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p342 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p344 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h793 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p344 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p346 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p346 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p348 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p352 G) → (¬p350 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h800 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p350 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p350 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p354 G) → (¬p352 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h803 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p352 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h804 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p352 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p354 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p354 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p356 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p356 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h810 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p360 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h811 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p358 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h812 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p358 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p360 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h815 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p360 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p362 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p362 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p364 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h821 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p368 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h822 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p366 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p366 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p368 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p368 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p370 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p370 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h830 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p372 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h831 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p372 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p376 G) → (¬p374 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h833 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p374 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p378 G) → (¬p376 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h835 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p376 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p380 G) → (¬p378 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h837 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p378 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h838 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p380 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p331 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h841 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p331 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h843 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p334 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h844 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p334 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p337 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p339 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p341 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h852 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p341 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p345 G) → (¬p343 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h854 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p343 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p343 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p345 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p345 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p347 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p347 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case06x07K16

