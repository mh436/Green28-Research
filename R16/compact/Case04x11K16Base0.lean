import Case04x11K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x11K16

theorem h1 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬ (G.b 10 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h141 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h143 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h268 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h272 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h274 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h279 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h281 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h283 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h285 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h306 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 1 = 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=1) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠3) no.1

theorem h387 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h393 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 10 = 1) → (G.x 0 + G.y 10 = G.x 3 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=10) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h537 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.b 10 = 1) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=1) (j:=10) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠1) no.1

theorem h544 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠3) no.1

theorem h671 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (G.a 3 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠3) no.1

theorem h896 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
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

theorem h939 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p349 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p355 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p357 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h949 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p357 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h951 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p359 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p361 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p363 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p365 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p365 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h961 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p367 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p369 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p371 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p373 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p375 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p377 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p379 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p381 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h980 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p383 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p383 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p387 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=10) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p348 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1004 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p362 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1009 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p366 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p368 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1012 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p368 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p370 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1017 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p372 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1019 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p374 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p376 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1024 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p378 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p380 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1029 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p382 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p386 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h1039 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p390 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1044 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p392 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1047 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p393 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1052 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p395 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1057 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p397 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p399 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p400 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p401 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p402 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1072 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p403 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p404 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p405 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1080 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p406 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p407 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1092 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p412 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1093 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p413 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1096 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p415 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1099 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p417 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1102 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p419 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1105 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p421 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1108 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p423 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (p425 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p16 G) → (¬p349 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1315 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p43 G) → (p361 G) → (¬p363 G) → (p360 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1473 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p69 G) → (p385 G) → (¬p387 G) → (p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1478 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p70 G) → (p385 G) → (¬p387 G) → (p384 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1481 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p70 G) → (p387 G) → (p386 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1557 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p82 G) → (¬p357 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1560 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p82 G) → (p357 G) → (¬p359 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1807 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p122 G) → (p385 G) → (¬p387 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1818 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p124 G) → (p385 G) → (¬p387 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1821 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p124 G) → (p387 G) → (p407 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1826 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p125 G) → (p387 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1834 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p127 G) → (p353 G) → (¬p355 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1839 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p128 G) → (¬p357 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1842 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p128 G) → (p357 G) → (¬p359 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p129 G) → (¬p361 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1854 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p130 G) → (¬p365 G) → (p413 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=6) G cap (by decide) (by decide) (by decide))

theorem h1906 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p138 G) → (p361 G) → (¬p363 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2119 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p174 G) → (p385 G) → (¬p387 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2138 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p177 G) → (p387 G) → (p427 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=3) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2514 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p235 G) → (p389 G) → (p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=9) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2529 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p238 G) → (¬p360 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2861 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p291 G) → (¬p392 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2864 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬p291 G) → (p392 G) → (¬p393 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3221 {s : Nat} (G : Grid 4 11 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case04x11K16

