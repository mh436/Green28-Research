import Case07x08K16Atoms
import ExclusionTerms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x08K16

theorem h1 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬ (G.a 6 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬ (G.b 7 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h69 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h71 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h131 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h133 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h180 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h186 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h190 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 3≠0) no.1

theorem h339 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠6) no.1

theorem h341 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠6) no.1

theorem h342 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 6≠0) no.1

theorem h357 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 7 = 1) → (G.x 0 + G.y 7 = G.x 6 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=7) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 6≠0) no.1

theorem h661 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 4 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h663 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h665 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 1 + G.y 6 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 1≠6) no.1

theorem h914 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h918 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 2 + G.y 5 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠6) no.1

theorem h1103 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h1105 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠6) no.1

theorem h1228 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 4 + G.y 2 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 4≠6) no.1

theorem h1288 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (G.a 6 = 1) → (G.b 0 = 1) → (G.x 5 + G.y 1 = G.x 6 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=6) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 5≠6) no.1

theorem h1537 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p611 G) → (¬p615 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1541 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p615 G) → (¬p618 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1542 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p615 G) → (¬p619 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1547 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p619 G) → (¬p623 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1552 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p623 G) → (¬p627 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1554 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p625 G) → (¬p629 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1556 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p627 G) → (¬p630 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1557 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p627 G) → (¬p631 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1558 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p629 G) → (¬p632 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1559 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p629 G) → (¬p633 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1570 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p610 G) → (¬p614 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1575 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p614 G) → (¬p618 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1579 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p618 G) → (¬p642 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1580 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p618 G) → (¬p622 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1585 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p622 G) → (¬p626 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1587 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p624 G) → (¬p628 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1589 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p626 G) → (¬p646 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1592 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p628 G) → (¬p632 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1594 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p630 G) → (¬p648 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1596 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p632 G) → (¬p649 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1617 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p642 G) → (¬p658 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1619 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p643 G) → (¬p659 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1620 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p643 G) → (¬p645 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1625 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p645 G) → (¬p647 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1627 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p646 G) → (¬p662 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1629 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p647 G) → (¬p663 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1634 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p649 G) → (¬p665 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1640 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p652 G) → (¬p668 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1641 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p652 G) → (¬p654 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1646 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p654 G) → (¬p656 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1651 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p656 G) → (¬p658 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1653 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p657 G) → (¬p659 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1658 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p659 G) → (¬p661 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1667 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p663 G) → (¬p679 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1678 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p668 G) → (¬p684 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1716 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p684 G) → (¬p700 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=6) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1721 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p686 G) → (¬p702 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1754 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p700 G) → (¬p702 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=6) (j:=0) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1755 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (p701 G) → (¬p703 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=6) (j:=0) (k:=6) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1819 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p23 G) → (¬p611 G) → (¬p610 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1884 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p34 G) → (¬p619 G) → (¬p618 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1907 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p38 G) → (¬p623 G) → (¬p622 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1933 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p42 G) → (¬p631 G) → (p626 G) → (¬p628 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1936 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p42 G) → (p631 G) → (¬p633 G) → (p628 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1938 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p43 G) → (¬p631 G) → (¬p630 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1941 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p43 G) → (p631 G) → (¬p633 G) → (p630 G) → (¬p632 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p43 G) → (p633 G) → (p632 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2100 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p70 G) → (¬p631 G) → (¬p646 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h2103 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p70 G) → (p631 G) → (¬p633 G) → (p646 G) → (¬p647 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2106 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p70 G) → (p633 G) → (p647 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2111 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p71 G) → (p633 G) → (p648 G) → (¬p649 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2124 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p74 G) → (¬p615 G) → (¬p652 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2235 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p93 G) → (¬p631 G) → (p658 G) → (¬p659 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2238 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p93 G) → (p631 G) → (¬p633 G) → (p659 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2257 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p96 G) → (p633 G) → (p661 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2267 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p98 G) → (p633 G) → (p662 G) → (¬p663 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2613 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p160 G) → (p623 G) → (¬p625 G) → (¬p700 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2618 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p161 G) → (¬p627 G) → (¬p700 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2621 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p161 G) → (p627 G) → (¬p629 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2626 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p162 G) → (¬p631 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2629 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p162 G) → (p631 G) → (¬p633 G) → (p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2663 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p168 G) → (p631 G) → (¬p633 G) → (p702 G) → (¬p703 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=6) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2666 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p168 G) → (p633 G) → (p703 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=6) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3010 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p226 G) → (¬p622 G) → (¬p656 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3429 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p299 G) → (p622 G) → (¬p624 G) → (¬p700 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3434 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p300 G) → (¬p626 G) → (¬p700 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3437 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p300 G) → (p626 G) → (¬p628 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3440 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p300 G) → (p628 G) → (p701 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3442 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p301 G) → (¬p630 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3445 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p301 G) → (p630 G) → (¬p632 G) → (p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3477 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p307 G) → (p630 G) → (¬p632 G) → (p702 G) → (¬p703 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3480 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p307 G) → (p632 G) → (p703 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4081 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p410 G) → (p642 G) → (¬p643 G) → (¬p700 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4094 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p412 G) → (¬p646 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4097 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p412 G) → (p646 G) → (¬p647 G) → (p701 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4382 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p461 G) → (p665 G) → (p679 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4570 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p493 G) → (p656 G) → (¬p657 G) → (¬p700 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4575 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p494 G) → (¬p658 G) → (¬p700 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h4578 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p494 G) → (p658 G) → (¬p659 G) → (p700 G) → (¬p701 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4581 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p494 G) → (p659 G) → (p701 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h5063 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬p576 G) → (¬p686 G) → (¬p700 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=5) (j:=1) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h5233 {s : Nat} (G : Grid 7 8 s) (cap : s≤16) :
    (¬ (G.x 4 + G.y 2 = G.x 6 + G.y 0)) → (G.x 1 + G.y 6 = G.x 6 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_6 := G.xStrict (i:=4) (j:=6) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

end Green28R16.Case07x08K16

