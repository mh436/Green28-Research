import Case05x07K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h1718 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (p290 G) → (¬p292 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1721 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (p292 G) → (¬p294 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (p294 G) → (¬p296 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1727 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (p296 G) → (¬p298 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1730 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (p298 G) → (¬p300 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1732 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1733 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p52 G) → (p278 G) → (¬p280 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1735 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p331 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p52 G) → (p280 G) → (¬p282 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1738 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p332 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1739 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p52 G) → (p282 G) → (¬p284 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1740 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p284 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1741 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p333 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1742 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p52 G) → (p284 G) → (¬p286 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1744 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p334 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1745 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p52 G) → (p286 G) → (¬p288 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1747 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p335 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p52 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1753 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p290 G) → (¬p292 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p292 G) → (¬p294 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1759 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p294 G) → (¬p296 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p296 G) → (¬p298 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p298 G) → (¬p300 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1768 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p53 G) → (p300 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1770 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p290 G) → (¬p292 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1773 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p292 G) → (¬p294 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1776 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p294 G) → (¬p296 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1779 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p296 G) → (¬p298 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p298 G) → (¬p300 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1785 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p54 G) → (p300 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1787 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1788 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1791 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (p349 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1794 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (p350 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1797 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (p351 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1802 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p55 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1804 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1805 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p56 G) → (p242 G) → (¬p244 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1806 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p244 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1807 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p349 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p56 G) → (p244 G) → (¬p246 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1809 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p246 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1810 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p350 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1811 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p56 G) → (p246 G) → (¬p248 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1812 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p248 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1813 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p351 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1816 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p352 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1819 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p56 G) → (p353 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1822 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p57 G) → (¬p254 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1823 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p254 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1824 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p349 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1825 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p57 G) → (p254 G) → (¬p256 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1826 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p256 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1827 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p350 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1828 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p57 G) → (p256 G) → (¬p258 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p258 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1830 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p351 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p57 G) → (p258 G) → (¬p260 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1832 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p260 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1833 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p352 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1836 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p57 G) → (p353 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1841 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1842 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p58 G) → (¬p266 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1843 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p266 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p350 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p58 G) → (p266 G) → (¬p268 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p268 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1847 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p351 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1848 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p58 G) → (p268 G) → (¬p270 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1849 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p270 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1850 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p352 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1852 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p58 G) → (p272 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1859 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1860 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1861 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p59 G) → (¬p278 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1862 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p278 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1863 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p351 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1864 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p59 G) → (p278 G) → (¬p280 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1865 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p280 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1866 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p352 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1867 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p59 G) → (p280 G) → (¬p282 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1868 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p282 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1869 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p353 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p284 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1874 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p59 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1879 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p60 G) → (¬p290 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1882 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p60 G) → (p290 G) → (¬p292 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1885 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p60 G) → (p292 G) → (¬p294 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1892 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1893 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1896 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (p355 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1899 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (p356 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1902 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (p357 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1905 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (p358 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1907 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p61 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1909 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1910 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p62 G) → (p254 G) → (¬p256 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1911 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p256 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1912 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p355 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1913 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p62 G) → (p256 G) → (¬p258 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1914 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p258 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1915 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p356 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1916 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p62 G) → (p258 G) → (¬p260 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1917 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p260 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1918 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p357 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1919 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p62 G) → (p260 G) → (¬p262 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p358 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p62 G) → (p359 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1927 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p63 G) → (¬p266 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1928 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p266 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1929 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p355 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1930 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p63 G) → (p266 G) → (¬p268 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1931 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p268 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1932 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p356 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1933 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p63 G) → (p268 G) → (¬p270 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1934 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p270 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1935 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p357 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1936 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p63 G) → (p270 G) → (¬p272 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1937 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p272 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1938 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p358 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1939 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p63 G) → (p272 G) → (¬p274 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p274 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1941 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p359 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1944 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p63 G) → (p360 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1946 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1947 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (¬p278 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1948 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p278 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1949 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p356 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1950 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (p278 G) → (¬p280 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p280 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1952 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p357 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1953 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (p280 G) → (¬p282 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1954 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p282 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p358 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (p282 G) → (¬p284 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1957 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p284 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1958 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p64 G) → (p359 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (p284 G) → (¬p286 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1962 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p64 G) → (p286 G) → (¬p288 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1966 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p65 G) → (¬p290 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1969 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p65 G) → (p290 G) → (¬p292 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1972 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p65 G) → (p292 G) → (¬p294 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1975 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p65 G) → (p294 G) → (¬p296 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1978 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p65 G) → (p296 G) → (¬p298 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1981 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1982 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1983 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p66 G) → (p256 G) → (¬p258 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1984 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p258 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1985 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p361 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1986 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p66 G) → (p258 G) → (¬p260 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1987 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p260 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1988 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p362 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1991 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p363 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1994 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p364 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1996 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1997 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p66 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1998 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1999 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p67 G) → (p266 G) → (¬p268 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2000 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p268 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2001 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p361 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p67 G) → (p268 G) → (¬p270 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2003 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p270 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2004 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p362 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2005 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p67 G) → (p270 G) → (¬p272 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2006 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p272 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2007 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p363 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2008 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p67 G) → (p272 G) → (¬p274 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2010 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p364 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p365 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2015 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p67 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2016 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (¬p278 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2017 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p278 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2018 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p361 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2019 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (p278 G) → (¬p280 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p280 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2021 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p362 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (p280 G) → (¬p282 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p282 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p363 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (p282 G) → (¬p284 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p284 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p364 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (p284 G) → (¬p286 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p286 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p365 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p68 G) → (p286 G) → (¬p288 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p68 G) → (p366 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2036 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (¬p290 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2039 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (p290 G) → (¬p292 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (p292 G) → (¬p294 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (p294 G) → (¬p296 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (p296 G) → (¬p298 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p69 G) → (p298 G) → (¬p300 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2053 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2054 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2057 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p367 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2058 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p70 G) → (p270 G) → (¬p272 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2060 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p368 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2061 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p70 G) → (p272 G) → (¬p274 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2063 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p369 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p370 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2068 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2069 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p70 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2070 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2071 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p278 G) → (¬p280 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2072 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p280 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2073 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p367 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2074 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p280 G) → (¬p282 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2075 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p282 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2076 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p368 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2077 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p282 G) → (¬p284 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2078 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p284 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2079 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p369 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2080 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p284 G) → (¬p286 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2081 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p286 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2082 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p370 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2083 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p286 G) → (¬p288 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2085 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p371 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2086 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p71 G) → (p288 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2087 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p71 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2091 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p290 G) → (¬p292 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2094 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p292 G) → (¬p294 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2097 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p294 G) → (¬p296 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2100 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p296 G) → (¬p298 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2103 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p298 G) → (¬p300 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2106 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p72 G) → (p300 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2107 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2108 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2111 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p373 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2114 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p374 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p73 G) → (p284 G) → (¬p286 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2117 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p375 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p73 G) → (p286 G) → (¬p288 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2119 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p288 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2120 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p376 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2121 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p73 G) → (p288 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2122 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2123 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p73 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2128 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p74 G) → (p292 G) → (¬p294 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2131 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p74 G) → (p294 G) → (¬p296 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x07K17

