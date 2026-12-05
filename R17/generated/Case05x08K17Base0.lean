import Case05x08K17Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h1 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬ (G.a 4 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬ (G.b 7 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → False := by
  intro v0 v1 v2
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 4=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h9 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h10 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h12 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h19 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=0) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=1) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h22 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h24 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h32 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h34 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h35 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h36 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h42 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h44 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h50 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h52 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h53 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h54 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h56 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h58 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h60 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h62 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h64 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h65 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h66 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h67 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h68 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h69 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h71 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h76 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h78 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h79 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h80 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h81 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h82 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h83 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h84 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h88 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h91 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h92 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h94 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h96 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h98 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h100 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h102 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h104 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h106 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h110 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h112 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h114 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h116 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h118 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h122 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h123 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h125 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h127 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h129 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h132 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h134 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h136 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h138 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h139 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h140 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h141 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h142 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h144 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h148 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h150 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h152 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h154 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h158 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h160 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h162 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h166 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h168 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h172 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h174 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h177 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h179 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h181 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h185 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h188 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h195 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h196 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 5 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=5) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h197 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h198 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h199 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h200 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h207 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h208 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 6 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=6) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h209 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h210 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h218 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h224 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h228 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h230 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h232 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h233 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h235 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h244 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=1) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=2) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h247 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h248 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h260 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h283 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h285 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h287 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h289 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h290 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h291 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h292 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h294 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h295 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h296 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h303 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h305 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h313 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h315 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h323 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h329 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h331 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h335 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h337 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h341 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h343 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h346 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h348 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h350 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h352 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h354 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h356 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h358 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h360 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h362 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h364 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h366 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h367 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h368 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h369 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h370 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h372 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h374 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h376 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h378 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h379 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h384 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h385 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h386 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h387 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h388 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h391 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 6 = 1) → (G.x 1 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h393 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h394 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h397 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h398 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h399 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 1 = 1) → (G.b 7 = 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h401 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h402 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h404 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h405 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h413 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h416 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h418 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h420 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h428 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h430 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h454 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h456 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h457 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h459 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h461 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h463 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h465 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h467 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h469 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h471 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h473 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h475 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h477 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h479 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h482 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h485 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h487 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h489 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h492 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h495 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h497 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h499 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h500 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h503 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h505 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h506 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h507 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h509 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h510 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h511 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h512 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 2 = 1) → (G.b 7 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h513 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 6 = 1) → (G.x 2 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h515 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h517 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h519 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h521 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h523 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h525 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h526 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.x 3 + G.y 7 = G.x 4 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=3) (j:=7) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=4) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h530 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h532 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h534 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h536 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h538 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h542 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h544 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h548 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h552 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h554 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h556 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h560 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h561 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h562 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h565 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h566 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h569 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 7 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=7) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h570 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 7 = G.x 4 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h574 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p7 G) → (¬p14 G) → (¬p42 G) → (¬p70 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h576 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p8 G) → (¬p15 G) → (¬p21 G) → (¬p43 G) → (¬p49 G) → (¬p71 G) → (¬p77 G) → (¬p99 G) → (¬p105 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h578 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p9 G) → (¬p16 G) → (¬p22 G) → (¬p27 G) → (¬p44 G) → (¬p50 G) → (¬p55 G) → (¬p72 G) → (¬p78 G) → (¬p83 G) → (¬p100 G) → (¬p106 G) → (¬p111 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h580 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p10 G) → (¬p17 G) → (¬p23 G) → (¬p28 G) → (¬p32 G) → (¬p45 G) → (¬p51 G) → (¬p56 G) → (¬p60 G) → (¬p73 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p101 G) → (¬p107 G) → (¬p112 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h582 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p11 G) → (¬p18 G) → (¬p24 G) → (¬p29 G) → (¬p33 G) → (¬p36 G) → (¬p46 G) → (¬p52 G) → (¬p57 G) → (¬p61 G) → (¬p64 G) → (¬p74 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p102 G) → (¬p108 G) → (¬p113 G) → (¬p117 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h584 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p12 G) → (¬p19 G) → (¬p25 G) → (¬p30 G) → (¬p34 G) → (¬p37 G) → (¬p39 G) → (¬p47 G) → (¬p53 G) → (¬p58 G) → (¬p62 G) → (¬p65 G) → (¬p67 G) → (¬p75 G) → (¬p81 G) → (¬p86 G) → (¬p90 G) → (¬p93 G) → (¬p95 G) → (¬p103 G) → (¬p109 G) → (¬p114 G) → (¬p118 G) → (¬p121 G) → (¬p123 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 => missing_partner (i:=0) (j:=6) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v24),(Ne.symm v23),(Ne.symm v22),(Ne.symm v21),(Ne.symm v20),(Ne.symm v19),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h587 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p2 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → (¬p19 G) → (¬p20 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v7,v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h589 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p2 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p126 G) → (¬p154 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h590 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p7 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p126 G) → (¬p154 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

end Green28R16.Case05x08K17

