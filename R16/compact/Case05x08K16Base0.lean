import Case05x08K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K16

theorem h1 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.b 7 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h7 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h10 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h20 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h23 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h33 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h44 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h46 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h52 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h54 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h56 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h58 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h60 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h62 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h64 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h68 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h69 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h81 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h83 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h91 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h95 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h101 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h105 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h107 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h109 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h111 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h113 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h115 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h117 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h119 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h121 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h128 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h130 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h147 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h155 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h157 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h163 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h165 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h171 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h175 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h177 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h180 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h182 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h184 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h186 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h188 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h190 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h191 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h198 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h200 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h201 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h202 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h203 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h211 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h212 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h213 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h221 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h227 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h231 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h233 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h235 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h236 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h248 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h261 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h290 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h292 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h297 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h299 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h306 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h337 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h343 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h347 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h352 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h354 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h356 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h358 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h360 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h362 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h364 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h368 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h370 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h372 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h382 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h384 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h393 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h394 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h399 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h400 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h408 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h410 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h417 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h420 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h433 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h464 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h467 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h469 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h471 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h473 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h475 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h477 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h478 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h484 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h486 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h498 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h514 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h516 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h519 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h520 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h524 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h526 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h528 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h530 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h532 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h533 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h536 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 3 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h540 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h542 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h549 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.x 3 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h553 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h563 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h571 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h574 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h577 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h578 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h580 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h581 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h585 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p7 G) → (¬p14 G) → (¬p42 G) → (¬p70 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h587 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p8 G) → (¬p15 G) → (¬p21 G) → (¬p43 G) → (¬p49 G) → (¬p71 G) → (¬p77 G) → (¬p99 G) → (¬p105 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h589 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p9 G) → (¬p16 G) → (¬p22 G) → (¬p27 G) → (¬p44 G) → (¬p50 G) → (¬p55 G) → (¬p72 G) → (¬p78 G) → (¬p83 G) → (¬p100 G) → (¬p106 G) → (¬p111 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h591 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p10 G) → (¬p17 G) → (¬p23 G) → (¬p28 G) → (¬p32 G) → (¬p45 G) → (¬p51 G) → (¬p56 G) → (¬p60 G) → (¬p73 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p101 G) → (¬p107 G) → (¬p112 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h593 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p11 G) → (¬p18 G) → (¬p24 G) → (¬p29 G) → (¬p33 G) → (¬p36 G) → (¬p46 G) → (¬p52 G) → (¬p57 G) → (¬p61 G) → (¬p64 G) → (¬p74 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p102 G) → (¬p108 G) → (¬p113 G) → (¬p117 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h598 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p2 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h600 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p2 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p126 G) → (¬p154 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h601 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p7 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p126 G) → (¬p154 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h602 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p2 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p127 G) → (¬p133 G) → (¬p155 G) → (¬p161 G) → (¬p183 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h603 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p8 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p127 G) → (¬p133 G) → (¬p155 G) → (¬p161 G) → (¬p183 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h612 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p2 G) → (¬p132 G) → (¬p138 G) → (¬p143 G) → (¬p147 G) → (¬p150 G) → (¬p152 G) → (¬p153 G) → (¬p160 G) → (¬p166 G) → (¬p171 G) → (¬p175 G) → (¬p178 G) → (¬p180 G) → (¬p181 G) → (¬p188 G) → (¬p194 G) → (¬p199 G) → (¬p203 G) → (¬p206 G) → (¬p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 => missing_partner (i:=1) (j:=7) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),True.intro⟩,⟨True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h616 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p3 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p54 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p136 G) → (¬p137 G) → (¬p138 G) → (¬p210 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h619 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p8 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p139 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → (¬p211 G) → (¬p217 G) → (¬p239 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h620 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p3 G) → (¬p60 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p144 G) → (¬p145 G) → (¬p146 G) → (¬p147 G) → (¬p212 G) → (¬p218 G) → (¬p223 G) → (¬p240 G) → (¬p246 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h625 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p11 G) → (¬p67 G) → (¬p68 G) → (¬p151 G) → (¬p152 G) → (¬p214 G) → (¬p220 G) → (¬p225 G) → (¬p229 G) → (¬p232 G) → (¬p242 G) → (¬p248 G) → (¬p253 G) → (¬p257 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h627 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p12 G) → (¬p69 G) → (¬p153 G) → (¬p215 G) → (¬p221 G) → (¬p226 G) → (¬p230 G) → (¬p233 G) → (¬p235 G) → (¬p243 G) → (¬p249 G) → (¬p254 G) → (¬p258 G) → (¬p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h628 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p3 G) → (¬p216 G) → (¬p222 G) → (¬p227 G) → (¬p231 G) → (¬p234 G) → (¬p236 G) → (¬p237 G) → (¬p244 G) → (¬p250 G) → (¬p255 G) → (¬p259 G) → (¬p262 G) → (¬p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=7) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h632 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p4 G) → (¬p77 G) → (¬p78 G) → (¬p79 G) → (¬p80 G) → (¬p81 G) → (¬p82 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → (¬p166 G) → (¬p217 G) → (¬p218 G) → (¬p219 G) → (¬p220 G) → (¬p221 G) → (¬p222 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v19),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h633 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p7 G) → (¬p77 G) → (¬p78 G) → (¬p79 G) → (¬p80 G) → (¬p81 G) → (¬p82 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → (¬p166 G) → (¬p217 G) → (¬p218 G) → (¬p219 G) → (¬p220 G) → (¬p221 G) → (¬p222 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v19),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h635 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p8 G) → (¬p83 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p171 G) → (¬p223 G) → (¬p224 G) → (¬p225 G) → (¬p226 G) → (¬p227 G) → (¬p267 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h639 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p10 G) → (¬p92 G) → (¬p93 G) → (¬p94 G) → (¬p176 G) → (¬p177 G) → (¬p178 G) → (¬p232 G) → (¬p233 G) → (¬p234 G) → (¬p269 G) → (¬p275 G) → (¬p280 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h640 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p4 G) → (¬p95 G) → (¬p96 G) → (¬p179 G) → (¬p180 G) → (¬p235 G) → (¬p236 G) → (¬p270 G) → (¬p276 G) → (¬p281 G) → (¬p285 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h642 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p4 G) → (¬p97 G) → (¬p181 G) → (¬p237 G) → (¬p271 G) → (¬p277 G) → (¬p282 G) → (¬p286 G) → (¬p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h643 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p12 G) → (¬p97 G) → (¬p181 G) → (¬p237 G) → (¬p271 G) → (¬p277 G) → (¬p282 G) → (¬p286 G) → (¬p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h644 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p4 G) → (¬p272 G) → (¬p278 G) → (¬p283 G) → (¬p287 G) → (¬p290 G) → (¬p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=3) (j:=7) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h649 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p7 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p189 G) → (¬p190 G) → (¬p191 G) → (¬p192 G) → (¬p193 G) → (¬p194 G) → (¬p245 G) → (¬p246 G) → (¬p247 G) → (¬p248 G) → (¬p249 G) → (¬p250 G) → (¬p273 G) → (¬p274 G) → (¬p275 G) → (¬p276 G) → (¬p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v24,v23,v22,v21,v20,v19,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h653 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p9 G) → (¬p116 G) → (¬p117 G) → (¬p118 G) → (¬p119 G) → (¬p200 G) → (¬p201 G) → (¬p202 G) → (¬p203 G) → (¬p256 G) → (¬p257 G) → (¬p258 G) → (¬p259 G) → (¬p284 G) → (¬p285 G) → (¬p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=4) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h655 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p10 G) → (¬p120 G) → (¬p121 G) → (¬p122 G) → (¬p204 G) → (¬p205 G) → (¬p206 G) → (¬p260 G) → (¬p261 G) → (¬p262 G) → (¬p288 G) → (¬p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=4) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h657 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p11 G) → (¬p123 G) → (¬p124 G) → (¬p207 G) → (¬p208 G) → (¬p263 G) → (¬p264 G) → (¬p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=4) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h659 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p12 G) → (¬p125 G) → (¬p209 G) → (¬p265 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=4) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h662 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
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

theorem h664 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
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

theorem h674 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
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

theorem h685 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 6 = 1)) → (G.a 3 = 1) → (¬ (G.x 2 + G.y 7 = G.x 4 + G.y 6)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=6) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 7=1 := G.bLast
    rw [show t=7 by omega]; assumption)
  exact v3 equal

theorem h697 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 6 = 1)) → (¬ (G.x 3 + G.y 7 = G.x 4 + G.y 6)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=3) (j:=6) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 7=1 := G.bLast
    rw [show t=7 by omega]; assumption)
  exact v2 equal

theorem h710 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p297 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p297 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p300 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h714 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p300 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p303 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p307 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p307 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p309 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p309 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p311 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p311 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p313 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p313 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h731 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p317 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h732 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p315 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p315 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p319 G) → (¬p317 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h735 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p317 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p317 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p319 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p319 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p321 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h742 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p325 G) → (¬p323 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h743 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p323 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p323 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p327 G) → (¬p325 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h746 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p325 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p325 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p327 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p327 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p329 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p333 G) → (¬p331 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h754 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p331 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p331 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p335 G) → (¬p333 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h757 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p333 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p333 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p337 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h760 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p335 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p335 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h763 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p337 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p341 G) → (¬p339 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h765 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p339 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p339 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p341 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h769 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p341 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h771 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p343 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p343 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p345 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p345 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h776 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p347 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p351 G) → (¬p349 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h778 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p349 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p353 G) → (¬p351 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h780 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p351 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p353 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p296 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p296 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p299 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p299 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p302 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p302 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p304 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p304 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p306 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p306 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h797 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p308 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p308 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p310 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p310 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p312 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p312 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h804 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p316 G) → (¬p314 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h805 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p314 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case05x08K16

