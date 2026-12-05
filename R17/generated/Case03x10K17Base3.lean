import Case03x10K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x10K17

theorem h1764 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p90 G) → (p270 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1765 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p90 G) → (p207 G) → (¬p209 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1766 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p90 G) → (p209 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1767 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p90 G) → (p271 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1768 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p90 G) → (p209 G) → (¬p211 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p90 G) → (p272 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1771 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p90 G) → (p211 G) → (¬p213 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p90 G) → (p273 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p217 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1781 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p271 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1782 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p91 G) → (p217 G) → (¬p219 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1783 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p219 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1784 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p272 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1785 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p91 G) → (p219 G) → (¬p221 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1786 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p221 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1787 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p91 G) → (p273 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1796 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p92 G) → (p227 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p92 G) → (p272 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p92 G) → (p227 G) → (¬p229 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p92 G) → (p229 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p92 G) → (p273 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1810 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p93 G) → (p235 G) → (¬p237 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1813 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p93 G) → (p237 G) → (¬p239 G) → (p273 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1823 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p94 G) → (p275 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1826 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p94 G) → (p276 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1829 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p94 G) → (p277 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p94 G) → (p278 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1837 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p95 G) → (p275 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p95 G) → (p219 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1840 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p95 G) → (p276 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1841 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p95 G) → (p219 G) → (¬p221 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p95 G) → (p277 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1844 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p95 G) → (p221 G) → (¬p223 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p95 G) → (p278 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p227 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1854 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p276 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1855 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p96 G) → (p227 G) → (¬p229 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p229 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1857 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p277 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1858 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p96 G) → (p229 G) → (¬p231 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1859 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p231 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1860 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p96 G) → (p278 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p97 G) → (p237 G) → (¬p239 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1874 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p97 G) → (p239 G) → (¬p241 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1880 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p98 G) → (p279 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1883 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p98 G) → (p280 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1886 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p98 G) → (p281 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1889 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p98 G) → (p282 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1891 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p98 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1897 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p280 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1899 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p229 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p281 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p99 G) → (p229 G) → (¬p231 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1902 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p231 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p282 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1904 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p99 G) → (p231 G) → (¬p233 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1906 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p99 G) → (p283 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1918 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p100 G) → (p239 G) → (¬p241 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p100 G) → (p241 G) → (¬p243 G) → (p283 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1926 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p101 G) → (p284 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1932 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p101 G) → (p286 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1935 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p101 G) → (p287 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1937 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p101 G) → (p288 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1953 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p102 G) → (p243 G) → (p288 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1969 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p104 G) → (¬p164 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1972 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p104 G) → (p164 G) → (¬p166 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1975 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p104 G) → (p166 G) → (¬p168 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1978 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p104 G) → (p168 G) → (¬p170 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p105 G) → (¬p174 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1989 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p105 G) → (p174 G) → (¬p176 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1992 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p105 G) → (p176 G) → (¬p178 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1995 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p105 G) → (p178 G) → (¬p180 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2002 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p106 G) → (¬p184 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2005 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p106 G) → (p184 G) → (¬p186 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2008 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p106 G) → (p186 G) → (¬p188 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2017 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p107 G) → (¬p194 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2020 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p107 G) → (p194 G) → (¬p196 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2031 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p108 G) → (¬p204 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2088 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p113 G) → (p254 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2089 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p113 G) → (p174 G) → (¬p176 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2091 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p113 G) → (p255 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p113 G) → (p176 G) → (¬p178 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2095 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p113 G) → (p178 G) → (¬p180 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2098 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p113 G) → (p180 G) → (¬p182 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2104 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p184 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2105 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p255 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2106 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p114 G) → (p184 G) → (¬p186 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2107 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p186 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2108 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p256 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2109 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p114 G) → (p186 G) → (¬p188 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2110 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p188 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2111 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p257 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p114 G) → (p188 G) → (¬p190 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2113 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p114 G) → (p190 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2120 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p115 G) → (p194 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2122 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p115 G) → (p194 G) → (¬p196 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p115 G) → (p196 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2125 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p115 G) → (p196 G) → (¬p198 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p115 G) → (p198 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p116 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2135 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p116 G) → (p204 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2138 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p116 G) → (p206 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2141 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p116 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2147 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p117 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2149 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p117 G) → (p214 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p117 G) → (p216 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2162 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p118 G) → (p224 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2194 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p186 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2195 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p260 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2196 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p121 G) → (p186 G) → (¬p188 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2197 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p188 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2198 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p261 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2199 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p121 G) → (p188 G) → (¬p190 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2200 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p190 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2201 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p121 G) → (p262 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2202 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p121 G) → (p190 G) → (¬p192 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2209 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p260 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2210 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p122 G) → (p194 G) → (¬p196 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2211 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p196 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2212 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p261 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2213 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p122 G) → (p196 G) → (¬p198 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2214 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p198 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p262 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2216 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p122 G) → (p198 G) → (¬p200 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p122 G) → (p200 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2225 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p123 G) → (p261 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2226 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p123 G) → (p204 G) → (¬p206 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p123 G) → (p206 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2228 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p123 G) → (p262 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2229 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p123 G) → (p206 G) → (¬p208 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2230 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p123 G) → (p208 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2233 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p123 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2239 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p124 G) → (p214 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2240 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p124 G) → (p262 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2241 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p124 G) → (p214 G) → (¬p216 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p124 G) → (p216 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2245 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p124 G) → (p218 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2251 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p125 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2253 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p125 G) → (p224 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2256 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p125 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2266 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p126 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2288 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p128 G) → (p196 G) → (¬p198 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2289 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p128 G) → (p198 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2290 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p128 G) → (p266 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2291 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p128 G) → (p198 G) → (¬p200 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2292 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p128 G) → (p200 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2293 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p128 G) → (p267 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2294 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p128 G) → (p200 G) → (¬p202 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2300 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p204 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2303 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p206 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2304 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p266 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2305 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p129 G) → (p206 G) → (¬p208 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2306 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p208 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2307 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p267 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2308 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p129 G) → (p208 G) → (¬p210 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2309 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p210 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2312 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p129 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p130 G) → (p214 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2319 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p130 G) → (p216 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2320 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p130 G) → (p267 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2321 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p130 G) → (p216 G) → (¬p218 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2322 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p130 G) → (p218 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2325 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p130 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2331 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p131 G) → (p224 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2334 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p131 G) → (p226 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2337 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p131 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2343 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p132 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=1) (j:=8) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2345 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p132 G) → (p234 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2348 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p132 G) → (p236 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2358 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p133 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2365 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p269 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2368 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p270 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2369 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p134 G) → (p206 G) → (¬p208 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2370 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p208 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2371 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p271 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2372 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p134 G) → (p208 G) → (¬p210 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2373 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p210 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2374 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p272 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2375 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p134 G) → (p210 G) → (¬p212 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2376 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p212 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2377 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p134 G) → (p273 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2378 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p134 G) → (p212 G) → (p273 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2386 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p135 G) → (p216 G) → (¬p218 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2387 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p135 G) → (p218 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2388 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p135 G) → (p272 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2389 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p135 G) → (p218 G) → (¬p220 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2390 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p135 G) → (p220 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2393 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p135 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2400 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p136 G) → (p226 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2401 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p136 G) → (p272 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2403 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p136 G) → (p228 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2406 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p136 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2415 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p137 G) → (p236 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2418 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p137 G) → (p238 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2426 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p138 G) → (p244 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2429 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p138 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2438 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p275 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2440 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p218 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2441 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p276 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2443 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p220 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2444 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p277 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2445 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p139 G) → (p220 G) → (¬p222 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2446 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p222 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2447 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p139 G) → (p278 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p139 G) → (p222 G) → (p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2454 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p226 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2457 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p228 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2458 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p277 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2459 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p140 G) → (p228 G) → (¬p230 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2460 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p230 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2461 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p278 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2462 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p140 G) → (p230 G) → (¬p232 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2463 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p140 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2467 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p141 G) → (p234 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2470 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p141 G) → (p236 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p141 G) → (p238 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p141 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2485 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p142 G) → (p245 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2488 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p142 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2490 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p142 G) → (p248 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2498 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p143 G) → (p228 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2499 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p143 G) → (p281 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2501 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p143 G) → (p230 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2502 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p143 G) → (p282 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2503 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p143 G) → (p230 G) → (¬p232 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2505 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p143 G) → (p283 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2506 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p143 G) → (p232 G) → (p283 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2512 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p144 G) → (p236 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2515 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p144 G) → (p238 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2518 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p144 G) → (p240 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2521 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p144 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2534 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p145 G) → (p247 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2535 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p145 G) → (p248 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2542 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p146 G) → (p236 G) → (¬p238 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2543 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p146 G) → (p238 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2544 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p146 G) → (p286 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2546 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p146 G) → (p240 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2547 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p146 G) → (p287 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2548 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p146 G) → (p240 G) → (¬p242 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p146 G) → (p288 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

end Green28R16.Case03x10K17

