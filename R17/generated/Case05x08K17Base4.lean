import Case05x08K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h1732 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p53 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1733 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p53 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1734 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p53 G) → (¬p350 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1735 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p53 G) → (p350 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1737 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p53 G) → (p350 G) → (¬p352 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1738 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p53 G) → (p352 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1741 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p53 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1748 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p54 G) → (¬p360 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1751 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p54 G) → (p360 G) → (¬p362 G) → (p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1756 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p55 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1757 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p55 G) → (p320 G) → (¬p322 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1759 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p55 G) → (p384 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1760 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p55 G) → (p322 G) → (¬p324 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p55 G) → (p385 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p55 G) → (p324 G) → (¬p326 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p55 G) → (p386 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1771 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p56 G) → (¬p330 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1772 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p330 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1773 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p384 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1774 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p56 G) → (p330 G) → (¬p332 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1775 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p332 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1776 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p385 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1777 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p56 G) → (p332 G) → (¬p334 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1778 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p334 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1779 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p386 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p56 G) → (p334 G) → (¬p336 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p56 G) → (p387 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1787 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1788 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p57 G) → (¬p340 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1789 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p340 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1790 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p385 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1791 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p57 G) → (p340 G) → (¬p342 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1792 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p342 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1793 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p386 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1794 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p57 G) → (p342 G) → (¬p344 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1795 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p344 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1796 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p387 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1797 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p57 G) → (p344 G) → (¬p346 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1798 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p57 G) → (p346 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1802 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p58 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1803 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p58 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p58 G) → (¬p350 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1805 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p58 G) → (p350 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1807 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p58 G) → (p350 G) → (¬p352 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1808 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p58 G) → (p352 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1810 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p58 G) → (p352 G) → (¬p354 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1811 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p58 G) → (p354 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1819 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p59 G) → (¬p360 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1822 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p59 G) → (p360 G) → (¬p362 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p59 G) → (p362 G) → (¬p364 G) → (p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1829 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1830 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p60 G) → (p330 G) → (¬p332 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1831 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p332 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1832 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p389 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1833 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p60 G) → (p332 G) → (¬p334 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1834 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p334 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1835 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p390 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1836 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p60 G) → (p334 G) → (¬p336 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1838 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p391 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p60 G) → (p336 G) → (¬p338 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p60 G) → (p392 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1844 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p61 G) → (¬p340 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1845 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p340 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1846 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p389 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1847 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p61 G) → (p340 G) → (¬p342 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1848 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p342 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1849 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p390 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1850 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p61 G) → (p342 G) → (¬p344 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1851 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p344 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1852 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p391 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p61 G) → (p344 G) → (¬p346 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1854 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p346 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1855 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p61 G) → (p392 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1860 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1861 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p62 G) → (¬p350 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1864 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p62 G) → (p350 G) → (¬p352 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1865 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p352 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1866 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p391 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1867 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p62 G) → (p352 G) → (¬p354 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1868 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p354 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1869 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p392 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1870 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p62 G) → (p354 G) → (¬p356 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1871 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p356 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1872 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p62 G) → (p393 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1877 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p63 G) → (¬p360 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1880 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p63 G) → (p360 G) → (¬p362 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1883 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p63 G) → (p362 G) → (¬p364 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1886 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p63 G) → (p364 G) → (¬p366 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1889 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p64 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1892 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p64 G) → (p394 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1893 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p64 G) → (p342 G) → (¬p344 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1895 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p64 G) → (p395 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1896 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p64 G) → (p344 G) → (¬p346 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1898 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p64 G) → (p396 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1899 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p64 G) → (p346 G) → (¬p348 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1901 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p64 G) → (p397 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1904 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p65 G) → (¬p350 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1907 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p65 G) → (p350 G) → (¬p352 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1908 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p65 G) → (p352 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1909 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p65 G) → (p395 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1910 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p65 G) → (p352 G) → (¬p354 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1912 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p65 G) → (p396 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1913 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p65 G) → (p354 G) → (¬p356 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1915 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p65 G) → (p397 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1918 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p65 G) → (p398 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1921 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p66 G) → (¬p360 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1924 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p66 G) → (p360 G) → (¬p362 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p66 G) → (p362 G) → (¬p364 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1930 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p66 G) → (p364 G) → (¬p366 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p66 G) → (p366 G) → (¬p368 G) → (p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1938 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p67 G) → (p399 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1941 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p67 G) → (p400 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1942 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p67 G) → (p354 G) → (¬p356 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p67 G) → (p401 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1947 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p67 G) → (p402 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1950 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (¬p360 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1953 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (p360 G) → (¬p362 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1956 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (p362 G) → (¬p364 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1959 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (p364 G) → (¬p366 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1962 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (p366 G) → (¬p368 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1965 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p68 G) → (p368 G) → (p403 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1967 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p69 G) → (p360 G) → (¬p362 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h1970 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p69 G) → (p362 G) → (¬p364 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1973 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p69 G) → (p364 G) → (¬p366 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1976 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p69 G) → (p366 G) → (¬p368 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1979 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p69 G) → (p368 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1981 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p70 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1982 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p70 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1983 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p70 G) → (p300 G) → (¬p303 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1985 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p70 G) → (p414 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1995 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p71 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1996 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p71 G) → (p310 G) → (¬p312 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1997 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p71 G) → (p312 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p71 G) → (p414 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2000 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p71 G) → (p314 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2001 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p71 G) → (p415 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2010 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p72 G) → (¬p320 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2011 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p72 G) → (p320 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2012 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p72 G) → (p414 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p72 G) → (p320 G) → (¬p322 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2015 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p72 G) → (p415 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2017 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p72 G) → (p324 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2026 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2027 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p73 G) → (¬p330 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2028 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (p330 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2029 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (p415 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2030 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p73 G) → (p330 G) → (¬p332 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2031 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (p332 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2032 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (p416 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2034 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p73 G) → (p334 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2041 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2042 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2043 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p74 G) → (¬p340 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2044 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (p340 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2045 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (p416 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2046 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p74 G) → (p340 G) → (¬p342 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2047 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (p342 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2050 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (p344 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2053 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p74 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2056 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p75 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2057 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p75 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2059 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p75 G) → (p350 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2062 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p75 G) → (p352 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2072 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p76 G) → (¬p360 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2080 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p77 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2081 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p77 G) → (¬p312 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2084 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p77 G) → (p419 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2087 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p77 G) → (p420 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2090 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p77 G) → (p421 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2094 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2095 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p78 G) → (p320 G) → (¬p322 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2097 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (p419 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2098 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p78 G) → (p322 G) → (¬p324 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2099 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (p324 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2100 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (p420 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2103 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (p421 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2106 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p78 G) → (p422 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2109 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p79 G) → (¬p330 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2110 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p330 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2111 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p419 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p79 G) → (p330 G) → (¬p332 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2113 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p332 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2114 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p420 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p79 G) → (p332 G) → (¬p334 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2116 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p334 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2117 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p421 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p79 G) → (p334 G) → (¬p336 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p79 G) → (p422 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2125 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (¬p419 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2126 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p80 G) → (¬p340 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2127 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p340 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2128 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p420 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2129 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p80 G) → (p340 G) → (¬p342 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2130 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p342 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2131 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p421 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2132 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p80 G) → (p342 G) → (¬p344 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2133 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p344 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2134 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p422 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2135 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p80 G) → (p344 G) → (¬p346 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2136 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p346 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2137 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p80 G) → (p423 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2141 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (¬p420 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2142 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p81 G) → (¬p350 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2143 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (p350 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2144 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (p421 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2145 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p81 G) → (p350 G) → (¬p352 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2146 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (p352 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2147 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (p422 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2148 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p81 G) → (p352 G) → (¬p354 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2149 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p81 G) → (p354 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p82 G) → (¬p360 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2160 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p82 G) → (p360 G) → (¬p362 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2163 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p82 G) → (p362 G) → (¬p364 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2167 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p83 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2168 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p83 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2171 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p83 G) → (p424 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p83 G) → (p425 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2177 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p83 G) → (p426 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2181 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p84 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2182 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p84 G) → (p330 G) → (¬p332 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p84 G) → (p332 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2184 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p84 G) → (p424 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2185 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p84 G) → (p332 G) → (¬p334 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p84 G) → (p425 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2188 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p84 G) → (p334 G) → (¬p336 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2190 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p84 G) → (p426 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2196 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p85 G) → (¬p340 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2197 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p340 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2198 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p424 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2199 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p85 G) → (p340 G) → (¬p342 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2200 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p342 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2201 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p425 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2202 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p85 G) → (p342 G) → (¬p344 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2203 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p344 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2204 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p426 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2205 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p85 G) → (p344 G) → (¬p346 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2206 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p346 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p427 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2208 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p85 G) → (p346 G) → (¬p348 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p85 G) → (p428 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case05x08K17

