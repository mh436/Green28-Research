import Case05x09K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K17

theorem h1596 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p39 G) → (p428 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1599 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p39 G) → (p430 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1611 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p41 G) → (¬p412 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1612 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p41 G) → (p412 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p41 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1614 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p41 G) → (p412 G) → (¬p414 G) → (p411 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p41 G) → (p414 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1616 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p41 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p41 G) → (p414 G) → (¬p416 G) → (p413 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p41 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1639 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p43 G) → (p428 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1641 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p43 G) → (p428 G) → (¬p430 G) → (p415 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p44 G) → (p436 G) → (¬p438 G) → (p417 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1660 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p45 G) → (p420 G) → (¬p422 G) → (p419 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1663 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p45 G) → (p422 G) → (¬p424 G) → (p421 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p46 G) → (p428 G) → (¬p430 G) → (p421 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p46 G) → (p423 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1677 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p46 G) → (p430 G) → (¬p432 G) → (p423 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1687 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p47 G) → (p436 G) → (¬p438 G) → (p423 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1690 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p47 G) → (p438 G) → (¬p440 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1696 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p48 G) → (p428 G) → (¬p430 G) → (p427 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1697 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p48 G) → (p430 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1698 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p48 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1699 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p48 G) → (p430 G) → (¬p432 G) → (p429 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1700 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p48 G) → (p432 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1701 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p48 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1702 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p48 G) → (p432 G) → (¬p434 G) → (p431 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p48 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p49 G) → (p436 G) → (¬p438 G) → (p429 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1713 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p49 G) → (p438 G) → (¬p440 G) → (p431 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p49 G) → (p440 G) → (¬p442 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1721 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p50 G) → (p436 G) → (¬p438 G) → (p435 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p50 G) → (p438 G) → (¬p440 G) → (p437 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1727 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p50 G) → (p440 G) → (¬p442 G) → (p439 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1730 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p50 G) → (p442 G) → (p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1731 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p51 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1732 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p51 G) → (p378 G) → (¬p381 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1743 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p52 G) → (¬p388 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1744 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p52 G) → (p388 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1745 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p52 G) → (p447 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p52 G) → (p388 G) → (¬p390 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1747 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p52 G) → (p390 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p52 G) → (p448 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p52 G) → (p390 G) → (¬p392 G) → (p448 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1751 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p52 G) → (p449 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1756 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p53 G) → (¬p447 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1757 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p53 G) → (¬p396 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1768 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p54 G) → (¬p447 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1769 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p54 G) → (¬p448 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1781 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p55 G) → (¬p449 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1791 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p56 G) → (¬p449 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1792 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p56 G) → (¬p450 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1817 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p59 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1818 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p59 G) → (p388 G) → (¬p390 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1820 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p59 G) → (p451 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1829 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p60 G) → (¬p396 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1830 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p60 G) → (p396 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1831 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p60 G) → (p451 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1832 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p60 G) → (p396 G) → (¬p398 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1835 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p60 G) → (p398 G) → (¬p400 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1842 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p61 G) → (¬p451 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1843 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p61 G) → (¬p404 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1846 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p61 G) → (p404 G) → (¬p406 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1854 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p62 G) → (¬p451 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1855 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p62 G) → (¬p452 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1856 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p62 G) → (¬p412 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1859 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p62 G) → (p412 G) → (¬p414 G) → (p453 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1860 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p62 G) → (p414 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1872 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p63 G) → (p422 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1878 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p64 G) → (¬p454 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1881 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p64 G) → (p430 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1893 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p66 G) → (¬p396 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1897 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p66 G) → (p398 G) → (¬p400 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p67 G) → (¬p404 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1906 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p67 G) → (p404 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1907 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p67 G) → (p455 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1908 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p67 G) → (p404 G) → (¬p406 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1910 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p67 G) → (p456 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1911 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p67 G) → (p406 G) → (¬p408 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1918 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p68 G) → (¬p455 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1919 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p68 G) → (¬p412 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1920 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p68 G) → (p412 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1921 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p68 G) → (p456 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1922 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p68 G) → (p412 G) → (¬p414 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p68 G) → (p414 G) → (¬p416 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1935 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p69 G) → (p420 G) → (¬p422 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p70 G) → (p428 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1960 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p72 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1961 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p72 G) → (p404 G) → (¬p406 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1964 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p72 G) → (p406 G) → (¬p408 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1972 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p73 G) → (¬p412 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1974 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p73 G) → (p459 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1975 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p73 G) → (p412 G) → (¬p414 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1976 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p73 G) → (p414 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1977 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p73 G) → (p460 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1978 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p73 G) → (p414 G) → (¬p416 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p74 G) → (¬p420 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1989 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p74 G) → (p420 G) → (¬p422 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1992 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p74 G) → (p422 G) → (¬p424 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2000 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p75 G) → (p428 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2002 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p75 G) → (p428 G) → (¬p430 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2014 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p76 G) → (p436 G) → (¬p438 G) → (p462 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2019 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p77 G) → (p412 G) → (¬p414 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2022 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p77 G) → (p414 G) → (¬p416 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2024 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p77 G) → (p464 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p79 G) → (p428 G) → (¬p430 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2050 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p79 G) → (p430 G) → (¬p432 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p79 G) → (p432 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2060 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p80 G) → (p436 G) → (¬p438 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2063 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p80 G) → (p438 G) → (¬p440 G) → (p466 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2069 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p81 G) → (p467 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2070 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p81 G) → (p422 G) → (¬p424 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p81 G) → (p424 G) → (¬p426 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2075 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p81 G) → (p469 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2081 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p82 G) → (p428 G) → (¬p430 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2082 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p82 G) → (p430 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2083 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p82 G) → (p468 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2084 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p82 G) → (p430 G) → (¬p432 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2086 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p82 G) → (p469 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2087 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p82 G) → (p432 G) → (¬p434 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2095 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p83 G) → (p436 G) → (¬p438 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2098 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p83 G) → (p438 G) → (¬p440 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p83 G) → (p440 G) → (¬p442 G) → (p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2109 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p84 G) → (p472 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p85 G) → (p436 G) → (¬p438 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2121 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p85 G) → (p438 G) → (¬p440 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2124 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p85 G) → (p440 G) → (¬p442 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2127 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p85 G) → (p442 G) → (p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2129 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p86 G) → (p436 G) → (¬p438 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v3

theorem h2135 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p86 G) → (p440 G) → (¬p442 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p86 G) → (p442 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2140 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p87 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h2141 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p87 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2142 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p87 G) → (p381 G) → (¬p384 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2151 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p88 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2152 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p88 G) → (p388 G) → (¬p390 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2154 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p88 G) → (p483 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2163 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p89 G) → (¬p396 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2176 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p90 G) → (¬p483 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2177 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p90 G) → (¬p404 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2180 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p90 G) → (p404 G) → (¬p406 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2189 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p91 G) → (¬p484 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2190 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p91 G) → (¬p412 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2212 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p93 G) → (¬p486 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2227 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p95 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2228 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p95 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2231 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p95 G) → (p487 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2238 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p96 G) → (¬p396 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2239 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p96 G) → (p396 G) → (¬p398 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2241 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p96 G) → (p487 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2250 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p97 G) → (¬p404 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2252 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p97 G) → (p487 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2253 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p97 G) → (p404 G) → (¬p406 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2255 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p97 G) → (p488 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2256 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p97 G) → (p406 G) → (¬p408 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p98 G) → (¬p412 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2265 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p98 G) → (p412 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2267 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p98 G) → (p412 G) → (¬p414 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2270 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p98 G) → (p414 G) → (¬p416 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2278 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p99 G) → (p420 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p99 G) → (p420 G) → (¬p422 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p100 G) → (p428 G) → (¬p490 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2293 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p100 G) → (p430 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2306 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p102 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2316 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p103 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2317 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p103 G) → (p404 G) → (¬p406 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2320 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p103 G) → (p406 G) → (¬p408 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2328 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p104 G) → (¬p412 G) → (¬p491 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2330 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p104 G) → (p491 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p104 G) → (p412 G) → (¬p414 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p104 G) → (p414 G) → (¬p492 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p104 G) → (p492 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2334 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p104 G) → (p414 G) → (¬p416 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2336 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p104 G) → (p493 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p105 G) → (p420 G) → (¬p422 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2358 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p106 G) → (p428 G) → (¬p430 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2370 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p107 G) → (p436 G) → (¬p438 G) → (p494 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2375 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p108 G) → (¬p406 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2385 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p109 G) → (¬p412 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2386 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p109 G) → (p412 G) → (¬p414 G) → (¬p495 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2388 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p109 G) → (p495 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2389 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p109 G) → (p414 G) → (¬p416 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p109 G) → (p496 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2397 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p110 G) → (¬p420 G) → (¬p495 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2400 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p110 G) → (p420 G) → (¬p422 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p110 G) → (p422 G) → (¬p424 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2414 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p111 G) → (p428 G) → (¬p430 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2417 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p111 G) → (p430 G) → (¬p432 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2427 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p112 G) → (p436 G) → (¬p438 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2430 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p112 G) → (p438 G) → (¬p440 G) → (p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2437 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p113 G) → (p499 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2440 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p113 G) → (p500 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p114 G) → (p422 G) → (¬p424 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2451 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p114 G) → (p424 G) → (¬p426 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2459 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p115 G) → (p428 G) → (¬p430 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2461 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p115 G) → (p500 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2462 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p115 G) → (p430 G) → (¬p432 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2465 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p115 G) → (p432 G) → (¬p434 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p116 G) → (p436 G) → (¬p438 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p116 G) → (p438 G) → (¬p440 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2479 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p116 G) → (p440 G) → (¬p442 G) → (p502 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2496 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p118 G) → (p430 G) → (¬p432 G) → (p503 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2498 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p118 G) → (p504 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p118 G) → (p432 G) → (¬p434 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2510 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p119 G) → (p438 G) → (¬p440 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2513 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p119 G) → (p440 G) → (¬p442 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2516 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p119 G) → (p442 G) → (p506 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2527 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p120 G) → (p510 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2535 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p121 G) → (p440 G) → (¬p442 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2538 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p121 G) → (p442 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2548 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p122 G) → (p442 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2563 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p124 G) → (p390 G) → (¬p392 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2573 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p125 G) → (p396 G) → (¬p398 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2576 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p125 G) → (p398 G) → (¬p400 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2584 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p126 G) → (¬p404 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2587 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p126 G) → (p404 G) → (¬p406 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2590 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p126 G) → (p406 G) → (¬p408 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2598 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p127 G) → (¬p412 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2601 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p127 G) → (p412 G) → (¬p414 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2604 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p127 G) → (p414 G) → (¬p416 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2611 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p128 G) → (¬p420 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2614 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p128 G) → (p420 G) → (¬p422 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2623 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p129 G) → (¬p428 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2626 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p129 G) → (p428 G) → (¬p430 G) → (p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2634 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p130 G) → (¬p436 G) → (p522 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2641 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p131 G) → (¬p392 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2653 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p132 G) → (p523 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2663 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p133 G) → (p523 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2664 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p133 G) → (p406 G) → (¬p408 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2675 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p134 G) → (p412 G) → (¬p414 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2677 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p134 G) → (p524 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2678 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p134 G) → (p414 G) → (¬p416 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2680 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p134 G) → (p525 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p135 G) → (p420 G) → (¬p422 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2690 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p135 G) → (p422 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2692 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p135 G) → (p422 G) → (¬p424 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2700 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p136 G) → (p428 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p136 G) → (p428 G) → (¬p430 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p136 G) → (p430 G) → (¬p526 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2714 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p137 G) → (p436 G) → (¬p438 G) → (p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x09K17

