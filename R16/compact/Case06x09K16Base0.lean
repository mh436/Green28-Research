import Case06x09K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x09K16

theorem h1 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬ (G.a 5 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬ (G.b 8 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h90 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h92 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h172 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h240 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h246 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h250 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 3 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h346 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h348 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h350 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h352 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 7 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠5) no.1

theorem h384 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 5 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h396 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 8 = 1) → (G.x 0 + G.y 8 = G.x 5 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=8) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 5≠0) no.1

theorem h678 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 3 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h680 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠5) no.1

theorem h1092 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠5) no.1

theorem h1174 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.a 5 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 5 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=5) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠5) no.1

theorem h1444 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p571 G) → (¬p575 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1446 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p573 G) → (¬p577 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1448 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p575 G) → (¬p578 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1449 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p575 G) → (¬p579 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1451 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p577 G) → (¬p581 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1453 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p579 G) → (¬p582 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1454 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p579 G) → (¬p583 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1456 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p581 G) → (¬p585 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1458 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p583 G) → (¬p586 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1459 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p583 G) → (¬p587 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1460 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p585 G) → (¬p588 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1461 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p585 G) → (¬p589 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1464 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p589 G) → (¬p591 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1482 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p570 G) → (¬p574 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1484 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p572 G) → (¬p576 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1489 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p576 G) → (¬p580 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1491 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p578 G) → (¬p602 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1492 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p578 G) → (¬p582 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1494 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p580 G) → (¬p584 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1496 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p582 G) → (¬p604 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1499 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p584 G) → (¬p588 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1504 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p588 G) → (¬p591 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1534 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p602 G) → (¬p620 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1539 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p604 G) → (¬p622 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1541 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p605 G) → (¬p623 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1562 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p614 G) → (¬p632 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1565 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p615 G) → (¬p617 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1570 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p617 G) → (¬p619 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1575 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p619 G) → (¬p621 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1578 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p620 G) → (¬p622 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1580 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p621 G) → (¬p623 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1605 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p632 G) → (¬p650 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1639 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p647 G) → (¬p649 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1642 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p649 G) → (¬p651 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1645 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (p651 G) → (¬p653 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1795 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p37 G) → (¬p571 G) → (¬p570 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1876 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p50 G) → (p587 G) → (¬p589 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1881 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p51 G) → (p587 G) → (¬p589 G) → (p586 G) → (¬p588 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1884 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p51 G) → (p589 G) → (p588 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2093 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p86 G) → (p587 G) → (¬p589 G) → (p604 G) → (¬p605 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2275 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p117 G) → (p587 G) → (¬p589 G) → (p619 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2291 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p120 G) → (p587 G) → (¬p589 G) → (p620 G) → (¬p621 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2294 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p120 G) → (p589 G) → (p621 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2304 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p122 G) → (p589 G) → (p622 G) → (¬p623 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2529 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p163 G) → (p571 G) → (¬p573 G) → (¬p646 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2534 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p164 G) → (¬p575 G) → (¬p646 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2537 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p164 G) → (p575 G) → (¬p577 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2542 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p165 G) → (¬p579 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2549 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p166 G) → (¬p583 G) → (p647 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=5) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2630 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p180 G) → (p587 G) → (¬p589 G) → (p651 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2660 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p185 G) → (p589 G) → (p653 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3037 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p248 G) → (¬p574 G) → (¬p614 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3040 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p248 G) → (p574 G) → (¬p576 G) → (p614 G) → (¬p615 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3150 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p266 G) → (p591 G) → (p623 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3376 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p306 G) → (p570 G) → (¬p572 G) → (¬p646 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3381 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p307 G) → (¬p574 G) → (¬p646 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3384 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p307 G) → (p574 G) → (¬p576 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3468 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p322 G) → (p582 G) → (¬p584 G) → (p650 G) → (¬p651 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4444 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p485 G) → (¬p614 G) → (¬p646 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4447 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p485 G) → (p614 G) → (¬p615 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4664 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (¬p521 G) → (¬p632 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4879 {s : Nat} (G : Grid 6 9 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 8 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 8 = G.x 5 + G.y 3)) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

end Green28R16.Case06x09K16

