import Case04x10K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K17

theorem h1 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.b 9 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.a 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 3=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h10 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h20 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h23 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h26 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h29 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h32 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h39 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h42 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h45 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h58 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h61 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h66 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h74 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h77 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h85 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h89 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h93 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h95 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h97 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h99 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h101 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h103 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h105 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h107 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h109 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h110 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h112 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h114 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h119 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h122 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h125 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h140 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h143 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h171 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h173 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h181 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h187 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h189 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h193 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h195 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h197 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h199 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h201 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h204 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h206 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h208 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h210 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h212 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h214 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h216 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h228 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h230 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h231 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h232 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h237 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h244 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h246 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h247 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h248 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h249 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h259 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h260 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h261 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h262 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h263 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h264 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h272 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h274 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h280 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h282 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h288 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h292 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h294 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h299 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h306 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h309 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h312 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h315 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h318 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h328 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h331 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h334 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h347 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h363 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h394 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=9) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h397 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h399 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h401 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h403 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h405 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h411 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h418 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h420 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h422 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h429 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h432 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h440 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h453 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h484 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 9 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=9) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h488 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 9 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=9) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h493 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h495 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h497 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h499 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h505 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h508 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h511 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h515 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h517 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h524 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h527 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h530 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h534 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h543 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h546 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h552 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h559 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h565 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h575 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h586 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 8 = 1) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=8) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h587 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h590 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 9 = 1) → (G.x 2 + G.y 9 = G.x 3 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=9) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h591 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 8 = 1) → (G.x 2 + G.y 9 = G.x 3 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h595 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p6 G) → (¬p15 G) → (¬p60 G) → (¬p105 G) → False :=
  fun v0 v1 v2 v3 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h597 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p7 G) → (¬p16 G) → (¬p24 G) → (¬p61 G) → (¬p69 G) → (¬p106 G) → (¬p114 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h599 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p8 G) → (¬p17 G) → (¬p25 G) → (¬p32 G) → (¬p62 G) → (¬p70 G) → (¬p77 G) → (¬p107 G) → (¬p115 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h601 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p9 G) → (¬p18 G) → (¬p26 G) → (¬p33 G) → (¬p39 G) → (¬p63 G) → (¬p71 G) → (¬p78 G) → (¬p84 G) → (¬p108 G) → (¬p116 G) → (¬p123 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h603 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p10 G) → (¬p19 G) → (¬p27 G) → (¬p34 G) → (¬p40 G) → (¬p45 G) → (¬p64 G) → (¬p72 G) → (¬p79 G) → (¬p85 G) → (¬p90 G) → (¬p109 G) → (¬p117 G) → (¬p124 G) → (¬p130 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h612 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h614 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p150 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h615 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p6 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p150 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h616 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p151 G) → (¬p159 G) → (¬p196 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h617 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p7 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p151 G) → (¬p159 G) → (¬p196 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h618 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p39 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p152 G) → (¬p160 G) → (¬p167 G) → (¬p197 G) → (¬p205 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h619 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p8 G) → (¬p39 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p152 G) → (¬p160 G) → (¬p167 G) → (¬p197 G) → (¬p205 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h621 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p9 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p153 G) → (¬p161 G) → (¬p168 G) → (¬p174 G) → (¬p198 G) → (¬p206 G) → (¬p213 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h622 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p154 G) → (¬p162 G) → (¬p169 G) → (¬p175 G) → (¬p180 G) → (¬p199 G) → (¬p207 G) → (¬p214 G) → (¬p220 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h628 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p2 G) → (¬p59 G) → (¬p157 G) → (¬p165 G) → (¬p172 G) → (¬p178 G) → (¬p183 G) → (¬p187 G) → (¬p190 G) → (¬p192 G) → (¬p202 G) → (¬p210 G) → (¬p217 G) → (¬p223 G) → (¬p228 G) → (¬p232 G) → (¬p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=1) (j:=8) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h629 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p13 G) → (¬p59 G) → (¬p157 G) → (¬p165 G) → (¬p172 G) → (¬p178 G) → (¬p183 G) → (¬p187 G) → (¬p190 G) → (¬p192 G) → (¬p202 G) → (¬p210 G) → (¬p217 G) → (¬p223 G) → (¬p228 G) → (¬p232 G) → (¬p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=1) (j:=8) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h632 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p60 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p150 G) → (¬p151 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p155 G) → (¬p156 G) → (¬p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,v12,v11,v10,True.intro,True.intro⟩,⟨v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h634 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p69 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p73 G) → (¬p74 G) → (¬p75 G) → (¬p76 G) → (¬p159 G) → (¬p160 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → (¬p166 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h635 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p6 G) → (¬p69 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p73 G) → (¬p74 G) → (¬p75 G) → (¬p76 G) → (¬p159 G) → (¬p160 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → (¬p166 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h638 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p88 G) → (¬p89 G) → (¬p174 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p178 G) → (¬p179 G) → (¬p242 G) → (¬p250 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h640 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p90 G) → (¬p91 G) → (¬p92 G) → (¬p93 G) → (¬p94 G) → (¬p180 G) → (¬p181 G) → (¬p182 G) → (¬p183 G) → (¬p184 G) → (¬p243 G) → (¬p251 G) → (¬p258 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h647 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p12 G) → (¬p102 G) → (¬p103 G) → (¬p192 G) → (¬p193 G) → (¬p246 G) → (¬p254 G) → (¬p261 G) → (¬p267 G) → (¬p272 G) → (¬p276 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=2) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h648 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p104 G) → (¬p194 G) → (¬p247 G) → (¬p255 G) → (¬p262 G) → (¬p268 G) → (¬p273 G) → (¬p277 G) → (¬p280 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=8) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h650 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p3 G) → (¬p248 G) → (¬p256 G) → (¬p263 G) → (¬p269 G) → (¬p274 G) → (¬p278 G) → (¬p281 G) → (¬p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=2) (j:=9) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h655 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p6 G) → (¬p114 G) → (¬p115 G) → (¬p116 G) → (¬p117 G) → (¬p118 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p204 G) → (¬p205 G) → (¬p206 G) → (¬p207 G) → (¬p208 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p249 G) → (¬p250 G) → (¬p251 G) → (¬p252 G) → (¬p253 G) → (¬p254 G) → (¬p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v24,v23,v22,v21,v20,v19,v18,v17,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h663 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p10 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → (¬p230 G) → (¬p231 G) → (¬p232 G) → (¬p233 G) → (¬p275 G) → (¬p276 G) → (¬p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h665 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p11 G) → (¬p144 G) → (¬p145 G) → (¬p146 G) → (¬p234 G) → (¬p235 G) → (¬p236 G) → (¬p279 G) → (¬p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h667 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p12 G) → (¬p147 G) → (¬p148 G) → (¬p237 G) → (¬p238 G) → (¬p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h669 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p13 G) → (¬p149 G) → (¬p239 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 => missing_partner (i:=3) (j:=8) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h672 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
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

theorem h674 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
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

theorem h687 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 8 = 1)) → (G.a 2 = 1) → (¬ (G.x 1 + G.y 9 = G.x 3 + G.y 8)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=1) (j:=8) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 9=1 := G.bLast
    rw [show t=9 by omega]; assumption)
  exact v3 equal

theorem h688 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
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

theorem h701 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 7 = 1)) → (G.b 8 = 1) → (¬ (G.x 2 + G.y 9 = G.x 3 + G.y 7)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=7) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 9=1 := G.bLast
    rcases (show t=8 ∨ t=9 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h703 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 8 = 1)) → (¬ (G.x 2 + G.y 9 = G.x 3 + G.y 8)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=2) (j:=8) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 9=1 := G.bLast
    rw [show t=9 by omega]; assumption)
  exact v2 equal

theorem h716 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p288 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p288 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h720 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p291 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p294 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p300 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h727 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p298 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p298 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p300 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h731 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p300 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p302 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p306 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p306 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p308 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h742 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p308 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p312 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h744 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p310 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p310 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p314 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p314 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p316 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p316 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p318 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p318 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h760 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p322 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p322 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p326 G) → (¬p324 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h763 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p324 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p324 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p326 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p326 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h769 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p328 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h771 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p330 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p330 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p332 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p332 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p334 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p334 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p336 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p336 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p338 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p338 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p340 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p340 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p342 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p342 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p344 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p346 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p350 G) → (¬p348 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h796 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p348 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h797 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p348 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p350 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p350 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p352 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p352 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p356 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p360 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h808 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p358 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p360 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h810 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p290 G) → (¬p287 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h811 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p287 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h812 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p287 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p293 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h814 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p290 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h815 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p290 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p293 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p293 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p295 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p297 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p297 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p299 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p299 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p301 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p301 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h830 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p303 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case04x10K17

