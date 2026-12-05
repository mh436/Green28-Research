import Case07x07K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x07K16

theorem h1433 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p15 G) → (¬p459 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1482 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p21 G) → (¬p466 G) → (¬p465 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1493 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p22 G) → (¬p472 G) → (p465 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1523 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p26 G) → (¬p472 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1526 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p26 G) → (p472 G) → (¬p474 G) → (p471 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1534 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p27 G) → (¬p478 G) → (p471 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1557 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p30 G) → (¬p478 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1560 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p30 G) → (p478 G) → (¬p480 G) → (p477 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1568 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p31 G) → (¬p484 G) → (p477 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1578 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p32 G) → (¬p490 G) → (p479 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1581 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p32 G) → (p490 G) → (¬p492 G) → (p481 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1584 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p33 G) → (¬p484 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1586 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p33 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1587 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p33 G) → (p484 G) → (¬p486 G) → (p483 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1590 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p33 G) → (p486 G) → (¬p488 G) → (p485 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1595 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p34 G) → (¬p490 G) → (p483 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1598 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p34 G) → (p490 G) → (¬p492 G) → (p485 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1601 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p34 G) → (p492 G) → (¬p494 G) → (p487 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1603 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p35 G) → (¬p490 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1606 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p35 G) → (p490 G) → (¬p492 G) → (p489 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p35 G) → (p492 G) → (¬p494 G) → (p491 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p35 G) → (p494 G) → (p493 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1613 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p36 G) → (¬p459 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1664 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p42 G) → (p466 G) → (¬p468 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1672 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p43 G) → (¬p472 G) → (¬p501 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1683 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p44 G) → (¬p478 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1715 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p48 G) → (¬p478 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1718 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p48 G) → (p478 G) → (¬p480 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1726 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p49 G) → (¬p484 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1736 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p50 G) → (¬p490 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1739 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p50 G) → (p490 G) → (¬p492 G) → (p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1751 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p52 G) → (¬p484 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1752 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p52 G) → (p484 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1754 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p52 G) → (p484 G) → (¬p486 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1757 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p52 G) → (p486 G) → (¬p488 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p53 G) → (¬p490 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1765 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p53 G) → (p490 G) → (¬p492 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1768 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p53 G) → (p492 G) → (¬p494 G) → (p509 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1779 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p55 G) → (¬p490 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1782 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p55 G) → (p490 G) → (¬p492 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1785 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p55 G) → (p492 G) → (¬p494 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1788 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p55 G) → (p494 G) → (p512 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1790 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p56 G) → (p490 G) → (¬p492 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1793 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p56 G) → (p492 G) → (¬p494 G) → (p513 G) → (¬p514 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p56 G) → (p494 G) → (p514 G) → (¬p515 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1798 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p57 G) → (¬p459 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1799 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p57 G) → (¬p462 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1807 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p58 G) → (p466 G) → (¬p468 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1815 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p59 G) → (¬p472 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1826 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p60 G) → (¬p478 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1858 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p64 G) → (p472 G) → (¬p474 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1866 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p65 G) → (¬p478 G) → (¬p522 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1877 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p66 G) → (¬p484 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1887 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p67 G) → (¬p490 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1890 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p67 G) → (p490 G) → (¬p492 G) → (p524 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1921 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p71 G) → (¬p490 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1924 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p71 G) → (p490 G) → (¬p492 G) → (p526 G) → (¬p527 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p71 G) → (p492 G) → (¬p494 G) → (p527 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1946 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p74 G) → (¬p490 G) → (¬p528 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1949 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p74 G) → (p490 G) → (¬p492 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p74 G) → (p492 G) → (¬p494 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1955 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p74 G) → (p494 G) → (p530 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1965 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p76 G) → (p490 G) → (¬p492 G) → (¬p531 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1968 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p76 G) → (p492 G) → (¬p494 G) → (p531 G) → (¬p532 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1971 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p76 G) → (p494 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1975 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p77 G) → (p492 G) → (¬p494 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h1978 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p77 G) → (p494 G) → (p534 G) → (¬p535 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1982 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p78 G) → (¬p462 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1983 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p78 G) → (¬p464 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2005 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p81 G) → (¬p478 G) → (¬p540 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2016 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p82 G) → (¬p484 G) → (p540 G) → (¬p541 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2026 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p83 G) → (¬p490 G) → (p541 G) → (¬p542 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2033 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p84 G) → (¬p468 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2034 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p84 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2039 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p85 G) → (¬p472 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2040 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p85 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2043 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p85 G) → (p543 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p86 G) → (¬p478 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2048 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p86 G) → (p478 G) → (¬p480 G) → (¬p543 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2050 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p86 G) → (p543 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p87 G) → (¬p484 G) → (¬p543 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2058 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p87 G) → (p543 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2059 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p87 G) → (p484 G) → (¬p486 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2061 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p87 G) → (p544 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p87 G) → (p486 G) → (¬p488 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p88 G) → (¬p490 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2070 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p88 G) → (p490 G) → (¬p492 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p88 G) → (p492 G) → (¬p494 G) → (p545 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2099 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p92 G) → (¬p490 G) → (¬p546 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2102 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p92 G) → (p490 G) → (¬p492 G) → (p546 G) → (¬p547 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2105 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p92 G) → (p492 G) → (¬p494 G) → (p547 G) → (¬p548 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2108 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p92 G) → (p494 G) → (p548 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2128 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p95 G) → (p492 G) → (¬p494 G) → (p549 G) → (¬p550 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2131 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p95 G) → (p494 G) → (p550 G) → (¬p551 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2186 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p103 G) → (¬p484 G) → (¬p561 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2197 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p104 G) → (¬p490 G) → (p561 G) → (¬p562 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2200 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p104 G) → (p490 G) → (¬p492 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2236 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p109 G) → (¬p490 G) → (¬p564 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2239 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p109 G) → (p490 G) → (¬p492 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p109 G) → (p492 G) → (¬p494 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2245 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p109 G) → (p494 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2269 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p113 G) → (p490 G) → (¬p492 G) → (¬p567 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2272 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p113 G) → (p492 G) → (¬p494 G) → (p567 G) → (¬p568 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2275 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p113 G) → (p494 G) → (p568 G) → (¬p569 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2293 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p116 G) → (p492 G) → (¬p494 G) → (¬p570 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h2296 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p116 G) → (p494 G) → (p570 G) → (¬p571 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2344 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p123 G) → (p480 G) → (¬p482 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2351 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p124 G) → (p484 G) → (¬p486 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2354 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p124 G) → (p486 G) → (¬p488 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2359 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p125 G) → (¬p490 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2362 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p125 G) → (p490 G) → (¬p492 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2365 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p125 G) → (p492 G) → (¬p494 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2368 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p125 G) → (p494 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2403 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p130 G) → (p492 G) → (¬p494 G) → (p585 G) → (¬p586 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2406 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p130 G) → (p494 G) → (p586 G) → (¬p587 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=6) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2532 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p147 G) → (¬p471 G) → (¬p501 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2573 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p152 G) → (¬p477 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2583 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p153 G) → (¬p504 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2584 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p153 G) → (¬p483 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2613 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p156 G) → (p485 G) → (¬p487 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2618 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p157 G) → (¬p489 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2621 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p157 G) → (p489 G) → (¬p491 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2634 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p159 G) → (¬p489 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2637 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p159 G) → (p489 G) → (¬p491 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2640 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p159 G) → (p491 G) → (¬p493 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2643 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p159 G) → (p493 G) → (p512 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2672 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p163 G) → (¬p471 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2757 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p173 G) → (p477 G) → (¬p479 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2765 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p174 G) → (¬p483 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2776 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p175 G) → (¬p489 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2779 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p175 G) → (p489 G) → (¬p491 G) → (p526 G) → (¬p527 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2782 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p175 G) → (p491 G) → (¬p493 G) → (p527 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2804 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p178 G) → (p489 G) → (¬p491 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2821 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p180 G) → (p489 G) → (¬p491 G) → (¬p531 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2824 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p180 G) → (p491 G) → (¬p493 G) → (p531 G) → (¬p532 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2827 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p180 G) → (p493 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2865 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p185 G) → (¬p477 G) → (¬p540 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2900 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p189 G) → (¬p473 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2903 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p189 G) → (p543 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2905 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p189 G) → (p544 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2907 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p190 G) → (¬p477 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2908 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p190 G) → (p477 G) → (¬p479 G) → (¬p543 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2910 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p190 G) → (p543 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p190 G) → (p544 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2915 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p190 G) → (p545 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2918 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p191 G) → (p543 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2927 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p192 G) → (¬p489 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2930 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p192 G) → (p489 G) → (¬p491 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2938 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p193 G) → (p495 G) → (¬p545 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2941 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p193 G) → (p496 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2963 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p196 G) → (p489 G) → (¬p491 G) → (p546 G) → (¬p547 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2966 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p196 G) → (p491 G) → (¬p493 G) → (p547 G) → (¬p548 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p196 G) → (p493 G) → (p548 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3055 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p207 G) → (¬p483 G) → (¬p561 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3061 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p207 G) → (p485 G) → (¬p487 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3066 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p208 G) → (¬p489 G) → (p561 G) → (¬p562 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3069 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p208 G) → (p489 G) → (¬p491 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3106 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p213 G) → (¬p489 G) → (¬p564 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3108 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p213 G) → (p564 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3109 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p213 G) → (p489 G) → (¬p491 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3110 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p213 G) → (p491 G) → (¬p565 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p213 G) → (p491 G) → (¬p493 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3115 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p213 G) → (p493 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3120 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p214 G) → (p495 G) → (¬p496 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3123 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p214 G) → (p496 G) → (¬p497 G) → (p566 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3152 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p218 G) → (p495 G) → (¬p496 G) → (p567 G) → (¬p568 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3155 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p218 G) → (p496 G) → (¬p497 G) → (p568 G) → (¬p569 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3158 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p218 G) → (p497 G) → (p569 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3181 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p221 G) → (p497 G) → (p571 G) → (¬p572 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3221 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p227 G) → (p479 G) → (¬p481 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3224 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p227 G) → (p481 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3228 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p228 G) → (p483 G) → (¬p485 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3231 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p228 G) → (p485 G) → (¬p487 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3234 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p228 G) → (p487 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3236 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p229 G) → (¬p489 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3239 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p229 G) → (p489 G) → (¬p491 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3242 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p229 G) → (p491 G) → (¬p493 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3245 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p229 G) → (p493 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3250 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p230 G) → (p495 G) → (¬p496 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3253 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p230 G) → (p496 G) → (¬p497 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3281 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p234 G) → (p491 G) → (¬p493 G) → (p585 G) → (¬p586 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3284 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p234 G) → (p493 G) → (p586 G) → (¬p587 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=6) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3295 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p235 G) → (p497 G) → (p587 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=6) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3419 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p252 G) → (¬p504 G) → (¬p522 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3460 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p257 G) → (¬p507 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3461 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p257 G) → (p507 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3462 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p257 G) → (p525 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3465 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p257 G) → (p526 G) → (¬p508 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3497 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p261 G) → (p510 G) → (¬p511 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3500 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p261 G) → (p511 G) → (¬p512 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3503 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p261 G) → (p512 G) → (p530 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3524 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p264 G) → (p513 G) → (¬p514 G) → (p531 G) → (¬p532 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3527 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p264 G) → (p514 G) → (¬p515 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3530 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p264 G) → (p515 G) → (p533 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3559 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p268 G) → (¬p504 G) → (¬p540 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3600 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p273 G) → (¬p504 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3611 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p274 G) → (p543 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3620 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p275 G) → (¬p510 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3623 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p275 G) → (p510 G) → (¬p511 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3629 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p276 G) → (¬p544 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3631 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p276 G) → (p513 G) → (¬p545 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3634 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p276 G) → (p514 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3640 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p277 G) → (p516 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3641 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p277 G) → (p517 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3806 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p296 G) → (p510 G) → (¬p511 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3809 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p296 G) → (p511 G) → (¬p512 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3812 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p296 G) → (p512 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3814 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p297 G) → (¬p513 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3817 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p297 G) → (p513 G) → (¬p514 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3820 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p297 G) → (p514 G) → (¬p515 G) → (p566 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3847 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p301 G) → (¬p513 G) → (¬p567 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h3850 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p301 G) → (p513 G) → (¬p514 G) → (p567 G) → (¬p568 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3853 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p301 G) → (p514 G) → (¬p515 G) → (p568 G) → (¬p569 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3856 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p301 G) → (p515 G) → (p569 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3864 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p302 G) → (p517 G) → (¬p518 G) → (p569 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3892 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p305 G) → (p518 G) → (p572 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3927 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p310 G) → (p505 G) → (¬p506 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3930 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p310 G) → (p506 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3934 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p311 G) → (p507 G) → (¬p508 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3937 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p311 G) → (p508 G) → (¬p509 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3940 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p311 G) → (p509 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3942 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p312 G) → (¬p510 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3945 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p312 G) → (p510 G) → (¬p511 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3948 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p312 G) → (p511 G) → (¬p512 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3951 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p312 G) → (p512 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3953 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p313 G) → (¬p513 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3956 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p313 G) → (p513 G) → (¬p514 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3959 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p313 G) → (p514 G) → (¬p515 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3966 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p314 G) → (p516 G) → (¬p517 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4002 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p318 G) → (p515 G) → (p587 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=6) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4141 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p336 G) → (¬p525 G) → (¬p543 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4143 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p336 G) → (p543 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4144 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p336 G) → (p525 G) → (¬p526 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4146 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p336 G) → (p544 G) → (¬p526 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4147 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p336 G) → (p526 G) → (¬p527 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4150 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p336 G) → (p527 G) → (p545 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4152 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p337 G) → (¬p528 G) → (p543 G) → (¬p544 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4153 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p337 G) → (p528 G) → (¬p544 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4155 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p337 G) → (p528 G) → (¬p529 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4156 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p337 G) → (p529 G) → (¬p545 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

end Green28R16.Case07x07K16

