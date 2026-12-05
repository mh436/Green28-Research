import Case05x05K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h1 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.a 2 = 1) → (G.a 3 = 1) → False := by
  intro v0 v1 v2
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 4=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h|h|h <;> subst t <;> assumption

theorem h6 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → False := by
  intro v0 v1 v2
  obtain ⟨t,ht,hbad⟩ := G.bFrac
  have lo := G.bZero
  have hi : G.b 4=1 := G.bLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h|h|h <;> subst t <;> assumption

theorem h7 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h8 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h9 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h10 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h11 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h12 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h13 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h15 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h16 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h17 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h18 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h19 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h21 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h25 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h27 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h28 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h29 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h30 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h31 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h32 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h33 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h35 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h36 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h37 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h38 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h39 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h41 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h42 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h43 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h45 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h47 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h49 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h50 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h51 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h52 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h53 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h55 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h56 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h57 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h58 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h59 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h61 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h63 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h65 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h68 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h70 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h72 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h73 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h75 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h77 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h78 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h79 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h81 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h82 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h83 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h85 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠0) no.1

theorem h87 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h88 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h90 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h92 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h94 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h95 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h96 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h97 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h98 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h99 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h101 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h102 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h103 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h104 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h105 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h106 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h107 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h108 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h109 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h110 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h111 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h112 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h113 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h114 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h115 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h116 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h117 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h118 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h119 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h120 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h121 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h122 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h123 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h124 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h125 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h126 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h128 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h130 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h132 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h134 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h136 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h137 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h138 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h139 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h140 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h142 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h143 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h144 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h145 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠1) no.1

theorem h146 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠4) no.1

theorem h147 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h148 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h149 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h150 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h152 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h154 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h155 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h156 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h157 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h158 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h159 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h161 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h162 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h163 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h164 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h165 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h166 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h168 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h170 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h172 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h174 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h175 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h176 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h177 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h178 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h179 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h180 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h181 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=3) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h182 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h183 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h184 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h185 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠2) no.1

theorem h186 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h188 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h190 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h192 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h194 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h195 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h196 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h197 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h198 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h199 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h200 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h201 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h202 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h203 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h204 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h205 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h206 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h210 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p7 G) → (¬p11 G) → (¬p21 G) → (¬p31 G) → (¬p41 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h212 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p8 G) → (¬p12 G) → (¬p15 G) → (¬p22 G) → (¬p25 G) → (¬p32 G) → (¬p35 G) → (¬p42 G) → (¬p45 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h214 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p9 G) → (¬p13 G) → (¬p16 G) → (¬p18 G) → (¬p23 G) → (¬p26 G) → (¬p28 G) → (¬p33 G) → (¬p36 G) → (¬p38 G) → (¬p43 G) → (¬p46 G) → (¬p48 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h217 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p2 G) → (¬p11 G) → (¬p12 G) → (¬p13 G) → (¬p14 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h219 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p2 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p51 G) → (¬p61 G) → (¬p71 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h220 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p7 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p51 G) → (¬p61 G) → (¬p71 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h221 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p2 G) → (¬p18 G) → (¬p19 G) → (¬p52 G) → (¬p55 G) → (¬p62 G) → (¬p65 G) → (¬p72 G) → (¬p75 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h222 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p8 G) → (¬p18 G) → (¬p19 G) → (¬p52 G) → (¬p55 G) → (¬p62 G) → (¬p65 G) → (¬p72 G) → (¬p75 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h223 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p2 G) → (¬p20 G) → (¬p53 G) → (¬p56 G) → (¬p58 G) → (¬p63 G) → (¬p66 G) → (¬p68 G) → (¬p73 G) → (¬p76 G) → (¬p78 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h224 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p9 G) → (¬p20 G) → (¬p53 G) → (¬p56 G) → (¬p58 G) → (¬p63 G) → (¬p66 G) → (¬p68 G) → (¬p73 G) → (¬p76 G) → (¬p78 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h225 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p2 G) → (¬p54 G) → (¬p57 G) → (¬p59 G) → (¬p60 G) → (¬p64 G) → (¬p67 G) → (¬p69 G) → (¬p70 G) → (¬p74 G) → (¬p77 G) → (¬p79 G) → (¬p80 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h227 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p3 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p24 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p54 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h229 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p3 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p81 G) → (¬p91 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h230 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p7 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p81 G) → (¬p91 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h231 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p3 G) → (¬p28 G) → (¬p29 G) → (¬p58 G) → (¬p59 G) → (¬p82 G) → (¬p85 G) → (¬p92 G) → (¬p95 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h232 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p8 G) → (¬p28 G) → (¬p29 G) → (¬p58 G) → (¬p59 G) → (¬p82 G) → (¬p85 G) → (¬p92 G) → (¬p95 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h233 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p3 G) → (¬p30 G) → (¬p60 G) → (¬p83 G) → (¬p86 G) → (¬p88 G) → (¬p93 G) → (¬p96 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h234 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p9 G) → (¬p30 G) → (¬p60 G) → (¬p83 G) → (¬p86 G) → (¬p88 G) → (¬p93 G) → (¬p96 G) → (¬p98 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h235 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p3 G) → (¬p84 G) → (¬p87 G) → (¬p89 G) → (¬p90 G) → (¬p94 G) → (¬p97 G) → (¬p99 G) → (¬p100 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h237 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p4 G) → (¬p31 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p81 G) → (¬p82 G) → (¬p83 G) → (¬p84 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h239 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p4 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p65 G) → (¬p66 G) → (¬p67 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h240 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p7 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p65 G) → (¬p66 G) → (¬p67 G) → (¬p85 G) → (¬p86 G) → (¬p87 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h241 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p4 G) → (¬p38 G) → (¬p39 G) → (¬p68 G) → (¬p69 G) → (¬p88 G) → (¬p89 G) → (¬p102 G) → (¬p105 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h242 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p8 G) → (¬p38 G) → (¬p39 G) → (¬p68 G) → (¬p69 G) → (¬p88 G) → (¬p89 G) → (¬p102 G) → (¬p105 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h243 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p4 G) → (¬p40 G) → (¬p70 G) → (¬p90 G) → (¬p103 G) → (¬p106 G) → (¬p108 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h244 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p9 G) → (¬p40 G) → (¬p70 G) → (¬p90 G) → (¬p103 G) → (¬p106 G) → (¬p108 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h245 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p4 G) → (¬p104 G) → (¬p107 G) → (¬p109 G) → (¬p110 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h250 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p7 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p75 G) → (¬p76 G) → (¬p77 G) → (¬p95 G) → (¬p96 G) → (¬p97 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h252 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p8 G) → (¬p48 G) → (¬p49 G) → (¬p78 G) → (¬p79 G) → (¬p98 G) → (¬p99 G) → (¬p108 G) → (¬p109 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=4) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h254 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p9 G) → (¬p50 G) → (¬p80 G) → (¬p100 G) → (¬p110 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=4) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h257 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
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

theorem h259 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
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

theorem h260 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 3 = 1) → (¬ (G.x 1 + G.y 4 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h261 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h262 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (¬ (G.x 1 + G.y 4 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rw [show t=4 by omega]; assumption)
  exact v4 equal

theorem h263 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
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

theorem h264 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 1 = 1)) → (G.a 3 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 2 + G.y 4 = G.x 4 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=2) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h265 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h266 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 3 = 1) → (G.b 3 = 1) → (¬ (G.x 2 + G.y 4 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h268 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.a 3 = 1) → (¬ (G.x 2 + G.y 4 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rw [show t=4 by omega]; assumption)
  exact v3 equal

theorem h269 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (¬ (G.x 0 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=3) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h270 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 1 = 1)) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 3 + G.y 4 = G.x 4 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=3) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h271 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=3) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h272 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (¬ (G.x 3 + G.y 4 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=3) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h274 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 3 = 1)) → (¬ (G.x 3 + G.y 4 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=3) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rw [show t=4 by omega]; assumption)
  exact v2 equal

theorem h296 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p114 G) → (¬p132 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h297 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p114 G) → (¬p133 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h298 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p120 G) → (¬p117 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h299 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p117 G) → (¬p134 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h300 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p117 G) → (¬p135 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h301 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p123 G) → (¬p120 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h302 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p120 G) → (¬p136 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h303 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p120 G) → (¬p137 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h304 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p126 G) → (¬p123 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h305 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p123 G) → (¬p138 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h306 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p123 G) → (¬p139 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h307 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p129 G) → (¬p126 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h308 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p126 G) → (¬p140 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h309 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p126 G) → (¬p141 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h311 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p129 G) → (¬p142 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h312 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p129 G) → (¬p143 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h313 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p131 G) → (¬p144 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h314 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p131 G) → (¬p145 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h316 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p133 G) → (¬p146 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h317 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p133 G) → (¬p147 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h318 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p137 G) → (¬p135 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h319 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p135 G) → (¬p148 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h320 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p135 G) → (¬p149 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h321 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p139 G) → (¬p137 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h322 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p137 G) → (¬p150 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h323 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p137 G) → (¬p151 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h324 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p141 G) → (¬p139 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h325 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p139 G) → (¬p152 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h326 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p139 G) → (¬p153 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h327 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p143 G) → (¬p141 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h328 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p141 G) → (¬p154 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h329 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p141 G) → (¬p155 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h330 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p145 G) → (¬p143 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

end Green28R16.Case05x05K16

