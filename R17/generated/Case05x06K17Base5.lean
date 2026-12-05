import Case05x06K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h1600 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p294 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1603 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p45 G) → (¬p212 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1604 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p45 G) → (p212 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1606 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p45 G) → (p212 G) → (¬p214 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p45 G) → (p214 G) → (¬p216 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p45 G) → (p216 G) → (¬p218 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p45 G) → (p218 G) → (¬p220 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p46 G) → (¬p226 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1628 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p46 G) → (p226 G) → (¬p228 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p46 G) → (p228 G) → (¬p230 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p46 G) → (p230 G) → (¬p232 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1637 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p46 G) → (p232 G) → (¬p234 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1643 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1644 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1645 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p47 G) → (p186 G) → (¬p188 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1647 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p295 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1648 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p47 G) → (p188 G) → (¬p190 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1649 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p190 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1650 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p296 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1651 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p47 G) → (p190 G) → (¬p192 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p297 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1656 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p298 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1659 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p299 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1661 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1662 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p47 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1663 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1664 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p48 G) → (p198 G) → (¬p200 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1665 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p200 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1666 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p295 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1667 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p48 G) → (p200 G) → (¬p202 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1668 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p202 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1669 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p296 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1670 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p48 G) → (p202 G) → (¬p204 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1671 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p204 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1672 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p297 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1673 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p48 G) → (p204 G) → (¬p206 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p206 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1675 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p298 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1676 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p48 G) → (p206 G) → (¬p208 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1678 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p299 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p300 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p48 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1684 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (¬p212 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1685 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p212 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1686 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p295 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1687 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p212 G) → (¬p214 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1688 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p214 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1689 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p296 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1690 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p214 G) → (¬p216 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1691 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p216 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1692 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p297 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1693 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p216 G) → (¬p218 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1694 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p218 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1695 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p298 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1696 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p218 G) → (¬p220 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1697 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p220 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1698 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p299 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1699 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p220 G) → (¬p222 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1700 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p222 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1701 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p300 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1702 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p49 G) → (p222 G) → (¬p224 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p49 G) → (p301 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (¬p226 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1710 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p226 G) → (¬p228 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1713 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p228 G) → (¬p230 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p230 G) → (¬p232 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1719 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p232 G) → (¬p234 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1722 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p234 G) → (¬p236 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1725 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p50 G) → (p236 G) → (¬p238 G) → (p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1727 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1728 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1731 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p302 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1732 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p51 G) → (p202 G) → (¬p204 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1733 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p204 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1734 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p303 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1735 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p51 G) → (p204 G) → (¬p206 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1736 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p206 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1737 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p304 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1740 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p305 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1743 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p306 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1745 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1746 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p51 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1747 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1748 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p212 G) → (¬p214 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1750 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p302 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1751 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p214 G) → (¬p216 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1752 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p216 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1753 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p303 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1754 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p216 G) → (¬p218 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1755 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p218 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1756 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p304 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1757 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p218 G) → (¬p220 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1759 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p305 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1760 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p220 G) → (¬p222 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p306 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p52 G) → (p222 G) → (¬p224 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p307 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1767 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p52 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1768 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (¬p226 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1771 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p226 G) → (¬p228 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1774 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p228 G) → (¬p230 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1777 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p230 G) → (¬p232 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1780 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p232 G) → (¬p234 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1783 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p234 G) → (¬p236 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1786 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p236 G) → (¬p238 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1789 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p53 G) → (p238 G) → (p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1790 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1791 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (¬p214 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1794 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p309 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1795 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p54 G) → (p216 G) → (¬p218 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1797 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p310 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p54 G) → (p218 G) → (¬p220 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p220 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p311 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1801 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p54 G) → (p220 G) → (¬p222 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1802 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p222 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1803 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p312 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1804 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p54 G) → (p222 G) → (¬p224 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1806 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p313 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p314 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1809 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p54 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1814 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p228 G) → (¬p230 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1817 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p230 G) → (¬p232 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1820 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p232 G) → (¬p234 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1823 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p234 G) → (¬p236 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1826 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p236 G) → (¬p238 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p55 G) → (p238 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1842 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p56 G) → (p234 G) → (¬p236 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1845 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p56 G) → (p236 G) → (¬p238 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1848 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p56 G) → (p238 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1854 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p57 G) → (p171 G) → (¬p174 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1872 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p58 G) → (p186 G) → (¬p188 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1875 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p58 G) → (p188 G) → (¬p190 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p58 G) → (p190 G) → (¬p192 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1891 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p59 G) → (p198 G) → (¬p200 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1894 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p59 G) → (p200 G) → (¬p202 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1897 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p59 G) → (p202 G) → (¬p204 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1900 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p59 G) → (p204 G) → (¬p206 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1911 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (¬p212 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1914 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p212 G) → (¬p214 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1917 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p214 G) → (¬p216 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1920 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p216 G) → (¬p218 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1923 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p218 G) → (¬p220 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1926 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p220 G) → (¬p222 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1929 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p60 G) → (p222 G) → (¬p224 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1934 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (¬p226 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1937 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p226 G) → (¬p228 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p228 G) → (¬p230 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1943 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p230 G) → (¬p232 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1946 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p232 G) → (¬p234 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1949 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p234 G) → (¬p236 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p61 G) → (p236 G) → (¬p238 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1954 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1955 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1956 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1959 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p337 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1962 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p338 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1965 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p339 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1968 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p340 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1970 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1971 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1972 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p62 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1973 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1974 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1977 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p337 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1978 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p63 G) → (p202 G) → (¬p204 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p338 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1981 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p63 G) → (p204 G) → (¬p206 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1983 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p339 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1984 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p63 G) → (p206 G) → (¬p208 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p340 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1987 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p63 G) → (p208 G) → (¬p210 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1989 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p341 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1991 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1992 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p63 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1993 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1996 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p337 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1997 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p64 G) → (p214 G) → (¬p216 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1998 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p216 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1999 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p338 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2000 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p64 G) → (p216 G) → (¬p218 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2001 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p218 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2002 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p339 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2003 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p64 G) → (p218 G) → (¬p220 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2004 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p220 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2005 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p340 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2006 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p64 G) → (p220 G) → (¬p222 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2007 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p222 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2008 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p341 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2009 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p64 G) → (p222 G) → (¬p224 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2011 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p342 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p64 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2017 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p226 G) → (¬p228 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p228 G) → (¬p230 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p230 G) → (¬p232 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p232 G) → (¬p234 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p234 G) → (¬p236 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p236 G) → (¬p238 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2035 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p65 G) → (p238 G) → (p343 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2036 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2037 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2038 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2041 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p344 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2044 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p345 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p346 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p347 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2052 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2053 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p349 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2054 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p66 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2055 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2056 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (¬p214 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2059 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p344 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p345 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2063 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p67 G) → (p218 G) → (¬p220 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2064 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p220 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2065 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p346 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p67 G) → (p220 G) → (¬p222 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p222 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p347 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2069 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p67 G) → (p222 G) → (¬p224 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p348 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p349 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2074 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p67 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2079 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p228 G) → (¬p230 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2082 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p230 G) → (¬p232 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2085 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p232 G) → (¬p234 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2088 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p234 G) → (¬p236 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2091 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p236 G) → (¬p238 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2094 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p68 G) → (p238 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2096 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2097 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (¬p214 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2098 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2101 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p351 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2104 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p352 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2107 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p353 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2110 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p354 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2113 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2114 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p69 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2123 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p70 G) → (p232 G) → (¬p234 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x06K17

