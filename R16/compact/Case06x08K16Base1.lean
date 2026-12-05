import Case06x08K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x08K16

theorem h1495 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p28 G) → (p451 G) → (¬p453 G) → (p450 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1503 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p29 G) → (¬p457 G) → (p450 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1533 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p33 G) → (¬p457 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1536 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p33 G) → (p457 G) → (¬p459 G) → (p456 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1539 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p33 G) → (p459 G) → (¬p461 G) → (p458 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p34 G) → (¬p463 G) → (p456 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1547 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p34 G) → (p463 G) → (¬p465 G) → (p458 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p37 G) → (¬p463 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1570 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p37 G) → (p463 G) → (¬p465 G) → (p462 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1573 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p37 G) → (p465 G) → (¬p467 G) → (p464 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1588 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p39 G) → (¬p475 G) → (p464 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1591 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p39 G) → (p475 G) → (¬p477 G) → (p466 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1597 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p40 G) → (p469 G) → (¬p471 G) → (p468 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p41 G) → (¬p475 G) → (p468 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1608 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p41 G) → (p475 G) → (¬p477 G) → (p470 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1611 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p41 G) → (p477 G) → (¬p479 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1613 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p42 G) → (¬p475 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1616 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p42 G) → (p475 G) → (¬p477 G) → (p474 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p42 G) → (p477 G) → (¬p479 G) → (p476 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1622 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p42 G) → (p479 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1623 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p43 G) → (¬p438 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1690 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p51 G) → (¬p451 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1693 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p51 G) → (p451 G) → (¬p453 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p52 G) → (¬p457 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1740 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p57 G) → (¬p457 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1743 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p57 G) → (p457 G) → (¬p459 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1746 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p57 G) → (p459 G) → (¬p461 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1751 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p58 G) → (¬p463 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1754 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p58 G) → (p463 G) → (¬p465 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1786 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p62 G) → (p463 G) → (¬p465 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1789 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p62 G) → (p465 G) → (¬p467 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1804 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p64 G) → (¬p475 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1807 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p64 G) → (p475 G) → (¬p477 G) → (p494 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1830 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p67 G) → (¬p475 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1833 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p67 G) → (p475 G) → (¬p477 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1836 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p67 G) → (p477 G) → (¬p479 G) → (p497 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1850 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p69 G) → (p475 G) → (¬p477 G) → (p498 G) → (¬p499 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1853 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p69 G) → (p477 G) → (¬p479 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p69 G) → (p479 G) → (p500 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1861 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p70 G) → (p477 G) → (¬p479 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1864 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p70 G) → (p479 G) → (p502 G) → (¬p503 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1866 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p71 G) → (¬p438 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1867 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p71 G) → (¬p441 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1883 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p73 G) → (¬p451 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1894 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p74 G) → (¬p457 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1941 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p80 G) → (¬p457 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1942 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p80 G) → (p457 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1944 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p80 G) → (p457 G) → (¬p459 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1946 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p80 G) → (p511 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1947 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p80 G) → (p459 G) → (¬p461 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p81 G) → (¬p463 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1955 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p81 G) → (p463 G) → (¬p465 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1992 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p86 G) → (¬p463 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1995 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p86 G) → (p463 G) → (¬p465 G) → (p513 G) → (¬p514 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1998 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p86 G) → (p465 G) → (¬p467 G) → (p514 G) → (¬p515 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2013 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p88 G) → (¬p475 G) → (p514 G) → (¬p515 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2016 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p88 G) → (p475 G) → (¬p477 G) → (p515 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2047 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p92 G) → (¬p475 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2050 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p92 G) → (p475 G) → (¬p477 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2053 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p92 G) → (p477 G) → (¬p479 G) → (p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2075 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p95 G) → (p475 G) → (¬p477 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2078 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p95 G) → (p477 G) → (¬p479 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2081 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p95 G) → (p479 G) → (p521 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2094 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p97 G) → (p477 G) → (¬p479 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2097 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p97 G) → (p479 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2104 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p98 G) → (p479 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2109 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p99 G) → (¬p443 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2123 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p101 G) → (p451 G) → (¬p453 G) → (¬p531 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2131 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p102 G) → (¬p457 G) → (¬p531 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2142 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p103 G) → (¬p463 G) → (p531 G) → (¬p532 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2189 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p109 G) → (¬p463 G) → (¬p534 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2192 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p109 G) → (p463 G) → (¬p465 G) → (p534 G) → (¬p535 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p111 G) → (¬p475 G) → (p535 G) → (¬p536 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2213 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p111 G) → (p475 G) → (¬p477 G) → (p536 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2254 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p116 G) → (p475 G) → (¬p477 G) → (p538 G) → (¬p539 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2257 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p116 G) → (p477 G) → (¬p479 G) → (p539 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2289 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p120 G) → (p477 G) → (¬p479 G) → (p541 G) → (¬p542 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2315 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p123 G) → (p479 G) → (p544 G) → (¬p545 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2355 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p129 G) → (p453 G) → (¬p455 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2362 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p130 G) → (p457 G) → (¬p459 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2365 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p130 G) → (p459 G) → (¬p461 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2370 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p131 G) → (¬p463 G) → (¬p555 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2373 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p131 G) → (p463 G) → (¬p465 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2376 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p131 G) → (p465 G) → (¬p467 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2381 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p132 G) → (¬p469 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2384 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p132 G) → (p469 G) → (¬p471 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p133 G) → (¬p475 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2394 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p133 G) → (p475 G) → (¬p477 G) → (p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2423 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p137 G) → (p465 G) → (¬p467 G) → (p558 G) → (¬p559 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2431 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p138 G) → (p469 G) → (¬p471 G) → (p558 G) → (¬p559 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2442 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p139 G) → (p475 G) → (¬p477 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2445 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p139 G) → (p477 G) → (¬p479 G) → (p560 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2484 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p144 G) → (p477 G) → (¬p479 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2487 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p144 G) → (p479 G) → (p563 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2517 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p148 G) → (p479 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2620 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p162 G) → (¬p450 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2623 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p162 G) → (p450 G) → (¬p452 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2631 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p163 G) → (¬p456 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2680 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p169 G) → (¬p462 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2683 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p169 G) → (p462 G) → (¬p464 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2684 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p169 G) → (p464 G) → (¬p491 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2713 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p173 G) → (p462 G) → (¬p464 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2716 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p173 G) → (p464 G) → (¬p466 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2747 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p177 G) → (p468 G) → (¬p470 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2750 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p177 G) → (p470 G) → (¬p472 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2753 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p177 G) → (p472 G) → (p497 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2796 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p182 G) → (p481 G) → (¬p482 G) → (p502 G) → (¬p503 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2797 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p182 G) → (p482 G) → (¬p503 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2798 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p182 G) → (p503 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2799 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p182 G) → (p482 G) → (p503 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2867 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p191 G) → (¬p456 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2931 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p198 G) → (p468 G) → (¬p470 G) → (p514 G) → (¬p515 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p198 G) → (p470 G) → (¬p472 G) → (p515 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2966 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p202 G) → (p470 G) → (¬p472 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3030 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p209 G) → (p481 G) → (¬p482 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3033 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p209 G) → (p482 G) → (p524 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3041 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p210 G) → (p482 G) → (p526 G) → (¬p527 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3052 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p212 G) → (p450 G) → (¬p452 G) → (¬p531 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3121 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p220 G) → (p462 G) → (¬p464 G) → (p534 G) → (¬p535 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p220 G) → (p464 G) → (¬p466 G) → (p535 G) → (¬p536 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3175 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p226 G) → (p470 G) → (¬p472 G) → (p538 G) → (¬p539 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3178 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p226 G) → (p472 G) → (p539 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3258 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p235 G) → (p482 G) → (p545 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3293 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p240 G) → (p452 G) → (¬p454 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3300 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p241 G) → (p456 G) → (¬p458 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3303 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p241 G) → (p458 G) → (¬p460 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3308 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p242 G) → (¬p462 G) → (¬p555 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3311 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p242 G) → (p462 G) → (¬p464 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3314 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p242 G) → (p464 G) → (¬p466 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3317 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p242 G) → (p466 G) → (p557 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3319 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p243 G) → (¬p468 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3322 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p243 G) → (p468 G) → (¬p470 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3325 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p243 G) → (p470 G) → (¬p472 G) → (p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3329 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p244 G) → (¬p474 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3332 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p244 G) → (p474 G) → (¬p476 G) → (p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3369 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p249 G) → (p468 G) → (¬p470 G) → (p558 G) → (¬p559 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3371 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p249 G) → (p559 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3372 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p249 G) → (p470 G) → (¬p472 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3380 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p250 G) → (p474 G) → (¬p476 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3383 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p250 G) → (p476 G) → (¬p478 G) → (p560 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3423 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p255 G) → (p476 G) → (¬p478 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3426 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p255 G) → (p478 G) → (p563 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3469 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p260 G) → (p482 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3500 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p264 G) → (p572 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3508 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p265 G) → (p572 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3515 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p266 G) → (p575 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3516 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p267 G) → (¬p486 G) → (¬p507 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3664 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p285 G) → (¬p495 G) → (¬p516 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3667 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p285 G) → (p495 G) → (¬p496 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3704 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p289 G) → (p499 G) → (¬p500 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3707 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p289 G) → (p500 G) → (p521 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3753 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p294 G) → (p506 G) → (p527 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3987 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p321 G) → (p506 G) → (p548 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3999 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p323 G) → (p487 G) → (¬p488 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4006 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p324 G) → (p489 G) → (¬p490 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4009 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p324 G) → (p490 G) → (¬p491 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4014 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p325 G) → (¬p492 G) → (¬p555 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4017 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p325 G) → (p492 G) → (¬p493 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4020 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p325 G) → (p493 G) → (¬p494 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4023 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p325 G) → (p494 G) → (p557 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4025 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p326 G) → (¬p495 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4028 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p326 G) → (p495 G) → (¬p496 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4031 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p326 G) → (p496 G) → (¬p497 G) → (p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4035 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p327 G) → (¬p498 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4078 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p332 G) → (p496 G) → (¬p497 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4081 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p332 G) → (p497 G) → (p560 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4140 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p339 G) → (p502 G) → (¬p503 G) → (p563 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4220 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p348 G) → (p572 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4229 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p349 G) → (p572 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4237 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p350 G) → (p575 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4238 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p351 G) → (¬p510 G) → (¬p531 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4345 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p364 G) → (¬p516 G) → (¬p537 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h4348 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p364 G) → (p516 G) → (¬p517 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4351 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p364 G) → (p517 G) → (¬p518 G) → (p538 G) → (¬p539 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4354 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p364 G) → (p518 G) → (p539 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4456 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p376 G) → (p527 G) → (p548 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4477 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p379 G) → (p510 G) → (¬p511 G) → (¬p555 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4480 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p379 G) → (p511 G) → (¬p512 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4485 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p380 G) → (¬p513 G) → (¬p555 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4488 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p380 G) → (p513 G) → (¬p514 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4491 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p380 G) → (p514 G) → (¬p515 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4494 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p380 G) → (p515 G) → (p557 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4496 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p381 G) → (¬p516 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4499 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p381 G) → (p516 G) → (¬p517 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4502 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p381 G) → (p517 G) → (¬p518 G) → (p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4506 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p382 G) → (¬p519 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4549 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p387 G) → (p517 G) → (¬p518 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4645 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p398 G) → (p524 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4681 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p402 G) → (p527 G) → (p569 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4699 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p404 G) → (p572 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4709 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p405 G) → (p530 G) → (p572 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=7) (k:=5) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4718 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p406 G) → (p575 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4719 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p407 G) → (¬p534 G) → (¬p555 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4722 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p407 G) → (p534 G) → (¬p535 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4725 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p407 G) → (p535 G) → (¬p536 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4728 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p407 G) → (p536 G) → (p557 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4730 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p408 G) → (¬p537 G) → (p555 G) → (¬p556 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4733 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p408 G) → (p537 G) → (¬p538 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4783 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p414 G) → (p538 G) → (¬p539 G) → (p559 G) → (¬p560 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4786 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p414 G) → (p539 G) → (p560 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4910 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p429 G) → (p548 G) → (p569 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4937 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p432 G) → (p551 G) → (p572 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=6) (k:=5) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4946 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p433 G) → (p554 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4955 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (p434 G) → (p575 G) → (¬p554 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4956 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬p434 G) → (p554 G) → (p575 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=7) (k:=5) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4958 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4961 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 3 + G.y 7 = G.x 5 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4962 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 3 + G.y 7 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_5 := G.yStrict (i:=1) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4963 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4964 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  omega

theorem h4965 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4967 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4974 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 3 + G.y 5 = G.x 5 + G.y 3) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_3 := G.xStrict (i:=0) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_3 := G.yStrict (i:=0) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4979 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4980 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 4 + G.y 5) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 4 + G.y 7 = G.x 5 + G.y 6) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4982 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4983 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4985 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4986 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 5 = G.x 5 + G.y 0)) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4987 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h4990 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 7 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4991 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4992 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 2 + G.y 6)) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4993 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 3 + G.y 7 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4996 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4998 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5004 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5010 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5012 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 5 = G.x 5 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_5 := G.xStrict (i:=1) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5013 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5014 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5015 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5016 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 4 + G.y 0) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5018 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5019 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 5 + G.y 3) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5025 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5030 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5031 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5032 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5033 {s : Nat} (G : Grid 6 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

end Green28R16.Case06x08K16

