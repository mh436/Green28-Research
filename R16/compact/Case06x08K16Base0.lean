import Case06x08K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x08K16

theorem h1 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.a 5 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.b 7 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h15 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=5) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h18 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h21 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h57 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h61 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h63 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h65 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h67 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h114 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h120 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h124 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h126 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h159 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h163 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h171 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h177 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h181 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h183 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h209 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h219 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h227 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h233 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h241 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=1) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=5) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h247 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h249 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h251 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h253 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h254 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h266 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h267 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h278 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h287 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h296 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 6 = G.x 5 + G.y 5) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=5) (j:=5) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h299 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h301 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 5 + G.y 6) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=5) (j:=6) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h364 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h485 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h487 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h489 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h491 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h493 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h524 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠1) no.1

theorem h660 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h662 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h664 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h666 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h668 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h679 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠5) no.1

theorem h779 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h781 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h783 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h785 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h797 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h838 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 1 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h840 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h855 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 1 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h902 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p8 G) → (¬p15 G) → (¬p43 G) → (¬p71 G) → (¬p99 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h915 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p2 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h990 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p12 G) → (¬p152 G) → (¬p153 G) → (¬p264 G) → (¬p265 G) → (¬p348 G) → (¬p349 G) → (¬p404 G) → (¬p405 G) → (¬p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=5) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h992 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p13 G) → (¬p154 G) → (¬p266 G) → (¬p350 G) → (¬p406 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=5) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h995 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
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

theorem h1052 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p438 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p438 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p441 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1058 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p443 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p445 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1061 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p445 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1064 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p447 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p449 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1066 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p449 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1068 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p451 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1069 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p451 G) → (¬p457 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1072 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p453 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1074 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p455 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1076 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p457 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p457 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1079 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p459 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1080 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p459 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p461 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1084 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p463 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1085 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p463 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1087 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p465 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1088 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p465 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1089 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p467 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1090 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p467 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1092 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p469 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1093 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p469 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1095 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p471 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1096 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p471 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1097 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p473 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1098 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p473 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1102 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p477 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1103 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p479 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1105 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p437 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1106 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p437 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1109 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p440 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p442 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1113 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p444 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1114 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p444 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1116 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p446 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1118 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p448 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1121 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p450 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p450 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1124 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p452 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1125 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p452 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1126 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p454 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1127 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p454 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1128 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p458 G) → (¬p456 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1129 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p456 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1130 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p456 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1132 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p458 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1133 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p458 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1135 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p460 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1137 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p462 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1138 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p462 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1140 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p464 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1141 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p464 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1143 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p466 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1145 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p468 G) → (¬p498 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p468 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1148 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p470 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1149 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p470 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1150 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p472 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1151 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p472 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1153 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p474 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1156 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p476 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1157 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p476 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1158 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p478 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1159 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p478 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1164 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p482 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1166 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p483 G) → (¬p507 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1174 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p486 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1175 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p486 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1177 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p487 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1178 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p487 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1179 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p488 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1180 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p488 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1182 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p489 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1183 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p489 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1185 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p490 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1186 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p490 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1187 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p491 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1188 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p491 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1190 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p492 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1191 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p492 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1193 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p493 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1194 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p493 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1196 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p494 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1198 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p495 G) → (¬p519 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1201 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p496 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1202 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p496 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1203 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p497 G) → (¬p521 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1204 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p497 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1206 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p498 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1207 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p498 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1209 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p499 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1210 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p499 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1211 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p500 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1212 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p500 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1214 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p501 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1217 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p502 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1219 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p503 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1220 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p503 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1225 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p506 G) → (¬p530 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1227 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p507 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1228 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p507 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1230 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p508 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1231 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p508 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1235 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p510 G) → (¬p534 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1236 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p510 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1238 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p511 G) → (¬p535 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1239 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p511 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1240 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p512 G) → (¬p536 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1241 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p512 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1243 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p513 G) → (¬p537 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1244 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p513 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1246 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p514 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1247 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p514 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1248 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p515 G) → (¬p539 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1249 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p515 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1254 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p517 G) → (¬p541 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1255 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p517 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1256 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p518 G) → (¬p542 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1257 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p518 G) → (¬p521 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1262 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p520 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1263 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p520 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1264 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p521 G) → (¬p545 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1265 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p521 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1268 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p522 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1271 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p523 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1272 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p524 G) → (¬p548 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1273 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p524 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1280 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p527 G) → (¬p551 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1281 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p527 G) → (¬p530 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1286 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p530 G) → (¬p554 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=7) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1288 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p531 G) → (¬p555 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1289 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p531 G) → (¬p534 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1291 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p532 G) → (¬p556 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1296 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p534 G) → (¬p558 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1297 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p534 G) → (¬p537 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1299 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p535 G) → (¬p559 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1300 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p535 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1301 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p536 G) → (¬p560 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1302 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p536 G) → (¬p539 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1307 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p538 G) → (¬p562 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1308 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p538 G) → (¬p541 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1309 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p539 G) → (¬p563 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1310 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p539 G) → (¬p542 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1315 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p541 G) → (¬p565 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1316 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p541 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1317 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p542 G) → (¬p566 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1318 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p542 G) → (¬p545 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1325 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p545 G) → (¬p569 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1326 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p545 G) → (¬p548 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1333 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p548 G) → (¬p572 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1334 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p548 G) → (¬p551 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1342 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p551 G) → (¬p554 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=6) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1348 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p556 G) → (¬p555 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1349 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p555 G) → (¬p558 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1351 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p556 G) → (¬p559 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1352 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p557 G) → (¬p560 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1356 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p559 G) → (¬p562 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1357 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p560 G) → (¬p563 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1361 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p562 G) → (¬p565 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1362 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p563 G) → (¬p566 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1367 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p566 G) → (¬p569 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1372 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p569 G) → (¬p572 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1377 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p572 G) → (¬p575 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=5) (k:=5) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1385 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p15 G) → (¬p438 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1395 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p16 G) → (¬p437 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1405 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p17 G) → (¬p440 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1414 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p18 G) → (¬p442 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1443 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p22 G) → (¬p445 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1454 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p23 G) → (¬p451 G) → (p444 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1492 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p28 G) → (¬p451 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1494 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p28 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

end Green28R16.Case06x08K16

