import Case03x11K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x11K17

theorem h1 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.b 10 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 1 = 1) → False := by
  intro v0
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 2=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h17 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h20 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h23 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h26 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h29 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h32 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h42 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h45 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h48 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h51 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h54 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h56 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h64 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h67 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h70 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h83 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h86 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h91 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h99 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h102 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h110 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h112 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h114 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h118 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h120 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h122 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h124 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h126 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h128 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h130 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h133 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h135 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h137 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h139 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h141 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h143 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h150 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h158 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h161 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h163 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h168 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h171 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h174 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h182 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h183 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h189 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h192 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h207 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h214 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h216 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h220 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h226 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h227 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h228 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h229 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h230 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h234 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h236 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h238 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h244 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h248 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h250 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h253 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h255 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h257 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h259 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h261 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h262 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h265 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h268 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h271 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h274 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h278 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h280 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h287 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h290 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h293 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h296 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h300 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h309 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h312 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h315 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h319 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h328 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h331 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h335 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h344 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h348 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h376 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h380 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p5 G) → (¬p15 G) → (¬p70 G) → False :=
  fun v0 v1 v2 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h382 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p6 G) → (¬p16 G) → (¬p25 G) → (¬p71 G) → (¬p80 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h384 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p7 G) → (¬p17 G) → (¬p26 G) → (¬p34 G) → (¬p72 G) → (¬p81 G) → (¬p89 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h386 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p8 G) → (¬p18 G) → (¬p27 G) → (¬p35 G) → (¬p42 G) → (¬p73 G) → (¬p82 G) → (¬p90 G) → (¬p97 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h388 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p9 G) → (¬p19 G) → (¬p28 G) → (¬p36 G) → (¬p43 G) → (¬p49 G) → (¬p74 G) → (¬p83 G) → (¬p91 G) → (¬p98 G) → (¬p104 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h396 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p13 G) → (¬p23 G) → (¬p32 G) → (¬p40 G) → (¬p47 G) → (¬p53 G) → (¬p58 G) → (¬p62 G) → (¬p65 G) → (¬p67 G) → (¬p78 G) → (¬p87 G) → (¬p95 G) → (¬p102 G) → (¬p108 G) → (¬p113 G) → (¬p117 G) → (¬p120 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=0) (j:=9) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h399 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h401 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p125 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h402 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p5 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p125 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h403 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p40 G) → (¬p41 G) → (¬p126 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h405 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p127 G) → (¬p136 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h406 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p7 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p127 G) → (¬p136 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h407 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p54 G) → (¬p128 G) → (¬p137 G) → (¬p145 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h409 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p129 G) → (¬p138 G) → (¬p146 G) → (¬p153 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h411 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p60 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p130 G) → (¬p139 G) → (¬p147 G) → (¬p154 G) → (¬p160 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h413 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p64 G) → (¬p65 G) → (¬p66 G) → (¬p131 G) → (¬p140 G) → (¬p148 G) → (¬p155 G) → (¬p161 G) → (¬p166 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=7) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h415 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p67 G) → (¬p68 G) → (¬p132 G) → (¬p141 G) → (¬p149 G) → (¬p156 G) → (¬p162 G) → (¬p167 G) → (¬p171 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=8) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h417 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p69 G) → (¬p133 G) → (¬p142 G) → (¬p150 G) → (¬p157 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=9) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h419 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p2 G) → (¬p134 G) → (¬p143 G) → (¬p151 G) → (¬p158 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p178 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=10) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h424 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p5 G) → (¬p80 G) → (¬p81 G) → (¬p82 G) → (¬p83 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p88 G) → (¬p135 G) → (¬p136 G) → (¬p137 G) → (¬p138 G) → (¬p139 G) → (¬p140 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,v12,v11,v10,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h426 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p6 G) → (¬p89 G) → (¬p90 G) → (¬p91 G) → (¬p92 G) → (¬p93 G) → (¬p94 G) → (¬p95 G) → (¬p96 G) → (¬p144 G) → (¬p145 G) → (¬p146 G) → (¬p147 G) → (¬p148 G) → (¬p149 G) → (¬p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h428 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p7 G) → (¬p97 G) → (¬p98 G) → (¬p99 G) → (¬p100 G) → (¬p101 G) → (¬p102 G) → (¬p103 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p155 G) → (¬p156 G) → (¬p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v14,v13,v12,v11,v10,v9,v8,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h430 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p8 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p108 G) → (¬p109 G) → (¬p159 G) → (¬p160 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h434 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p10 G) → (¬p115 G) → (¬p116 G) → (¬p117 G) → (¬p118 G) → (¬p170 G) → (¬p171 G) → (¬p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h436 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p11 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p174 G) → (¬p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=2) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h438 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p12 G) → (¬p122 G) → (¬p123 G) → (¬p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=2) (j:=8) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h440 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p13 G) → (¬p124 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => missing_partner (i:=2) (j:=9) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h443 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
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

theorem h445 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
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

theorem h460 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 9 = 1)) → (¬ (G.x 1 + G.y 10 = G.x 2 + G.y 9)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=1) (j:=9) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 10=1 := G.bLast
    rw [show t=10 by omega]; assumption)
  exact v2 equal

theorem h474 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p183 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h476 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p186 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p186 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p193 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p193 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p195 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h488 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p195 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h491 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p197 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p199 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h495 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p201 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p201 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p203 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p203 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p205 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p207 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p209 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p209 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h509 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p211 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p211 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p213 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p213 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p215 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h517 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p217 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p217 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p219 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h521 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p219 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p221 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p221 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p223 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h526 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p223 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p225 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h529 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p225 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p227 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h534 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p229 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p229 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p231 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p231 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p233 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h541 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p237 G) → (¬p235 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h543 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p235 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p237 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p237 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p239 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p241 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p243 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p245 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p247 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p247 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p249 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p251 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p253 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p253 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p255 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p255 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h576 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p261 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=10) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p182 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p182 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p185 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p185 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p188 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p190 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p192 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p192 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p194 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p194 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p196 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p196 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p198 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p200 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p202 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p202 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p204 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p204 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p206 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p210 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p210 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p212 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p212 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p214 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p218 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p218 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p220 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p220 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p222 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p226 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p228 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p228 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p230 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p230 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p232 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p234 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p236 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p236 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p238 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p238 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p240 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p242 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p244 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p246 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p246 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p248 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p250 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p252 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p254 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p254 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p256 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p258 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p260 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p262 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p268 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p269 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p271 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h700 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p270 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p271 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h703 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p272 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case03x11K17

