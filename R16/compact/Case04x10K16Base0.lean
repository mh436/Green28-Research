import Case04x10K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K16

theorem h1 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬ (G.b 9 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h8 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠1) no.1

theorem h100 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h104 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h106 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h108 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h110 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h115 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h198 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h204 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h208 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h210 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h215 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h217 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h219 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h221 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h223 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h240 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h286 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h294 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h300 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h304 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h306 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 3 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h309 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠2) no.1

theorem h414 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h416 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h418 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h420 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h509 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 9 = 1) → (G.x 1 + G.y 9 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=9) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠1) no.1

theorem h514 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h516 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h533 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 0) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=0) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h553 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 1) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=1) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h570 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 2) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=2) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h584 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 3) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=3) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h595 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 4) → False := by
  intro v0
  obtain ⟨lo0,hi0⟩ := G.rank_window (i:=2) (j:=9) (by decide) (by decide)
  obtain ⟨lo1,hi1⟩ := G.rank_window (i:=3) (j:=4) (by decide) (by decide)
  have same := congrArg G.rank v0
  omega

theorem h676 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p3 G) → (¬p248 G) → (¬p256 G) → (¬p263 G) → (¬p269 G) → (¬p274 G) → (¬p278 G) → (¬p281 G) → (¬p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=2) (j:=9) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h693 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p12 G) → (¬p147 G) → (¬p148 G) → (¬p237 G) → (¬p238 G) → (¬p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=7) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h695 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p13 G) → (¬p149 G) → (¬p239 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 => missing_partner (i:=3) (j:=8) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h698 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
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

theorem h739 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p288 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p288 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h748 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p295 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p297 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h751 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p297 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p301 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p301 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p303 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h763 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p307 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p307 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p309 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p313 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p315 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p319 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p319 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p321 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p321 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p325 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p327 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p327 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p331 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p333 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p333 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p335 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p335 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p339 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p341 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p287 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p287 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p294 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h819 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p296 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p296 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h824 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p300 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p300 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h827 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p302 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p302 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h830 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p304 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h833 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p306 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h835 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p308 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p308 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h838 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p310 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h843 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p314 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h844 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p314 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p316 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h852 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p320 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h854 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p322 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p324 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p324 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p326 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p326 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p328 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p328 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p332 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p332 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h870 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p334 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p338 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p340 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h878 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p340 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p343 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p344 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p345 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p345 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h893 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p348 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p348 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h896 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p349 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p349 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p350 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h904 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p352 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h905 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p352 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p353 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p355 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h913 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p355 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p356 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p358 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p358 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p359 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p361 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p362 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h933 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p363 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p363 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h936 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p364 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p364 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h938 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p365 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p365 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p366 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p367 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p367 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p368 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h947 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p368 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h950 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p369 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h953 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p370 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p371 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=8) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p375 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p376 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p377 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h967 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p378 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p379 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h970 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p380 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p382 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h975 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p383 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p385 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h980 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p386 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p388 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h985 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p389 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p391 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h990 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p392 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h992 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p393 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h994 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p394 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h995 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p395 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p398 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=7) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1008 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p15 G) → (¬p288 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1087 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p24 G) → (¬p295 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1155 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p32 G) → (¬p301 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1158 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p32 G) → (p301 G) → (¬p303 G) → (p300 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1166 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p33 G) → (¬p307 G) → (p300 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1169 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p33 G) → (p307 G) → (¬p309 G) → (p302 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1213 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p39 G) → (¬p307 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1216 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p39 G) → (p307 G) → (¬p309 G) → (p306 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p45 G) → (p313 G) → (¬p315 G) → (p312 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1340 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p54 G) → (p325 G) → (¬p327 G) → (p324 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1351 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p55 G) → (p331 G) → (¬p333 G) → (p326 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1361 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p56 G) → (p337 G) → (¬p339 G) → (p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1367 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p57 G) → (p331 G) → (¬p333 G) → (p330 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1370 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p57 G) → (p333 G) → (¬p335 G) → (p332 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1378 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p58 G) → (p337 G) → (¬p339 G) → (p332 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p58 G) → (p339 G) → (¬p341 G) → (p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1389 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p59 G) → (p339 G) → (¬p341 G) → (p338 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1392 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p59 G) → (p341 G) → (p340 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1402 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p61 G) → (¬p295 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1479 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p70 G) → (¬p301 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1482 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p70 G) → (p301 G) → (¬p303 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1490 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p71 G) → (¬p307 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1493 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p71 G) → (p307 G) → (¬p309 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1560 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p79 G) → (p313 G) → (¬p315 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1721 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p98 G) → (p337 G) → (¬p339 G) → (p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1747 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p101 G) → (p337 G) → (¬p339 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p101 G) → (p339 G) → (¬p341 G) → (p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1764 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p103 G) → (p337 G) → (¬p339 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p103 G) → (p339 G) → (¬p341 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1775 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p104 G) → (p339 G) → (¬p341 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1778 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p104 G) → (p341 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1789 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p106 G) → (p295 G) → (¬p297 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1797 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p107 G) → (¬p301 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1800 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p107 G) → (p301 G) → (¬p303 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1808 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p108 G) → (¬p307 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1811 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p108 G) → (p307 G) → (¬p309 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1818 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p109 G) → (¬p313 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1827 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p110 G) → (¬p319 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1875 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p116 G) → (p307 G) → (¬p309 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1886 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p117 G) → (p313 G) → (¬p315 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p125 G) → (p319 G) → (¬p321 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2010 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p132 G) → (p325 G) → (¬p327 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2061 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p138 G) → (p331 G) → (¬p333 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p139 G) → (p337 G) → (¬p339 G) → (p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2105 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p143 G) → (p337 G) → (¬p339 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2108 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p143 G) → (p339 G) → (¬p341 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2133 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p146 G) → (p339 G) → (¬p341 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2136 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p146 G) → (p341 G) → (p395 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2144 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p147 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2149 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p148 G) → (p339 G) → (¬p341 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2152 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p148 G) → (p341 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2162 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p150 G) → (¬p294 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2323 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p168 G) → (p312 G) → (¬p314 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2546 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p194 G) → (p344 G) → (p371 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2548 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p195 G) → (p294 G) → (¬p296 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2556 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p196 G) → (¬p300 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2559 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p196 G) → (p300 G) → (¬p302 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2562 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p196 G) → (p302 G) → (¬p304 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p197 G) → (¬p306 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2570 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p197 G) → (p306 G) → (¬p308 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2577 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p198 G) → (¬p312 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2695 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p212 G) → (p308 G) → (¬p310 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2764 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p220 G) → (p320 G) → (¬p322 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2893 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p235 G) → (p338 G) → (¬p340 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2896 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p235 G) → (p340 G) → (p395 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2914 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p237 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2923 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p238 G) → (p398 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2924 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p238 G) → (p344 G) → (p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2933 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p239 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2934 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p240 G) → (¬p348 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2937 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p240 G) → (p348 G) → (¬p349 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2940 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p240 G) → (p349 G) → (¬p350 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2948 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p241 G) → (p351 G) → (¬p352 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3019 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p249 G) → (p352 G) → (¬p353 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3260 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p278 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3285 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p281 G) → (p372 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3296 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p282 G) → (p370 G) → (¬p371 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3299 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p282 G) → (p371 G) → (p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3305 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p283 G) → (p373 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3308 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p283 G) → (p374 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3316 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p284 G) → (p374 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3317 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (p284 G) → (p401 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3318 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (¬p284 G) → (p374 G) → (p401 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=9) (k:=3) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3319 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (¬ (G.x 0 + G.y 9 = G.x 2 + G.y 6)) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h3322 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 6) → (G.x 0 + G.y 8 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h3323 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_8 := G.yStrict (i:=4) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h3324 {s : Nat} (G : Grid 4 10 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

end Green28R16.Case04x10K16

