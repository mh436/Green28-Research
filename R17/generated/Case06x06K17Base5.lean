import Case06x06K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h1816 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p283 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1817 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p358 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1818 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p53 G) → (p283 G) → (¬p285 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1819 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p285 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1820 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p359 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p53 G) → (p285 G) → (¬p287 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1822 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p287 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p360 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p53 G) → (p287 G) → (¬p289 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p289 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1826 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p361 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1827 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p53 G) → (p289 G) → (¬p291 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p362 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1832 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (¬p293 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1835 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p293 G) → (¬p295 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1838 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p295 G) → (¬p297 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p297 G) → (¬p299 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p299 G) → (¬p301 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p301 G) → (¬p303 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1850 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p54 G) → (p303 G) → (p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1851 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1852 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1853 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p55 G) → (p283 G) → (¬p285 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1855 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p364 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1856 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p55 G) → (p285 G) → (¬p287 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p365 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p55 G) → (p287 G) → (¬p289 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p366 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p55 G) → (p289 G) → (¬p291 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1864 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p367 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1866 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p368 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1867 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p55 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1872 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p56 G) → (p295 G) → (¬p297 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1875 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p56 G) → (p297 G) → (¬p299 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p56 G) → (p299 G) → (¬p301 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1881 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p56 G) → (p301 G) → (¬p303 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1884 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p56 G) → (p303 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1891 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p57 G) → (p297 G) → (¬p299 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1894 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p57 G) → (p299 G) → (¬p301 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1897 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p57 G) → (p301 G) → (¬p303 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1900 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p57 G) → (p303 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1903 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p58 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=4) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1904 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p58 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1905 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p58 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1917 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p58 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1919 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1920 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1921 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p59 G) → (p259 G) → (¬p261 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1922 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p261 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1923 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p382 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p59 G) → (p261 G) → (¬p263 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1926 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p383 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1929 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p384 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1932 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p385 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1934 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p59 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1936 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1937 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p60 G) → (p269 G) → (¬p271 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1938 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p271 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1939 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p382 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1940 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p60 G) → (p271 G) → (¬p273 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1941 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p273 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1942 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p383 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1943 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p60 G) → (p273 G) → (¬p275 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p275 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1945 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p384 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1948 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p385 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1949 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p60 G) → (p277 G) → (¬p279 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p60 G) → (p386 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1954 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p61 G) → (¬p281 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1955 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p281 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1956 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p382 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1957 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p61 G) → (p281 G) → (¬p283 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1958 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p283 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1959 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p383 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1960 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p61 G) → (p283 G) → (¬p285 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1961 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p285 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1962 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p384 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1963 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p61 G) → (p285 G) → (¬p287 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1964 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p287 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1965 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p385 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1967 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p289 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1968 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p61 G) → (p386 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1974 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (¬p293 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1977 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (p293 G) → (¬p295 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (p295 G) → (¬p297 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1983 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (p297 G) → (¬p299 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (p299 G) → (¬p301 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1989 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p62 G) → (p301 G) → (¬p303 G) → (p387 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1991 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1992 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1993 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1996 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p388 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p389 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p390 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2004 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p391 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2005 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2006 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p63 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2007 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2008 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2009 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p64 G) → (p271 G) → (¬p273 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2010 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p273 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2011 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p388 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2012 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p64 G) → (p273 G) → (¬p275 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2013 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p275 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2014 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p389 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2015 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p64 G) → (p275 G) → (¬p277 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2016 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p277 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2017 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p390 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2020 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p391 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2023 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p64 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2024 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2025 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p65 G) → (p281 G) → (¬p283 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2026 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p283 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p388 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p65 G) → (p283 G) → (¬p285 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p285 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p389 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p65 G) → (p285 G) → (¬p287 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p287 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2033 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p390 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2034 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p65 G) → (p287 G) → (¬p289 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2035 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p289 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2036 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p391 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2037 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p65 G) → (p289 G) → (¬p291 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2038 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p291 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2039 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p392 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p65 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2042 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (¬p293 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2045 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p293 G) → (¬p295 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p295 G) → (¬p297 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p297 G) → (¬p299 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p299 G) → (¬p301 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2057 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p301 G) → (¬p303 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2060 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p66 G) → (p303 G) → (p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2061 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2062 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2063 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2066 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p394 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2069 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p395 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2072 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p396 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2074 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2075 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2076 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p67 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2077 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2078 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2081 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p394 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2082 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p68 G) → (p285 G) → (¬p287 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2083 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p287 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2084 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p395 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2085 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p68 G) → (p287 G) → (¬p289 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p396 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p68 G) → (p289 G) → (¬p291 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2090 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p397 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2093 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p68 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2098 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p69 G) → (p295 G) → (¬p297 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p69 G) → (p297 G) → (¬p299 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2104 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p69 G) → (p299 G) → (¬p301 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2107 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p69 G) → (p301 G) → (¬p303 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2110 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p69 G) → (p303 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2112 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2113 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2114 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2117 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p400 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p70 G) → (p287 G) → (¬p289 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2120 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p401 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2121 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p70 G) → (p289 G) → (¬p291 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p402 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2125 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p403 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2126 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2127 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p70 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2133 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p71 G) → (p297 G) → (¬p299 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2136 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p71 G) → (p299 G) → (¬p301 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2139 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p71 G) → (p301 G) → (¬p303 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2142 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p71 G) → (p303 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2157 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p72 G) → (p303 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2179 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p74 G) → (p261 G) → (¬p263 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2194 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p75 G) → (p271 G) → (¬p273 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2197 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p75 G) → (p273 G) → (¬p275 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2200 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p75 G) → (p275 G) → (¬p277 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p76 G) → (p281 G) → (¬p283 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2213 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p76 G) → (p283 G) → (¬p285 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2216 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p76 G) → (p285 G) → (¬p287 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2219 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p76 G) → (p287 G) → (¬p289 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2222 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p76 G) → (p289 G) → (¬p291 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (¬p293 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2230 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p293 G) → (¬p295 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2233 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p295 G) → (¬p297 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2236 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p297 G) → (¬p299 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2239 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p299 G) → (¬p301 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p301 G) → (¬p303 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2245 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p77 G) → (p303 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2246 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=5) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2247 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2248 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2249 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2252 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (p424 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2255 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (p425 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2257 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (p426 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2260 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p78 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2261 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2262 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2263 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2264 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p79 G) → (p273 G) → (¬p275 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2266 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p424 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2269 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p425 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p426 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2274 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2275 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2276 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p79 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2277 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2278 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2281 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p424 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2282 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p80 G) → (p285 G) → (¬p287 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2283 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p287 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p425 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p80 G) → (p287 G) → (¬p289 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2286 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p289 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p426 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p80 G) → (p289 G) → (¬p291 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p427 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2292 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2293 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p80 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2298 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p81 G) → (p295 G) → (¬p297 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2301 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p81 G) → (p297 G) → (¬p299 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2304 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p81 G) → (p299 G) → (¬p301 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2307 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p81 G) → (p301 G) → (¬p303 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2310 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p81 G) → (p303 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2312 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2314 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2315 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (¬p275 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2318 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (p430 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2321 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (p431 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2323 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2326 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p82 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2327 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2328 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2329 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case06x06K17

