import EqualityRules

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case04x05K16

theorem h1 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 4 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h5 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.a 2 = 1) → False := by
  intro v0 v1
  obtain ⟨t,ht,hbad⟩ := G.aFrac
  have lo := G.aZero
  have hi : G.a 3=1 := G.aLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption

theorem h6 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → False := by
  intro v0 v1 v2
  obtain ⟨t,ht,hbad⟩ := G.bFrac
  have lo := G.bZero
  have hi : G.b 4=1 := G.bLast
  apply hbad
  rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h|h|h <;> subst t <;> assumption

theorem h10 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h11 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h13 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h15 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h17 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h19 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h21 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h23 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h25 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h30 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h35 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h37 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h39 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h41 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h43 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h45 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h50 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h52 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h58 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h59 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h63 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h65 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 4 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h68 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h70 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h75 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=2) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h76 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h77 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h79 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h81 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 3 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=3) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h82 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h83 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h85 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h88 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h90 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h92 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h94 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h96 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h98 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h99 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h100 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h102 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h103 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 4 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=4) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h104 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h108 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h110 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h112 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h114 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h116 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h118 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h122 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h124 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h125 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 4 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=4) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠2) no.1

theorem h126 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h132 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=1 ∧ l=1) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm

theorem h134 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=0) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=0) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=1 ∧ l=0) ∨ (k=1 ∧ l=1) ∨ (k=1 ∧ l=2) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) ∨ (k=3 ∧ l=2) by omega) with h|h|h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v8 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v9 e.symm

theorem h137 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=0) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=0) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=1) ∨ (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e

theorem h139 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h140 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h141 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm

theorem h142 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm

theorem h143 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=3) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=1) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) ∨ (k=3 ∧ l=2) by omega) with h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e.symm

theorem h144 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=1) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=1) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=2 ∧ l=0) ∨ (k=2 ∧ l=1) ∨ (k=2 ∧ l=2) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) ∨ (k=3 ∧ l=2) by omega) with h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e.symm

theorem h149 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e.symm

theorem h150 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=2) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=3 ∧ l=0) by omega) with h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e.symm

theorem h151 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=2) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e.symm

theorem h153 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 0)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=3) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=1 ∧ l=4) ∨ (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) ∨ (k=3 ∧ l=2) by omega) with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e.symm

theorem h155 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 0)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=2) (j:=4) (by decide) (by decide) (Or.inl v0)
  have where_ := G.cross (i:=2) (j:=4) (by decide) (by decide) hk hl ki e
  rcases (show (k=3 ∧ l=0) ∨ (k=3 ∧ l=1) ∨ (k=3 ∧ l=2) ∨ (k=3 ∧ l=3) by omega) with h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e.symm
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e.symm

theorem h160 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=3) (j:=1) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=3) (j:=1) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=2) ∨ (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=2) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=2 ∧ l=2) ∨ (k=2 ∧ l=3) ∨ (k=2 ∧ l=4) by omega) with h|h|h|h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v7 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v8 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v9 e

theorem h162 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=3) (j:=2) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=3) (j:=2) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=3) ∨ (k=0 ∧ l=4) ∨ (k=1 ∧ l=3) ∨ (k=1 ∧ l=4) ∨ (k=2 ∧ l=3) ∨ (k=2 ∧ l=4) by omega) with h|h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v4 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v5 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v6 e

theorem h164 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 3)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 3)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  obtain ⟨k,l,hk,hl,ki,e⟩ := G.mate (i:=3) (j:=3) (by decide) (by decide) (Or.inr v0)
  have where_ := G.cross (i:=3) (j:=3) (by decide) (by decide) hk hl ki e
  rcases (show (k=0 ∧ l=4) ∨ (k=1 ∧ l=4) ∨ (k=2 ∧ l=4) by omega) with h|h|h
  · obtain ⟨rfl,rfl⟩ := h
    exact v1 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v2 e
  · obtain ⟨rfl,rfl⟩ := h
    exact v3 e

theorem h167 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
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

theorem h169 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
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

theorem h170 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.a 2 = 1) → (G.b 3 = 1) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h175 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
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

theorem h176 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h178 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 4=1 := G.bLast
    rw [show t=4 by omega]; assumption)
  exact v2 equal

theorem h183 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h186 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h187 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h188 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h189 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h192 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h193 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h196 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h203 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h204 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h208 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h209 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h210 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h211 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h212 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h214 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h215 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h216 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h218 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h219 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h220 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h221 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h222 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h223 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h227 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h229 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h233 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h234 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h235 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h238 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h239 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h240 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h241 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h243 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h246 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h253 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h258 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h261 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h262 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h263 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h266 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h269 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h275 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h278 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h279 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h281 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h282 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h283 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h284 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h285 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h286 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h288 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h289 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h290 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h293 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h299 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h302 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h305 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h309 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h310 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h311 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h312 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h313 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h316 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h317 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h325 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h326 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h327 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h329 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h330 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h331 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h332 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h335 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h336 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h337 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h338 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h339 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h340 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h343 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h344 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h345 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h346 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h350 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h354 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  omega

theorem h359 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h360 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h362 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h363 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h366 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h367 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h368 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h372 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h10 G cap v0 w0 v1

theorem h373 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h11 G cap w0 v0 v1

theorem h375 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h13 G cap w0 w1 v0

theorem h376 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h15 G cap w0 v0 v1

theorem h377 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h17 G cap w0 v0 v1

theorem h378 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h19 G cap w0 w1 v0

theorem h379 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h21 G cap w0 v0 v1

end Green28R16.Case04x05K16

