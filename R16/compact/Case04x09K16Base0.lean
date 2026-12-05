import Case04x09K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K16

theorem h1 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.b 8 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.a 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 3=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h9 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h10 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h12 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h20 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h23 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h26 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h28 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h29 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h36 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h39 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h42 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h52 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h55 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h63 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h65 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h67 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h69 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h71 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h73 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h75 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h77 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h79 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h81 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h83 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h88 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h90 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h97 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h100 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h107 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h115 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h122 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h128 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h138 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h140 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h142 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h144 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h146 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h150 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h152 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h154 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h156 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h158 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h161 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h163 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h165 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h167 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h169 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h171 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h173 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h180 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h182 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h183 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h184 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h185 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h186 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h189 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h195 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h196 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h197 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h198 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h199 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h200 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h201 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h206 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h207 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h208 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h209 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h210 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h211 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h217 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h218 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h219 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h225 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h229 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h231 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h234 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h236 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h238 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h243 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h246 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h249 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h252 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h262 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h265 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h269 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h278 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h303 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 8 = 1) → (G.x 1 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=8) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h307 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 8 = 1) → (G.x 1 + G.y 8 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=8) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h309 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 8 = 1) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=8) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h312 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h314 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h316 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h318 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h320 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h326 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h330 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h332 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h334 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h341 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h347 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h349 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h359 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h361 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h369 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h371 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h377 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h378 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 8 = 1) → (G.x 1 + G.y 8 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=8) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h382 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 8 = 1) → (G.x 1 + G.y 8 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=8) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h387 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h389 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h391 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h393 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h395 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h396 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h399 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h402 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h406 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h408 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h415 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h418 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h422 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h424 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h431 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h435 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h437 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h445 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h447 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h453 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h460 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 8 = 1) → (G.x 2 + G.y 8 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=8) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h462 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 8 = 1) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=8) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h463 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h467 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p6 G) → (¬p14 G) → (¬p50 G) → (¬p86 G) → False :=
  fun v0 v1 v2 v3 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h469 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p7 G) → (¬p15 G) → (¬p22 G) → (¬p51 G) → (¬p58 G) → (¬p87 G) → (¬p94 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h471 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p8 G) → (¬p16 G) → (¬p23 G) → (¬p29 G) → (¬p52 G) → (¬p59 G) → (¬p65 G) → (¬p88 G) → (¬p95 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h473 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p9 G) → (¬p17 G) → (¬p24 G) → (¬p30 G) → (¬p35 G) → (¬p53 G) → (¬p60 G) → (¬p66 G) → (¬p71 G) → (¬p89 G) → (¬p96 G) → (¬p102 G) → (¬p107 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h475 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p10 G) → (¬p18 G) → (¬p25 G) → (¬p31 G) → (¬p36 G) → (¬p40 G) → (¬p54 G) → (¬p61 G) → (¬p67 G) → (¬p72 G) → (¬p76 G) → (¬p90 G) → (¬p97 G) → (¬p103 G) → (¬p108 G) → (¬p112 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h482 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p2 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h484 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p2 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p122 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h485 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p6 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p122 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h486 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p2 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p123 G) → (¬p130 G) → (¬p159 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h487 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p7 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p123 G) → (¬p130 G) → (¬p159 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h488 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p2 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p124 G) → (¬p131 G) → (¬p137 G) → (¬p160 G) → (¬p167 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h489 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p8 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p124 G) → (¬p131 G) → (¬p137 G) → (¬p160 G) → (¬p167 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h498 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p2 G) → (¬p129 G) → (¬p136 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p154 G) → (¬p156 G) → (¬p157 G) → (¬p165 G) → (¬p172 G) → (¬p178 G) → (¬p183 G) → (¬p187 G) → (¬p190 G) → (¬p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=1) (j:=8) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h500 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p54 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p122 G) → (¬p123 G) → (¬p124 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,v12,v11,v10,v9,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h502 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p136 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v14,v13,v12,v11,v10,v9,v8,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h503 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p6 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p136 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v14,v13,v12,v11,v10,v9,v8,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h504 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p65 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p70 G) → (¬p137 G) → (¬p138 G) → (¬p139 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p195 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h505 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p7 G) → (¬p65 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p70 G) → (¬p137 G) → (¬p138 G) → (¬p139 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p195 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h510 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p80 G) → (¬p81 G) → (¬p82 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p198 G) → (¬p205 G) → (¬p211 G) → (¬p216 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h512 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p83 G) → (¬p84 G) → (¬p155 G) → (¬p156 G) → (¬p199 G) → (¬p206 G) → (¬p212 G) → (¬p217 G) → (¬p221 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h514 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p85 G) → (¬p157 G) → (¬p200 G) → (¬p207 G) → (¬p213 G) → (¬p218 G) → (¬p222 G) → (¬p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=2) (j:=7) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h515 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p12 G) → (¬p85 G) → (¬p157 G) → (¬p200 G) → (¬p207 G) → (¬p213 G) → (¬p218 G) → (¬p222 G) → (¬p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=2) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h516 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p3 G) → (¬p201 G) → (¬p208 G) → (¬p214 G) → (¬p219 G) → (¬p223 G) → (¬p226 G) → (¬p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=8) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h521 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p6 G) → (¬p94 G) → (¬p95 G) → (¬p96 G) → (¬p97 G) → (¬p98 G) → (¬p99 G) → (¬p100 G) → (¬p166 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p171 G) → (¬p172 G) → (¬p202 G) → (¬p203 G) → (¬p204 G) → (¬p205 G) → (¬p206 G) → (¬p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v21,v20,v19,v18,v17,v16,v15,True.intro,True.intro,True.intro⟩,⟨v14,v13,v12,v11,v10,v9,v8,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h523 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p7 G) → (¬p101 G) → (¬p102 G) → (¬p103 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p173 G) → (¬p174 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p178 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p212 G) → (¬p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h527 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p9 G) → (¬p112 G) → (¬p113 G) → (¬p114 G) → (¬p115 G) → (¬p184 G) → (¬p185 G) → (¬p186 G) → (¬p187 G) → (¬p220 G) → (¬p221 G) → (¬p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h529 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p10 G) → (¬p116 G) → (¬p117 G) → (¬p118 G) → (¬p188 G) → (¬p189 G) → (¬p190 G) → (¬p224 G) → (¬p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h531 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p11 G) → (¬p119 G) → (¬p120 G) → (¬p191 G) → (¬p192 G) → (¬p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h533 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p12 G) → (¬p121 G) → (¬p193 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => missing_partner (i:=3) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h536 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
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

theorem h538 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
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

theorem h550 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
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

theorem h561 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 6 = 1)) → (G.b 7 = 1) → (¬ (G.x 2 + G.y 8 = G.x 3 + G.y 6)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=6) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 8=1 := G.bLast
    rcases (show t=7 ∨ t=8 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h563 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 7 = 1)) → (¬ (G.x 2 + G.y 8 = G.x 3 + G.y 7)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=2) (j:=7) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 8=1 := G.bLast
    rw [show t=8 by omega]; assumption)
  exact v2 equal

theorem h575 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p236 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h576 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p233 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p233 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p236 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p236 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p239 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h587 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p243 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p243 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p247 G) → (¬p245 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h590 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p245 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p245 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p247 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p247 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p249 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p249 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p251 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p251 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p255 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h601 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p253 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p253 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p255 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p255 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p257 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p257 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p261 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h609 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p259 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p259 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p263 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h612 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p261 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p261 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p263 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p263 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p265 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p265 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p269 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h620 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p267 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p267 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p271 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h623 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p269 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p269 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p271 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p271 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p273 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p273 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p275 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p275 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p279 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h635 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p277 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p279 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p279 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p281 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p281 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p283 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p283 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p287 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h645 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p285 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p285 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p289 G) → (¬p287 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h648 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p287 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p287 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p289 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p289 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p295 G) → (¬p293 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h655 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p293 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p295 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p297 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p232 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case04x09K16

