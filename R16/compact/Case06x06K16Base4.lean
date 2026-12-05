import Case06x06K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h1756 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1758 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1759 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1760 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p64 G) → (p266 G) → (¬p268 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1762 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (p363 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p64 G) → (p268 G) → (¬p270 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (p364 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1768 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (p365 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1770 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p64 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1772 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1773 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p65 G) → (p274 G) → (¬p276 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1774 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p276 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1775 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p363 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1776 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p65 G) → (p276 G) → (¬p278 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1777 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p278 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1778 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p364 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1779 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p65 G) → (p278 G) → (¬p280 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1780 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p280 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1781 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p365 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1782 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p65 G) → (p280 G) → (¬p282 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1784 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p366 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1786 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p65 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1787 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (¬p284 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1790 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (p284 G) → (¬p286 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (p286 G) → (¬p288 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (p288 G) → (¬p290 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (p290 G) → (¬p292 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1802 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p66 G) → (p292 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1803 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1805 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1808 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (p368 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1811 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (p369 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1814 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1815 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p67 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1816 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1817 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1818 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p68 G) → (p276 G) → (¬p278 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1820 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (p368 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p68 G) → (p278 G) → (¬p280 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1823 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (p369 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p68 G) → (p280 G) → (¬p282 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1826 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (p370 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1828 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1829 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p68 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1831 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p69 G) → (p284 G) → (¬p286 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1834 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p69 G) → (p286 G) → (¬p288 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1837 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p69 G) → (p288 G) → (¬p290 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1840 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p69 G) → (p290 G) → (¬p292 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p69 G) → (p292 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1846 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1847 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1850 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (p373 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (p374 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1855 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1856 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (p376 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1857 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p70 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1863 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p71 G) → (p288 G) → (¬p290 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1866 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p71 G) → (p290 G) → (¬p292 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1869 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p71 G) → (p292 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1881 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p72 G) → (p292 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1900 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p74 G) → (p258 G) → (¬p260 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1912 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p75 G) → (p266 G) → (¬p268 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1915 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p75 G) → (p268 G) → (¬p270 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p76 G) → (p274 G) → (¬p276 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1928 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p76 G) → (p276 G) → (¬p278 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1931 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p76 G) → (p278 G) → (¬p280 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1934 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p76 G) → (p280 G) → (¬p282 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1939 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (¬p284 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1942 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (p284 G) → (¬p286 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (p286 G) → (¬p288 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1948 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (p288 G) → (¬p290 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (p290 G) → (¬p292 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1954 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p77 G) → (p292 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1955 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=5) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1956 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1957 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1958 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (¬p260 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1964 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (p395 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1965 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1966 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p78 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1967 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1968 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1969 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1972 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (p393 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1975 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (p394 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1977 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (p395 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1979 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p79 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1981 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1984 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (p393 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1985 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p80 G) → (p278 G) → (¬p280 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1987 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (p394 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1988 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p80 G) → (p280 G) → (¬p282 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1990 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (p395 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1992 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1993 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p80 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1998 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p81 G) → (p286 G) → (¬p288 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2001 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p81 G) → (p288 G) → (¬p290 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2004 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p81 G) → (p290 G) → (¬p292 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2007 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p81 G) → (p292 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2009 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2010 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2011 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2012 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2015 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (p398 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2019 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2020 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p82 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2022 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2023 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2026 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (p398 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2029 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (p399 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2032 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2033 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p83 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2039 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p84 G) → (p288 G) → (¬p290 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p84 G) → (p290 G) → (¬p292 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p84 G) → (p292 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2049 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2050 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2051 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2054 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (p403 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2058 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2059 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p85 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2063 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p86 G) → (p288 G) → (¬p290 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h2069 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p86 G) → (p292 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2085 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p88 G) → (¬p253 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2086 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p253 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2087 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p298 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p88 G) → (p253 G) → (¬p255 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2089 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p255 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2090 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p299 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p257 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p300 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2095 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p259 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2096 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p88 G) → (p301 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2101 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2102 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p89 G) → (¬p263 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2103 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (p263 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2104 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (p299 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2106 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (p265 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2109 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (p267 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2112 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p89 G) → (p269 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2116 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2117 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2119 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (p273 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2122 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (p275 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2125 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (p277 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2128 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p90 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2131 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2132 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2134 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (p283 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2137 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (p285 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2140 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2142 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p91 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2145 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2146 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (¬p301 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2148 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (p293 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2151 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2152 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2153 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2154 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p92 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2155 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p93 G) → (¬p263 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2156 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p263 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p303 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2158 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p93 G) → (p263 G) → (¬p265 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2159 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p265 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2160 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p304 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2161 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p93 G) → (p265 G) → (¬p267 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2162 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p267 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p305 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p93 G) → (p267 G) → (¬p269 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2166 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p306 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2168 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p93 G) → (p271 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2171 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2172 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p94 G) → (¬p273 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2173 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p273 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2174 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p304 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2175 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p94 G) → (p273 G) → (¬p275 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2176 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p275 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2177 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p305 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2178 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p94 G) → (p275 G) → (¬p277 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2179 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p277 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2181 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p94 G) → (p277 G) → (¬p279 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2182 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p94 G) → (p279 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2184 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p94 G) → (p279 G) → (¬p281 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2186 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2187 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2188 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p95 G) → (¬p283 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2189 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (p283 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2191 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p95 G) → (p283 G) → (¬p285 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2192 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (p285 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2195 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (p287 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2197 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p95 G) → (p287 G) → (¬p289 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2198 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2199 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p95 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2201 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2202 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2204 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (p293 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (p294 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2210 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2211 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2212 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p96 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2213 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (¬p273 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2214 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p273 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p308 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2216 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (p273 G) → (¬p275 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p275 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2218 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p309 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2219 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (p275 G) → (¬p277 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2220 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p277 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2221 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p310 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (p277 G) → (¬p279 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2223 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p279 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2224 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p311 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2225 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (p279 G) → (¬p281 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p97 G) → (p312 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2228 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p97 G) → (p281 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2229 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2230 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p98 G) → (¬p283 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2231 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p283 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2233 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p98 G) → (p283 G) → (¬p285 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2234 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p285 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2236 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p98 G) → (p285 G) → (¬p287 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2237 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p287 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2238 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p311 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2239 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p98 G) → (p287 G) → (¬p289 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2240 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p289 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p312 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2242 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p98 G) → (p289 G) → (¬p291 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2243 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p98 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2245 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2247 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (p293 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2249 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p99 G) → (p293 G) → (¬p294 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2250 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (p294 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2253 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (p295 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2256 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2257 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p99 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2258 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (¬p283 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

end Green28R16.Case06x06K16

