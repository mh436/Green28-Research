import Case05x07K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h1743 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1744 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p67 G) → (p259 G) → (¬p261 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1745 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p261 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1746 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p338 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1747 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p67 G) → (p261 G) → (¬p263 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1748 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p263 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1749 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p339 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p67 G) → (p263 G) → (¬p265 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1752 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p340 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1755 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p341 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1757 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p67 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1758 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p68 G) → (¬p269 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1759 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p269 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1760 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p338 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1761 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p68 G) → (p269 G) → (¬p271 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p271 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1763 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p339 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1764 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p68 G) → (p271 G) → (¬p273 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p273 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1766 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p340 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1767 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p68 G) → (p273 G) → (¬p275 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1768 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p275 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1769 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p341 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1770 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p68 G) → (p275 G) → (¬p277 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1772 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p68 G) → (p342 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p69 G) → (¬p279 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1778 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p69 G) → (p279 G) → (¬p281 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p69 G) → (p281 G) → (¬p283 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1784 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p69 G) → (p283 G) → (¬p285 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1787 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p69 G) → (p285 G) → (¬p287 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1789 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1790 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1793 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (p343 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1794 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p70 G) → (p263 G) → (¬p265 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (p344 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1799 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (p345 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1801 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1802 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p70 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1803 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p71 G) → (p269 G) → (¬p271 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1806 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p343 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1807 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p71 G) → (p271 G) → (¬p273 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1809 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p344 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1810 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p71 G) → (p273 G) → (¬p275 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1811 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p275 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1812 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p345 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1813 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p71 G) → (p275 G) → (¬p277 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1815 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p346 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p71 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1818 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (¬p279 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1821 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (p279 G) → (¬p281 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1824 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (p281 G) → (¬p283 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1827 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (p283 G) → (¬p285 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1830 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (p285 G) → (¬p287 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1833 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p72 G) → (p287 G) → (p347 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1835 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1838 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (p348 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1841 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (p349 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p73 G) → (p275 G) → (¬p277 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (p350 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1846 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (p351 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1847 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p73 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1852 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p74 G) → (p281 G) → (¬p283 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1855 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p74 G) → (p283 G) → (¬p285 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p74 G) → (p285 G) → (¬p287 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p74 G) → (p287 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1868 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p75 G) → (p283 G) → (¬p285 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1871 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p75 G) → (p285 G) → (¬p287 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1874 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p75 G) → (p287 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1892 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p77 G) → (p241 G) → (¬p243 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1905 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p78 G) → (p249 G) → (¬p251 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1908 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p78 G) → (p251 G) → (¬p253 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1911 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p78 G) → (p253 G) → (¬p255 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1919 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p79 G) → (¬p259 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1922 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p79 G) → (p259 G) → (¬p261 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p79 G) → (p261 G) → (¬p263 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1928 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p79 G) → (p263 G) → (¬p265 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1936 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p80 G) → (¬p269 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1939 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p80 G) → (p269 G) → (¬p271 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1942 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p80 G) → (p271 G) → (¬p273 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p80 G) → (p273 G) → (¬p275 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p81 G) → (¬p279 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1955 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p81 G) → (p279 G) → (¬p281 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1958 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p81 G) → (p281 G) → (¬p283 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1961 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p81 G) → (p283 G) → (¬p285 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1965 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p82 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1966 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p82 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1969 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p82 G) → (p368 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1972 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p82 G) → (p369 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1976 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p82 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p83 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1981 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p83 G) → (p368 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1982 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p83 G) → (p253 G) → (¬p255 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1984 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p83 G) → (p369 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1987 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p83 G) → (p370 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1990 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p83 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1991 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p84 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1994 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p84 G) → (p368 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1995 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p84 G) → (p261 G) → (¬p263 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1997 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p84 G) → (p369 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1998 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p84 G) → (p263 G) → (¬p265 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2000 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p84 G) → (p370 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2005 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p84 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2008 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p368 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2009 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p85 G) → (p269 G) → (¬p271 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2011 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p369 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2012 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p85 G) → (p271 G) → (¬p273 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2013 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p273 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2014 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p370 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2015 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p85 G) → (p273 G) → (¬p275 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2016 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p275 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2017 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p371 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2018 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p85 G) → (p275 G) → (¬p277 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p85 G) → (p372 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2023 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p86 G) → (¬p279 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2026 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p86 G) → (p279 G) → (¬p281 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p86 G) → (p281 G) → (¬p283 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p86 G) → (p283 G) → (¬p285 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2035 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p86 G) → (p285 G) → (¬p287 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2038 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p87 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2039 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p87 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2042 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p87 G) → (p373 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2045 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p87 G) → (p374 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2049 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p87 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2051 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2054 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (p373 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2057 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (p374 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2060 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (p375 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (p376 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2063 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p88 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2064 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2067 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (p373 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2068 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p89 G) → (p271 G) → (¬p273 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2070 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (p374 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2071 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p89 G) → (p273 G) → (¬p275 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (p375 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2074 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p89 G) → (p275 G) → (¬p277 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2076 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (p376 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2078 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p89 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2085 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p90 G) → (p281 G) → (¬p283 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2088 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p90 G) → (p283 G) → (¬p285 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2091 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p90 G) → (p285 G) → (¬p287 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2094 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p90 G) → (p287 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2096 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2097 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2100 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (p378 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2103 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (p379 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2105 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2106 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2107 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p91 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2108 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2109 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2112 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (p378 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (p379 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2116 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p92 G) → (p275 G) → (¬p277 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (p380 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2120 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2121 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p92 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2126 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p93 G) → (p281 G) → (¬p283 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2129 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p93 G) → (p283 G) → (¬p285 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p93 G) → (p285 G) → (¬p287 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p93 G) → (p287 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2139 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2142 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (p383 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2145 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (p384 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2147 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (p385 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2148 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2149 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p94 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2155 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p95 G) → (p283 G) → (¬p285 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2158 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p95 G) → (p285 G) → (¬p287 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2161 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p95 G) → (p287 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2177 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p97 G) → (¬p238 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2178 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p97 G) → (p238 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2179 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p97 G) → (p293 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2181 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p97 G) → (p240 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2182 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p97 G) → (p294 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p97 G) → (p240 G) → (¬p242 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2184 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p97 G) → (p242 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2193 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2194 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p98 G) → (¬p248 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2195 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (p248 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2196 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (p294 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2197 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p98 G) → (p248 G) → (¬p250 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2198 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (p250 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2199 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (p295 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2201 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p98 G) → (p252 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2208 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p99 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2209 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p99 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2211 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p99 G) → (p258 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2213 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p99 G) → (p258 G) → (¬p260 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2214 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p99 G) → (p260 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2220 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p99 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2222 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2223 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2224 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2226 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (p268 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2229 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (p270 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2233 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p100 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2236 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2237 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2238 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2240 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (p278 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2243 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2245 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p101 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2249 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p102 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2251 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p102 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2254 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p102 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2258 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p103 G) → (¬p248 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2259 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p248 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2260 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p298 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2261 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p103 G) → (p248 G) → (¬p250 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2262 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p250 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2263 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p299 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2264 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p103 G) → (p250 G) → (¬p252 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2265 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p252 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2266 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p300 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2267 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p103 G) → (p252 G) → (¬p254 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2268 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p254 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2269 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p103 G) → (p301 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2274 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2275 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p104 G) → (¬p258 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2276 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p258 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2277 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p299 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2278 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p104 G) → (p258 G) → (¬p260 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p260 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p300 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p104 G) → (p260 G) → (¬p262 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p262 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p104 G) → (p262 G) → (¬p264 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p264 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2288 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p104 G) → (p266 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2289 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2290 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2292 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (p268 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p105 G) → (p268 G) → (¬p270 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2295 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (p270 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2298 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (p272 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p105 G) → (p272 G) → (¬p274 G) → (p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2301 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p105 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2304 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case05x07K16

