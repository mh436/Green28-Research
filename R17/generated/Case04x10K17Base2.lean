import Case04x10K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K17

theorem h1548 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p57 G) → (p346 G) → (¬p348 G) → (p345 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1549 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p57 G) → (p348 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1550 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p57 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1551 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p57 G) → (p348 G) → (¬p350 G) → (p347 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1553 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p57 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1554 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p57 G) → (p350 G) → (¬p352 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1556 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p57 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1562 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p58 G) → (p354 G) → (¬p356 G) → (p347 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p58 G) → (p356 G) → (¬p358 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1568 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p58 G) → (p358 G) → (¬p360 G) → (p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1573 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p59 G) → (p354 G) → (¬p356 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1576 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p59 G) → (p356 G) → (¬p358 G) → (p355 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1579 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p59 G) → (p358 G) → (¬p360 G) → (p357 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1582 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p59 G) → (p360 G) → (p359 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1583 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p60 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1584 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p60 G) → (p288 G) → (¬p291 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1586 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p60 G) → (p365 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p60 G) → (p366 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1595 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p61 G) → (¬p298 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1596 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p61 G) → (p298 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1597 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p61 G) → (p365 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1599 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p61 G) → (p300 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p62 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1609 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p62 G) → (¬p306 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1610 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p62 G) → (p306 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p62 G) → (p308 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1621 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p63 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1622 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p63 G) → (¬p314 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1632 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p64 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1633 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p64 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1644 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p65 G) → (¬p368 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1680 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p69 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1681 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p69 G) → (p298 G) → (¬p300 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1683 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p69 G) → (p369 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p69 G) → (p370 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p70 G) → (¬p306 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1693 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p70 G) → (p306 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p70 G) → (p369 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1695 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p70 G) → (p306 G) → (¬p308 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1696 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p70 G) → (p308 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1697 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p70 G) → (p370 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1698 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p70 G) → (p308 G) → (¬p310 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1706 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p71 G) → (¬p314 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1707 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p71 G) → (p314 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1708 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p71 G) → (p370 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1709 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p71 G) → (p314 G) → (¬p316 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1710 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p71 G) → (p316 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1718 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p72 G) → (¬p370 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1720 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p72 G) → (p322 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1723 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p72 G) → (p324 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1732 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p73 G) → (p330 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1735 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p73 G) → (p332 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1743 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p74 G) → (p338 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1769 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p77 G) → (p373 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p77 G) → (p374 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1782 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p78 G) → (p316 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1793 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p79 G) → (p322 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1795 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p79 G) → (p322 G) → (¬p324 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1808 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p80 G) → (p330 G) → (¬p332 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p85 G) → (p324 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1859 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p85 G) → (p378 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1869 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p86 G) → (p330 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1871 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p86 G) → (p330 G) → (¬p332 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1872 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p86 G) → (p332 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1873 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p86 G) → (p379 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1885 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p87 G) → (p340 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1894 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p88 G) → (p346 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1911 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p90 G) → (p324 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1913 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p90 G) → (p324 G) → (¬p326 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1915 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p90 G) → (p382 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p91 G) → (p330 G) → (¬p332 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p91 G) → (p332 G) → (¬p334 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1939 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p92 G) → (p340 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1951 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p93 G) → (p346 G) → (¬p348 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p93 G) → (p348 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1954 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p93 G) → (p348 G) → (¬p350 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1963 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p94 G) → (p354 G) → (¬p356 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1971 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p95 G) → (p332 G) → (¬p334 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1996 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p97 G) → (p346 G) → (¬p348 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1997 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p97 G) → (p348 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p97 G) → (p387 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p97 G) → (p348 G) → (¬p350 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2000 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p97 G) → (p350 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2009 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p98 G) → (p354 G) → (¬p356 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2012 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p98 G) → (p356 G) → (¬p358 G) → (p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2030 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p100 G) → (p346 G) → (¬p348 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p100 G) → (p348 G) → (¬p350 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2034 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p100 G) → (p350 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2036 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p100 G) → (p350 G) → (¬p352 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2044 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p101 G) → (p354 G) → (¬p356 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2047 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p101 G) → (p356 G) → (¬p358 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2050 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p101 G) → (p358 G) → (¬p360 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2056 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p102 G) → (p348 G) → (¬p350 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2058 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p102 G) → (p394 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2059 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p102 G) → (p350 G) → (¬p352 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2070 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p103 G) → (p356 G) → (¬p358 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p103 G) → (p358 G) → (¬p360 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2076 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p103 G) → (p360 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2084 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p104 G) → (p358 G) → (¬p360 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p104 G) → (p360 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2101 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p106 G) → (p298 G) → (¬p300 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2112 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p107 G) → (¬p306 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2115 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p107 G) → (p306 G) → (¬p308 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p107 G) → (p308 G) → (¬p310 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p108 G) → (¬p314 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2129 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p108 G) → (p314 G) → (¬p316 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p108 G) → (p316 G) → (¬p318 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2139 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p109 G) → (¬p322 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2142 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p109 G) → (p322 G) → (¬p324 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2151 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p110 G) → (¬p330 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2162 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p111 G) → (¬p338 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2186 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p114 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2187 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p114 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2190 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p114 G) → (p409 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2195 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p114 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2200 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p115 G) → (p409 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2203 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p115 G) → (p410 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2206 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p115 G) → (p411 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2212 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p116 G) → (p314 G) → (¬p316 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2214 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p116 G) → (p410 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2215 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p116 G) → (p316 G) → (¬p318 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p116 G) → (p411 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p117 G) → (¬p409 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2224 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p117 G) → (p322 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2226 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p117 G) → (p322 G) → (¬p324 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p117 G) → (p324 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2228 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p117 G) → (p411 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2229 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p117 G) → (p324 G) → (¬p326 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2237 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p118 G) → (p330 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2239 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p118 G) → (p330 G) → (¬p332 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2240 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p118 G) → (p332 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2249 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p119 G) → (p338 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2260 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p120 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2274 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p122 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2277 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p122 G) → (p413 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2290 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p123 G) → (p414 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2302 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p124 G) → (p324 G) → (¬p326 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2304 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p124 G) → (p415 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2313 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p125 G) → (p330 G) → (¬p332 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2316 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p125 G) → (p332 G) → (¬p334 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2326 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p126 G) → (p338 G) → (¬p340 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p129 G) → (p417 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p130 G) → (p419 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2377 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p131 G) → (p330 G) → (¬p332 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2380 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p131 G) → (p332 G) → (¬p334 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p132 G) → (p338 G) → (¬p340 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2394 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p132 G) → (p340 G) → (¬p342 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2404 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p133 G) → (p346 G) → (¬p348 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2405 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p133 G) → (p348 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2408 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p133 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2416 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p134 G) → (p354 G) → (¬p356 G) → (p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2429 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p135 G) → (p423 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2460 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p138 G) → (p346 G) → (¬p348 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2463 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p138 G) → (p348 G) → (¬p350 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2465 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p138 G) → (p424 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2473 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p139 G) → (p354 G) → (¬p356 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p139 G) → (p356 G) → (¬p358 G) → (p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2480 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p140 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2486 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p140 G) → (p426 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2493 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p141 G) → (p425 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2496 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p141 G) → (p426 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p141 G) → (p427 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2508 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p142 G) → (p348 G) → (¬p350 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2510 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p142 G) → (p427 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2511 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p142 G) → (p350 G) → (¬p352 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2522 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p143 G) → (p356 G) → (¬p358 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2525 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p143 G) → (p358 G) → (¬p360 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2536 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p144 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2537 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p144 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2545 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p145 G) → (p350 G) → (¬p352 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2547 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p145 G) → (p431 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2549 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p145 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2559 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p146 G) → (p358 G) → (¬p360 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2562 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p146 G) → (p360 G) → (p432 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2564 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p147 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm (level_lo (i:=3) (j:=7) (n:=10) G (by decide) (by decide) (by decide)) v1

theorem h2570 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p147 G) → (p434 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2573 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p147 G) → (p436 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2584 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p148 G) → (p360 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2597 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p150 G) → (¬p297 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2598 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p150 G) → (p297 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2599 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p150 G) → (p365 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2600 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p150 G) → (p297 G) → (¬p299 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2601 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p150 G) → (p299 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2610 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p151 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2611 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p151 G) → (¬p305 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2612 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p151 G) → (p305 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p152 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2628 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p152 G) → (p315 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2634 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p153 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2635 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p153 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2637 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p153 G) → (p321 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2646 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p154 G) → (¬p368 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2694 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p159 G) → (¬p305 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2695 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p159 G) → (p305 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2696 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p159 G) → (p369 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2697 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p159 G) → (p305 G) → (¬p307 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2698 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p159 G) → (p307 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p159 G) → (p370 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2700 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p159 G) → (p307 G) → (¬p309 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p159 G) → (p309 G) → (¬p311 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2707 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p160 G) → (¬p369 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2708 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p160 G) → (¬p313 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2709 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p160 G) → (p313 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2711 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p160 G) → (p313 G) → (¬p315 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2712 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p160 G) → (p315 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2714 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p160 G) → (p315 G) → (¬p317 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2715 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p160 G) → (p317 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2720 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p161 G) → (¬p370 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2721 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p161 G) → (¬p321 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2722 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p161 G) → (p321 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2724 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p161 G) → (p321 G) → (¬p323 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2725 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p161 G) → (p323 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p162 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2734 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p162 G) → (p329 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2737 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p162 G) → (p331 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2743 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p163 G) → (¬p372 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2779 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p167 G) → (¬p313 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2781 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p167 G) → (p373 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2782 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p167 G) → (p313 G) → (¬p315 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p167 G) → (p374 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2785 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p167 G) → (p315 G) → (¬p317 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2788 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p167 G) → (p317 G) → (¬p319 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2792 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p168 G) → (¬p373 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2793 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p168 G) → (¬p321 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2794 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p168 G) → (p321 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p168 G) → (p321 G) → (¬p323 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2799 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p168 G) → (p323 G) → (¬p325 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2805 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p169 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2807 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p169 G) → (p329 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2855 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p174 G) → (p377 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2856 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p174 G) → (p321 G) → (¬p323 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2857 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p174 G) → (p323 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2858 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p174 G) → (p378 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p174 G) → (p323 G) → (¬p325 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2861 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p174 G) → (p379 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p174 G) → (p325 G) → (¬p327 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2870 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p175 G) → (p329 G) → (¬p331 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2871 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p175 G) → (p331 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2873 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p175 G) → (p331 G) → (¬p333 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2883 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p176 G) → (p337 G) → (¬p339 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x10K17

