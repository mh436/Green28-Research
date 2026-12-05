import Case07x07K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x07K16

theorem h1 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.a 6 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.b 6 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h44 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h48 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h50 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h81 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h87 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h91 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h93 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h115 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h123 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h129 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h133 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h135 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h144 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h147 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h157 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h165 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h171 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h179 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=1) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=5) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h190 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h201 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h210 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h217 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h227 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 6 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=1) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=6) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h236 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠6) no.1

theorem h238 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠6) no.1

theorem h239 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 6≠0) no.1

theorem h251 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 6≠0) no.1

theorem h458 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h460 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h462 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h464 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h474 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 6≠1) no.1

theorem h633 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h635 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h637 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h639 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h641 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h649 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h694 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h761 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h763 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h765 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h767 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h769 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h777 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h845 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 6 = 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=6) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠4) no.1

theorem h848 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 1 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠6) no.1

theorem h850 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠6) no.1

theorem h852 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠6) no.1

theorem h861 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 2 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠6) no.1

theorem h891 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 5 + G.y 1 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 5≠6) no.1

theorem h893 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 5 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 5≠6) no.1

theorem h895 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 5 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 5≠6) no.1

theorem h905 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 1 = 1) → (G.x 5 + G.y 2 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 5≠6) no.1

theorem h938 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p9 G) → (¬p15 G) → (¬p36 G) → (¬p57 G) → (¬p78 G) → (¬p99 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h993 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p5 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p88 G) → (¬p189 G) → (¬p190 G) → (¬p191 G) → (¬p192 G) → (¬p193 G) → (¬p273 G) → (¬p274 G) → (¬p275 G) → (¬p276 G) → (¬p277 G) → (¬p336 G) → (¬p337 G) → (¬p338 G) → (¬p339 G) → (¬p340 G) → (¬p393 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v22),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v21),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v20,v19,v18,v17,v16,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h1033 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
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

theorem h1092 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p459 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1093 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p459 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1095 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p462 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1096 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p462 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1097 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p464 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1098 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p464 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1100 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p466 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1101 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p466 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1103 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p468 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1104 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p468 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1106 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p470 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1108 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p472 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1109 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p472 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p474 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1112 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p474 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1114 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p476 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1116 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p478 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1117 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p478 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1120 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p480 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p482 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1124 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p484 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1125 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p484 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1127 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p486 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1128 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p486 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1129 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p488 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1130 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p488 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1131 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p492 G) → (¬p490 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1132 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p490 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1133 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p494 G) → (¬p492 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1134 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p492 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1135 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p494 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1137 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p458 G) → (¬p498 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1138 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p458 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1145 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p465 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p465 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1148 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p467 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1149 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p467 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1150 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p469 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1153 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p471 G) → (¬p504 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1154 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p471 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1156 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p473 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1157 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p473 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1159 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p475 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1161 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p477 G) → (¬p507 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1162 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p477 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1164 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p479 G) → (¬p508 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1165 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p479 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1167 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p481 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1169 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p483 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1170 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p483 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1172 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p485 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1173 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p485 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1175 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p487 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1177 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p489 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1178 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p489 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1180 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p491 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1181 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p491 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1182 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p493 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1183 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p493 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1185 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p495 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1187 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p496 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1188 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p497 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1190 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p498 G) → (¬p519 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1198 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p501 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1199 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p501 G) → (¬p504 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1201 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p502 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1202 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p502 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1203 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p503 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1206 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p504 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1207 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p504 G) → (¬p507 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1209 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p505 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1210 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p505 G) → (¬p508 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1212 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p506 G) → (¬p509 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1214 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p507 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1215 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p507 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1217 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p508 G) → (¬p529 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1218 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p508 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1220 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p509 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1222 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p510 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1223 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p510 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1225 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p511 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1226 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p511 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1227 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p512 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1228 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p512 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1230 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p513 G) → (¬p534 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1231 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p513 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1233 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p514 G) → (¬p535 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1234 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p514 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1235 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p515 G) → (¬p536 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1236 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p515 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1240 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p517 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1241 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p518 G) → (¬p539 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1243 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p519 G) → (¬p540 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1244 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p519 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1247 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p520 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1251 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p522 G) → (¬p543 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1252 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p522 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1254 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p523 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1255 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p523 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1256 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p524 G) → (¬p545 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1257 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p524 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1258 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p526 G) → (¬p525 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1259 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p525 G) → (¬p546 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1260 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p525 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1262 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p526 G) → (¬p547 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1263 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p526 G) → (¬p529 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1264 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p527 G) → (¬p548 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1265 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p527 G) → (¬p530 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1267 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p528 G) → (¬p549 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1268 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p528 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1270 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p529 G) → (¬p550 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1271 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p529 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1272 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p530 G) → (¬p551 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1273 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p530 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1279 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p532 G) → (¬p535 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1280 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p533 G) → (¬p554 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1281 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p533 G) → (¬p536 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1286 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p535 G) → (¬p556 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1287 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p535 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1288 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p536 G) → (¬p557 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1289 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p536 G) → (¬p539 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1294 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p539 G) → (¬p560 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1296 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p540 G) → (¬p561 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1297 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p540 G) → (¬p543 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1299 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p541 G) → (¬p562 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1300 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p541 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1301 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p542 G) → (¬p563 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1302 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p542 G) → (¬p545 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1303 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p544 G) → (¬p543 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1304 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p543 G) → (¬p564 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1305 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p543 G) → (¬p546 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1307 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p544 G) → (¬p565 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1308 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p544 G) → (¬p547 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1309 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p545 G) → (¬p566 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1310 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p545 G) → (¬p548 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1312 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p546 G) → (¬p567 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1313 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p546 G) → (¬p549 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1315 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p547 G) → (¬p568 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1316 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p547 G) → (¬p550 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1317 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p548 G) → (¬p569 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1318 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p548 G) → (¬p551 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1320 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p549 G) → (¬p570 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1323 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p550 G) → (¬p571 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1324 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p550 G) → (¬p553 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1325 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p551 G) → (¬p572 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1326 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p551 G) → (¬p554 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1332 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p553 G) → (¬p556 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1333 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p554 G) → (¬p575 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1334 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p554 G) → (¬p557 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1339 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p556 G) → (¬p577 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1341 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p557 G) → (¬p578 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1342 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p557 G) → (¬p560 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1349 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p561 G) → (¬p582 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1350 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p561 G) → (¬p564 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1352 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p562 G) → (¬p583 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1353 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p562 G) → (¬p565 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1354 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p563 G) → (¬p584 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1355 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p563 G) → (¬p566 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1357 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p564 G) → (¬p585 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1358 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p564 G) → (¬p567 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1360 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p565 G) → (¬p586 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1361 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p565 G) → (¬p568 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1362 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p566 G) → (¬p587 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1363 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p566 G) → (¬p569 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1366 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p567 G) → (¬p570 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1369 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p568 G) → (¬p571 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1371 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p569 G) → (¬p572 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1377 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p571 G) → (¬p574 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1379 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p572 G) → (¬p575 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1385 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p574 G) → (¬p577 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1387 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p575 G) → (¬p578 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1395 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p578 G) → (¬p581 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=5) (k:=5) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1402 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p582 G) → (¬p585 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=6) (j:=0) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1404 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p583 G) → (¬p586 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=6) (j:=0) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1405 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p584 G) → (¬p587 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=6) (j:=0) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1410 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p587 G) → (¬p590 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=6) (j:=1) (k:=6) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1415 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p590 G) → (¬p593 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=6) (j:=2) (k:=6) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1420 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p593 G) → (¬p596 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=6) (j:=3) (k:=6) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1425 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p596 G) → (¬p599 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=6) (j:=4) (k:=6) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case07x07K16

