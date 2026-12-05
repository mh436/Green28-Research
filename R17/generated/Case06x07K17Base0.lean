import Case06x07K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h1 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬ (G.a 5 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬ (G.b 6 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h7 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h10 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h12 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h14 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h19 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h20 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h21 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h27 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h29 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h31 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h33 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h35 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h37 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h39 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h41 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h43 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h45 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h47 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h50 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h51 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h52 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h54 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h56 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h59 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h61 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h62 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h63 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h64 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h65 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h67 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h69 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h71 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h73 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h75 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h77 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h81 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h83 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h85 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h87 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h89 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h93 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h94 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h95 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h96 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h98 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h100 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h101 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h107 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h109 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h111 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h117 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h119 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h123 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h125 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h129 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h131 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h138 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h139 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h140 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h141 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h142 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h143 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h149 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h152 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h153 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h159 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h161 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h167 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h171 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h173 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h176 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h178 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h180 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h184 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h185 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h193 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h194 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h195 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h201 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h202 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h203 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h209 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h213 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h215 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h218 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h230 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h232 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h255 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h257 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h260 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h262 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h293 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h297 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h299 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h302 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h304 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h306 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h308 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h310 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h311 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h321 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h329 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h335 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h339 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h341 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h346 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h348 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h352 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h354 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h360 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h362 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h363 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h364 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h370 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h371 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h372 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h377 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h378 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h383 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h386 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h423 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h425 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h428 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h430 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h432 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h434 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h442 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h461 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h465 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h467 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h468 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h470 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h472 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h474 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h476 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h478 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h480 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h484 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h486 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h488 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h490 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h494 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h496 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h497 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠2) no.1

theorem h498 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h502 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h503 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠2) no.1

theorem h504 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h508 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h512 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h514 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h548 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h549 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h551 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h552 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h554 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h556 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h558 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h560 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h562 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h564 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h566 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h568 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h570 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h572 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h576 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h578 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h580 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h582 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h586 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h587 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠3) no.1

theorem h591 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠3) no.1

theorem h592 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=4) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h594 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h596 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h598 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h600 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h602 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h604 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h606 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h608 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h610 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h618 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 2 = 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h626 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 4 + G.y 4 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h627 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠4) no.1

theorem h628 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 3 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=3) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h631 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠4) no.1

theorem h632 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 4 = 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h635 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 6 = 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=6) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠4) no.1

theorem h636 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.a 5 = 1) → (G.b 5 = 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h640 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p14 G) → (¬p35 G) → (¬p56 G) → (¬p77 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h642 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p15 G) → (¬p20 G) → (¬p36 G) → (¬p41 G) → (¬p57 G) → (¬p62 G) → (¬p78 G) → (¬p83 G) → (¬p99 G) → (¬p104 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h644 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p16 G) → (¬p21 G) → (¬p25 G) → (¬p37 G) → (¬p42 G) → (¬p46 G) → (¬p58 G) → (¬p63 G) → (¬p67 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h646 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p17 G) → (¬p22 G) → (¬p26 G) → (¬p29 G) → (¬p38 G) → (¬p43 G) → (¬p47 G) → (¬p50 G) → (¬p59 G) → (¬p64 G) → (¬p68 G) → (¬p71 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h648 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p12 G) → (¬p18 G) → (¬p23 G) → (¬p27 G) → (¬p30 G) → (¬p32 G) → (¬p39 G) → (¬p44 G) → (¬p48 G) → (¬p51 G) → (¬p53 G) → (¬p60 G) → (¬p65 G) → (¬p69 G) → (¬p72 G) → (¬p74 G) → (¬p81 G) → (¬p86 G) → (¬p90 G) → (¬p93 G) → (¬p95 G) → (¬p102 G) → (¬p107 G) → (¬p111 G) → (¬p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v25),(Ne.symm v24),(Ne.symm v23),(Ne.symm v22),(Ne.symm v21),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h651 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h653 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p119 G) → (¬p140 G) → (¬p161 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h654 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p119 G) → (¬p140 G) → (¬p161 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h655 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p120 G) → (¬p125 G) → (¬p141 G) → (¬p146 G) → (¬p162 G) → (¬p167 G) → (¬p183 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h656 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p120 G) → (¬p125 G) → (¬p141 G) → (¬p146 G) → (¬p162 G) → (¬p167 G) → (¬p183 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h657 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h658 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h659 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p32 G) → (¬p33 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h660 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p32 G) → (¬p33 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h661 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p34 G) → (¬p123 G) → (¬p128 G) → (¬p132 G) → (¬p135 G) → (¬p137 G) → (¬p144 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → (¬p158 G) → (¬p165 G) → (¬p170 G) → (¬p174 G) → (¬p177 G) → (¬p179 G) → (¬p186 G) → (¬p191 G) → (¬p195 G) → (¬p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h662 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p12 G) → (¬p34 G) → (¬p123 G) → (¬p128 G) → (¬p132 G) → (¬p135 G) → (¬p137 G) → (¬p144 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → (¬p158 G) → (¬p165 G) → (¬p170 G) → (¬p174 G) → (¬p177 G) → (¬p179 G) → (¬p186 G) → (¬p191 G) → (¬p195 G) → (¬p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h663 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p124 G) → (¬p129 G) → (¬p133 G) → (¬p136 G) → (¬p138 G) → (¬p139 G) → (¬p145 G) → (¬p150 G) → (¬p154 G) → (¬p157 G) → (¬p159 G) → (¬p160 G) → (¬p166 G) → (¬p171 G) → (¬p175 G) → (¬p178 G) → (¬p180 G) → (¬p181 G) → (¬p187 G) → (¬p192 G) → (¬p196 G) → (¬p199 G) → (¬p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 => missing_partner (i:=1) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v24),(Ne.symm v23),(Ne.symm v22),(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),True.intro⟩,⟨True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h665 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p40 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p122 G) → (¬p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h667 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p45 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p129 G) → (¬p203 G) → (¬p224 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h668 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p45 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p129 G) → (¬p203 G) → (¬p224 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h669 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p133 G) → (¬p204 G) → (¬p209 G) → (¬p225 G) → (¬p230 G) → (¬p246 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h670 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p133 G) → (¬p204 G) → (¬p209 G) → (¬p225 G) → (¬p230 G) → (¬p246 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h671 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p134 G) → (¬p135 G) → (¬p136 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p226 G) → (¬p231 G) → (¬p235 G) → (¬p247 G) → (¬p252 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h672 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p134 G) → (¬p135 G) → (¬p136 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p226 G) → (¬p231 G) → (¬p235 G) → (¬p247 G) → (¬p252 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h673 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p53 G) → (¬p54 G) → (¬p137 G) → (¬p138 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p227 G) → (¬p232 G) → (¬p236 G) → (¬p239 G) → (¬p248 G) → (¬p253 G) → (¬p257 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h674 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p53 G) → (¬p54 G) → (¬p137 G) → (¬p138 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p227 G) → (¬p232 G) → (¬p236 G) → (¬p239 G) → (¬p248 G) → (¬p253 G) → (¬p257 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h675 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p55 G) → (¬p139 G) → (¬p207 G) → (¬p212 G) → (¬p216 G) → (¬p219 G) → (¬p221 G) → (¬p228 G) → (¬p233 G) → (¬p237 G) → (¬p240 G) → (¬p242 G) → (¬p249 G) → (¬p254 G) → (¬p258 G) → (¬p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h676 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p12 G) → (¬p55 G) → (¬p139 G) → (¬p207 G) → (¬p212 G) → (¬p216 G) → (¬p219 G) → (¬p221 G) → (¬p228 G) → (¬p233 G) → (¬p237 G) → (¬p240 G) → (¬p242 G) → (¬p249 G) → (¬p254 G) → (¬p258 G) → (¬p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h679 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p61 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → (¬p144 G) → (¬p145 G) → (¬p203 G) → (¬p204 G) → (¬p205 G) → (¬p206 G) → (¬p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h681 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p66 G) → (¬p146 G) → (¬p147 G) → (¬p148 G) → (¬p149 G) → (¬p150 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p212 G) → (¬p213 G) → (¬p266 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h682 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p66 G) → (¬p146 G) → (¬p147 G) → (¬p148 G) → (¬p149 G) → (¬p150 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p212 G) → (¬p213 G) → (¬p266 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h683 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p70 G) → (¬p151 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p214 G) → (¬p215 G) → (¬p216 G) → (¬p217 G) → (¬p267 G) → (¬p272 G) → (¬p288 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h684 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p70 G) → (¬p151 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p214 G) → (¬p215 G) → (¬p216 G) → (¬p217 G) → (¬p267 G) → (¬p272 G) → (¬p288 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h685 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p71 G) → (¬p72 G) → (¬p73 G) → (¬p155 G) → (¬p156 G) → (¬p157 G) → (¬p218 G) → (¬p219 G) → (¬p220 G) → (¬p268 G) → (¬p273 G) → (¬p277 G) → (¬p289 G) → (¬p294 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h686 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p71 G) → (¬p72 G) → (¬p73 G) → (¬p155 G) → (¬p156 G) → (¬p157 G) → (¬p218 G) → (¬p219 G) → (¬p220 G) → (¬p268 G) → (¬p273 G) → (¬p277 G) → (¬p289 G) → (¬p294 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h687 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p74 G) → (¬p75 G) → (¬p158 G) → (¬p159 G) → (¬p221 G) → (¬p222 G) → (¬p269 G) → (¬p274 G) → (¬p278 G) → (¬p281 G) → (¬p290 G) → (¬p295 G) → (¬p299 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

end Green28R16.Case06x07K17

