import Case03x12K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x12K17

theorem h1 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.b 11 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 1 = 1) → False := by
  intro v0
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 2=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption

theorem h15 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=5) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h18 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h21 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h24 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h27 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h30 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h33 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 11 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=11) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h44 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=6) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h47 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h50 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h53 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h56 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h59 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 11 = G.x 1 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=11) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h79 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h93 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=8) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h96 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h99 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h102 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 11 = G.x 1 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=11) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h116 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h130 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 1 + G.y 5) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=5) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h155 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h157 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h159 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h161 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h163 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h165 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 1 + G.y 10) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h168 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h170 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h172 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h174 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h176 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h189 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h214 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h225 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h236 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h255 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h271 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h304 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h306 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h312 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h316 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h318 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 10) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h321 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h323 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h325 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h340 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h343 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h352 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h366 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h369 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h389 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h392 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h409 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h412 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h426 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h429 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h443 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 1 + G.y 10 = G.x 2 + G.y 5) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=10) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=5) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h475 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h479 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 10 = 1) → (G.x 1 + G.y 11 = G.x 2 + G.y 10) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=10) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h483 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p5 G) → (¬p16 G) → (¬p82 G) → False :=
  fun v0 v1 v2 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h485 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p6 G) → (¬p17 G) → (¬p27 G) → (¬p83 G) → (¬p93 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h501 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p14 G) → (¬p25 G) → (¬p35 G) → (¬p44 G) → (¬p52 G) → (¬p59 G) → (¬p65 G) → (¬p70 G) → (¬p74 G) → (¬p77 G) → (¬p79 G) → (¬p91 G) → (¬p101 G) → (¬p110 G) → (¬p118 G) → (¬p125 G) → (¬p131 G) → (¬p136 G) → (¬p140 G) → (¬p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=10) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h504 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p2 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v11,v10,v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h507 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p5 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h510 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p2 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p150 G) → (¬p160 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h522 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p2 G) → (¬p79 G) → (¬p80 G) → (¬p156 G) → (¬p166 G) → (¬p175 G) → (¬p183 G) → (¬p190 G) → (¬p196 G) → (¬p201 G) → (¬p205 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=9) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h524 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p2 G) → (¬p81 G) → (¬p157 G) → (¬p167 G) → (¬p176 G) → (¬p184 G) → (¬p191 G) → (¬p197 G) → (¬p202 G) → (¬p206 G) → (¬p209 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=1) (j:=10) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h549 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p14 G) → (¬p147 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => missing_partner (i:=2) (j:=10) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h554 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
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

theorem h569 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 9 = 1)) → (G.b 10 = 1) → (¬ (G.x 1 + G.y 11 = G.x 2 + G.y 9)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=1) (j:=9) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 11=1 := G.bLast
    rcases (show t=10 ∨ t=11 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h571 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 10 = 1)) → (¬ (G.x 1 + G.y 11 = G.x 2 + G.y 10)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=1) (j:=10) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 2=1 := G.aLast
    rw [show t=2 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 11=1 := G.bLast
    rw [show t=11 by omega]; assumption)
  exact v2 equal

theorem h582 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p217 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p224 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p224 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p228 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p230 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p230 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p232 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h601 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p232 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p234 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p236 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p236 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p238 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p240 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p242 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p242 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p244 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p246 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p248 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p250 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p252 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p254 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p256 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h635 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p258 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p260 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p262 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p264 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p266 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p268 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p268 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p270 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p270 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p272 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=10) (k:=0) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p274 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=10) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p274 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=10) (k:=0) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p276 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=10) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p276 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=10) (k:=0) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p282 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=0) (j:=11) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p216 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p219 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p221 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p223 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p225 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p227 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p229 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p229 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p231 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p233 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p235 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p237 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p237 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p239 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p243 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p245 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h706 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p247 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p247 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p249 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p251 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p253 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p255 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h720 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p257 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p259 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p261 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p263 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h731 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p265 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p267 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p269 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p269 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p271 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p273 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h742 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p273 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p275 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p275 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p279 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=10) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p279 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=10) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h751 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p281 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=10) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p281 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=10) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p286 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p287 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p288 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p289 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p290 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p291 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h771 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p293 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p294 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h776 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p296 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p297 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p299 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p300 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p301 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p302 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p303 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p305 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p306 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p308 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h797 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p309 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p311 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p312 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p314 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=9) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p315 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=9) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h815 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p16 G) → (¬p217 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h827 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p17 G) → (p224 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h835 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p18 G) → (¬p219 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h844 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p19 G) → (¬p221 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h919 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p27 G) → (¬p224 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h931 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p28 G) → (p230 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h939 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p29 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h950 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p30 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 v1 (level_hi (i:=1) (j:=1) (n:=6) G cap (by decide) (by decide) (by decide))

theorem h1013 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p37 G) → (p230 G) → (¬p232 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1092 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p46 G) → (p236 G) → (¬p238 G) → (p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1101 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p47 G) → (p242 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1111 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p48 G) → (p248 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1120 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p49 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1267 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p67 G) → (p254 G) → (¬p256 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1295 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p70 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1327 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p74 G) → (p272 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1342 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p76 G) → (p266 G) → (¬p268 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1353 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p77 G) → (p272 G) → (¬p274 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p78 G) → (p278 G) → (¬p280 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1369 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p79 G) → (p272 G) → (¬p274 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p79 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1372 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p79 G) → (p274 G) → (¬p276 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1380 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p80 G) → (p278 G) → (¬p280 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1383 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p80 G) → (p280 G) → (¬p282 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=9) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1391 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p81 G) → (p280 G) → (¬p282 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=10) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1394 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p81 G) → (p282 G) → (p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=10) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=11) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1404 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p83 G) → (¬p224 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1415 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p84 G) → (¬p230 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1425 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p85 G) → (¬p236 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1434 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p86 G) → (¬p242 G) → (p288 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=6) G cap (by decide) (by decide) (by decide))

theorem h1501 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p93 G) → (p290 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1606 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p105 G) → (p242 G) → (¬p244 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p131 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1847 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p134 G) → (p260 G) → (¬p262 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p135 G) → (p266 G) → (¬p268 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1866 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p136 G) → (p272 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1869 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p136 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1902 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p140 G) → (p274 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1911 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p141 G) → (p278 G) → (¬p280 G) → (p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1927 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p143 G) → (p274 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1928 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p143 G) → (p311 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1931 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p143 G) → (p312 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1937 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p144 G) → (p278 G) → (¬p280 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p144 G) → (p280 G) → (¬p282 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1948 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p145 G) → (p314 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1950 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p145 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=10) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1957 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p146 G) → (p280 G) → (¬p282 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=9) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1960 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p146 G) → (p282 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=11) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1968 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p147 G) → (p282 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=10) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=11) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1973 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p148 G) → (p223 G) → (¬p225 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1981 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p149 G) → (¬p229 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1984 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p149 G) → (p229 G) → (¬p231 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1991 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p150 G) → (¬p235 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2086 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p160 G) → (p235 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2088 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p160 G) → (p235 G) → (¬p237 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2168 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p169 G) → (p235 G) → (¬p237 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2170 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p169 G) → (p293 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2179 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p170 G) → (p241 G) → (¬p243 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2401 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p196 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2422 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p199 G) → (p259 G) → (¬p261 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2433 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p200 G) → (p265 G) → (¬p267 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2441 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p201 G) → (p271 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2444 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p201 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2450 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p202 G) → (p277 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2475 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p205 G) → (p273 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

end Green28R16.Case03x12K17

