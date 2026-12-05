import Case05x07K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h1 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.b 6 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h7 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h10 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h12 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h14 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h16 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h19 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h20 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h21 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h22 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h23 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h27 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h29 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h31 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h33 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h35 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h37 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h39 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h41 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h43 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h45 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h47 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h50 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h51 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h52 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h54 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h59 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h61 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h63 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h64 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h65 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h67 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h69 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h71 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h73 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h75 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h77 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h79 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h81 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h83 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h85 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h87 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h89 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h93 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h94 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h95 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h96 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h97 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h98 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h100 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h101 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h105 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h107 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h109 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h111 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h115 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h117 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h119 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h123 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h125 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h127 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h129 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h131 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h134 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h136 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h138 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h140 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h142 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h143 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h150 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h151 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h152 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h153 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h159 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h161 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h167 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h171 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h173 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h176 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h178 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h180 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h188 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h205 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h213 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h215 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h218 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h220 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h222 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h224 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h244 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h245 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h251 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h255 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h257 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h258 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h260 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h262 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h264 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h266 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h268 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h270 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h274 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h275 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h276 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h278 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h279 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h280 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h284 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h286 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h287 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h288 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h292 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h293 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h294 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h297 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h298 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h299 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h302 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h304 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h332 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h339 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h341 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h344 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h346 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h348 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h350 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h352 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h354 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h356 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h358 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h360 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h362 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h366 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h368 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h370 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h372 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h374 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h376 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h377 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h378 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h380 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h381 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h382 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h383 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h384 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h386 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h388 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h390 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h392 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h394 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h396 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h398 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h400 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h402 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h408 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h410 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h416 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h418 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h422 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h423 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h424 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h425 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h426 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h430 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p7 G) → (¬p13 G) → (¬p34 G) → (¬p55 G) → (¬p76 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h432 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p14 G) → (¬p19 G) → (¬p35 G) → (¬p40 G) → (¬p56 G) → (¬p61 G) → (¬p77 G) → (¬p82 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h434 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p15 G) → (¬p20 G) → (¬p24 G) → (¬p36 G) → (¬p41 G) → (¬p45 G) → (¬p57 G) → (¬p62 G) → (¬p66 G) → (¬p78 G) → (¬p83 G) → (¬p87 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h436 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p16 G) → (¬p21 G) → (¬p25 G) → (¬p28 G) → (¬p37 G) → (¬p42 G) → (¬p46 G) → (¬p49 G) → (¬p58 G) → (¬p63 G) → (¬p67 G) → (¬p70 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p91 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h438 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p17 G) → (¬p22 G) → (¬p26 G) → (¬p29 G) → (¬p31 G) → (¬p38 G) → (¬p43 G) → (¬p47 G) → (¬p50 G) → (¬p52 G) → (¬p59 G) → (¬p64 G) → (¬p68 G) → (¬p71 G) → (¬p73 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p94 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h441 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p13 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h443 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p97 G) → (¬p118 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h444 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p7 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p97 G) → (¬p118 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h445 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p98 G) → (¬p103 G) → (¬p119 G) → (¬p124 G) → (¬p140 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h446 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p98 G) → (¬p103 G) → (¬p119 G) → (¬p124 G) → (¬p140 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h447 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p99 G) → (¬p104 G) → (¬p108 G) → (¬p120 G) → (¬p125 G) → (¬p129 G) → (¬p141 G) → (¬p146 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h448 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p99 G) → (¬p104 G) → (¬p108 G) → (¬p120 G) → (¬p125 G) → (¬p129 G) → (¬p141 G) → (¬p146 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h449 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p31 G) → (¬p32 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → (¬p112 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p133 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h450 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p31 G) → (¬p32 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → (¬p112 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p133 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h451 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p33 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → (¬p115 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p136 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h452 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p33 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → (¬p115 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p136 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h453 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p2 G) → (¬p102 G) → (¬p107 G) → (¬p111 G) → (¬p114 G) → (¬p116 G) → (¬p117 G) → (¬p123 G) → (¬p128 G) → (¬p132 G) → (¬p135 G) → (¬p137 G) → (¬p138 G) → (¬p144 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → (¬p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=1) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h455 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p97 G) → (¬p98 G) → (¬p99 G) → (¬p100 G) → (¬p101 G) → (¬p102 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h457 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p103 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p160 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h458 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p7 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p103 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p160 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h459 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p111 G) → (¬p161 G) → (¬p166 G) → (¬p182 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h460 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p111 G) → (¬p161 G) → (¬p166 G) → (¬p182 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h461 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p112 G) → (¬p113 G) → (¬p114 G) → (¬p162 G) → (¬p167 G) → (¬p171 G) → (¬p183 G) → (¬p188 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h462 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p112 G) → (¬p113 G) → (¬p114 G) → (¬p162 G) → (¬p167 G) → (¬p171 G) → (¬p183 G) → (¬p188 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h463 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p52 G) → (¬p53 G) → (¬p115 G) → (¬p116 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p175 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h464 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p52 G) → (¬p53 G) → (¬p115 G) → (¬p116 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p175 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h465 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p54 G) → (¬p117 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p178 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h466 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p54 G) → (¬p117 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p178 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h467 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p3 G) → (¬p165 G) → (¬p170 G) → (¬p174 G) → (¬p177 G) → (¬p179 G) → (¬p180 G) → (¬p186 G) → (¬p191 G) → (¬p195 G) → (¬p198 G) → (¬p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h469 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p118 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p122 G) → (¬p123 G) → (¬p160 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h471 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p124 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p166 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h472 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p7 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p124 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p166 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h473 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p129 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p171 G) → (¬p172 G) → (¬p173 G) → (¬p174 G) → (¬p203 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h474 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p129 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p171 G) → (¬p172 G) → (¬p173 G) → (¬p174 G) → (¬p203 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h475 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p204 G) → (¬p209 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h476 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p204 G) → (¬p209 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h477 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p73 G) → (¬p74 G) → (¬p136 G) → (¬p137 G) → (¬p178 G) → (¬p179 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h478 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p73 G) → (¬p74 G) → (¬p136 G) → (¬p137 G) → (¬p178 G) → (¬p179 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h479 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p75 G) → (¬p138 G) → (¬p180 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h480 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p75 G) → (¬p138 G) → (¬p180 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h481 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p4 G) → (¬p207 G) → (¬p212 G) → (¬p216 G) → (¬p219 G) → (¬p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h486 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p7 G) → (¬p82 G) → (¬p83 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p145 G) → (¬p146 G) → (¬p147 G) → (¬p148 G) → (¬p149 G) → (¬p187 G) → (¬p188 G) → (¬p189 G) → (¬p190 G) → (¬p191 G) → (¬p208 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v20,v19,v18,v17,v16,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h488 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p8 G) → (¬p87 G) → (¬p88 G) → (¬p89 G) → (¬p90 G) → (¬p150 G) → (¬p151 G) → (¬p152 G) → (¬p153 G) → (¬p192 G) → (¬p193 G) → (¬p194 G) → (¬p195 G) → (¬p213 G) → (¬p214 G) → (¬p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=4) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h490 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p91 G) → (¬p92 G) → (¬p93 G) → (¬p154 G) → (¬p155 G) → (¬p156 G) → (¬p196 G) → (¬p197 G) → (¬p198 G) → (¬p217 G) → (¬p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=4) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h492 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p10 G) → (¬p94 G) → (¬p95 G) → (¬p157 G) → (¬p158 G) → (¬p199 G) → (¬p200 G) → (¬p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=4) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h494 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p96 G) → (¬p159 G) → (¬p201 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=4) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h497 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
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

theorem h499 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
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

theorem h507 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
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

theorem h516 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 5 = 1)) → (G.a 3 = 1) → (¬ (G.x 2 + G.y 6 = G.x 4 + G.y 5)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v3 equal

theorem h524 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 4 = 1)) → (G.b 5 = 1) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=3) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h526 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 5 = 1)) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 5)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=3) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v2 equal

theorem h541 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p229 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h542 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p226 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p226 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p232 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h545 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p229 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p229 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h549 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p232 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p235 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p241 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h556 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p239 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p239 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p243 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h559 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p241 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p241 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h561 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p245 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h562 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p243 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p243 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p245 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p247 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p251 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

end Green28R16.Case05x07K16

