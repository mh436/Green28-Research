import Case04x08K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h1772 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p79 G) → (p229 G) → (¬p231 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p231 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p309 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p79 G) → (p231 G) → (¬p233 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1776 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p233 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p310 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1783 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p237 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1784 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p308 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1785 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p80 G) → (p237 G) → (¬p239 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1786 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p239 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1787 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p309 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1788 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p80 G) → (p239 G) → (¬p241 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1789 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p241 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1790 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p80 G) → (p310 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1797 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p81 G) → (¬p247 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1800 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p81 G) → (p247 G) → (¬p249 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1803 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p81 G) → (p249 G) → (¬p251 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1808 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (¬p209 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1811 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (p311 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1812 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p82 G) → (p211 G) → (¬p213 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1814 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (p312 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (p313 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1819 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (p314 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1820 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p82 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1824 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p83 G) → (p311 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1825 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p83 G) → (p219 G) → (¬p221 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1827 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p83 G) → (p312 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1828 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p83 G) → (p221 G) → (¬p223 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1830 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p83 G) → (p313 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1833 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p83 G) → (p314 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1835 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p83 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1838 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p311 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1840 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p229 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1841 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p312 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p84 G) → (p229 G) → (¬p231 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p231 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p313 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p84 G) → (p231 G) → (¬p233 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p233 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1847 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p314 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1848 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p84 G) → (p233 G) → (¬p235 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1850 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p84 G) → (p315 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1854 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p237 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1856 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p85 G) → (p237 G) → (¬p239 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1857 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p239 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1858 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p313 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p85 G) → (p239 G) → (¬p241 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1860 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p241 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1861 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p314 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p85 G) → (p241 G) → (¬p243 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1863 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p243 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1864 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p315 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1866 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p85 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1872 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p86 G) → (p247 G) → (¬p249 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1875 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p86 G) → (p249 G) → (¬p251 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p86 G) → (p251 G) → (¬p253 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1882 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (¬p219 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1885 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (p316 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1888 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (p317 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1891 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (p318 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1893 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1894 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p87 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1895 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (¬p227 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1898 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p316 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p317 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1902 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p88 G) → (p231 G) → (¬p233 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1903 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p233 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1904 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p318 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1905 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p88 G) → (p233 G) → (¬p235 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1907 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p319 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1909 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p88 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1915 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p89 G) → (p317 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1916 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p89 G) → (p239 G) → (¬p241 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1918 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p89 G) → (p318 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1919 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p89 G) → (p241 G) → (¬p243 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1920 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p89 G) → (p243 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1921 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p89 G) → (p319 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1922 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p89 G) → (p243 G) → (¬p245 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1924 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p89 G) → (p320 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1933 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p90 G) → (p249 G) → (¬p251 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1936 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p90 G) → (p251 G) → (¬p253 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1939 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p90 G) → (p253 G) → (¬p255 G) → (p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1942 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1945 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (p321 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1948 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (p322 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1949 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p91 G) → (p233 G) → (¬p235 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (p323 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1953 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1954 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p91 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1958 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p321 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1961 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p322 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1962 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p92 G) → (p241 G) → (¬p243 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1963 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p243 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1964 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p323 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1965 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p92 G) → (p243 G) → (¬p245 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1967 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p324 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1968 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p92 G) → (p245 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1969 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p92 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1979 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p93 G) → (p251 G) → (¬p253 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1982 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p93 G) → (p253 G) → (¬p255 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1985 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p93 G) → (p255 G) → (p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1987 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1990 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (p326 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1993 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (p327 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1996 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (p328 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1998 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1999 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p94 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2010 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p95 G) → (p253 G) → (¬p255 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2013 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p95 G) → (p255 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2029 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p97 G) → (¬p196 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2030 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p196 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2031 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p261 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2032 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p97 G) → (p196 G) → (¬p198 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p198 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2034 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p262 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2036 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p200 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2037 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p97 G) → (p263 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2045 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p98 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2046 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p98 G) → (¬p206 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2047 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p98 G) → (p206 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2048 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p98 G) → (p262 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p98 G) → (p208 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2053 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p98 G) → (p210 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2060 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p99 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2061 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p99 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2062 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p99 G) → (¬p216 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2063 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p99 G) → (p216 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2066 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p99 G) → (p218 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2069 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p99 G) → (p220 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2075 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p100 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2076 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p100 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2078 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p100 G) → (p226 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p100 G) → (p228 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2084 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p100 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2090 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p101 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2092 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p101 G) → (p236 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2095 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p101 G) → (p238 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2096 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p101 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2102 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p102 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2103 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p102 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2121 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p104 G) → (¬p206 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2122 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p206 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2123 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p266 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2124 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p104 G) → (p206 G) → (¬p208 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2125 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p208 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2126 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p267 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2127 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p104 G) → (p208 G) → (¬p210 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2128 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p210 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2129 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p268 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2130 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p104 G) → (p210 G) → (¬p212 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2131 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p212 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2132 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p104 G) → (p269 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2138 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p105 G) → (¬p216 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2139 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p216 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2140 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p267 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2141 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p105 G) → (p216 G) → (¬p218 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2142 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p218 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2143 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p268 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2144 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p105 G) → (p218 G) → (¬p220 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2145 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p220 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2146 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p269 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2148 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p105 G) → (p222 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p106 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2153 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p106 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2154 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p106 G) → (¬p226 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2155 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p106 G) → (p226 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p106 G) → (p226 G) → (¬p228 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2158 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p106 G) → (p228 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2160 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p106 G) → (p228 G) → (¬p230 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2161 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p106 G) → (p230 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2168 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p107 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2170 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p107 G) → (p236 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2173 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p107 G) → (p238 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2176 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p107 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2181 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2182 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2184 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (p246 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2187 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (p248 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2188 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (p250 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2190 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p108 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2194 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p109 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2195 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p109 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2197 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p109 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2198 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p109 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2199 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p109 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2202 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (¬p216 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2203 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p216 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2204 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p271 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2205 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (p216 G) → (¬p218 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2206 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p218 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p272 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2208 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (p218 G) → (¬p220 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2209 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p220 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2210 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p273 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (p220 G) → (¬p222 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2212 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p222 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2213 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p110 G) → (p274 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2214 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (p222 G) → (¬p224 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p110 G) → (p224 G) → (p275 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2218 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2219 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p111 G) → (¬p226 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2220 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p226 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2221 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p272 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p111 G) → (p226 G) → (¬p228 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2223 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p228 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2224 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p273 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2225 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p111 G) → (p228 G) → (¬p230 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2226 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p230 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2227 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p274 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2228 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p111 G) → (p230 G) → (¬p232 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2229 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p111 G) → (p232 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2231 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p111 G) → (p232 G) → (¬p234 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2234 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p112 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2236 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p112 G) → (p236 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2239 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p112 G) → (p238 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p112 G) → (p238 G) → (¬p240 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p112 G) → (p240 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2244 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p112 G) → (p240 G) → (¬p242 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2245 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p112 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2249 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p113 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2251 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p113 G) → (p246 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2254 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p113 G) → (p248 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2257 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p113 G) → (p250 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2263 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p114 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2265 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p114 G) → (p256 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2268 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p114 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2269 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p114 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2272 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (¬p226 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2273 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p226 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2274 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p276 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2275 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (p226 G) → (¬p228 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2276 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p228 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2277 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p277 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2278 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (p228 G) → (¬p230 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p230 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p278 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (p230 G) → (¬p232 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p232 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2283 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p279 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case04x08K16

