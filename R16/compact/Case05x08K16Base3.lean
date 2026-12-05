import Case05x08K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K16

theorem h1903 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p401 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1906 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p86 G) → (¬p339 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1909 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p86 G) → (p339 G) → (¬p341 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1913 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p86 G) → (p343 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1919 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p87 G) → (¬p347 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1922 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p87 G) → (p347 G) → (¬p349 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p87 G) → (p349 G) → (¬p351 G) → (p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1928 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p88 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1929 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p88 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1932 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p88 G) → (p402 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1937 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p88 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1938 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p88 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1939 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p89 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1940 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p89 G) → (p331 G) → (¬p333 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1943 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p89 G) → (p333 G) → (¬p335 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1946 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p89 G) → (p335 G) → (¬p337 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1948 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p89 G) → (p404 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1951 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p90 G) → (¬p339 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1954 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p90 G) → (p339 G) → (¬p341 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1955 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p90 G) → (p341 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1956 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p90 G) → (p403 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1957 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p90 G) → (p341 G) → (¬p343 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1959 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p90 G) → (p404 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1965 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p91 G) → (¬p347 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1968 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p91 G) → (p347 G) → (¬p349 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1971 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p91 G) → (p349 G) → (¬p351 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1974 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p91 G) → (p351 G) → (¬p353 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1980 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p92 G) → (p406 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1985 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p92 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1993 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p93 G) → (p407 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p94 G) → (p347 G) → (¬p349 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2005 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p94 G) → (p349 G) → (¬p351 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2008 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p94 G) → (p351 G) → (¬p353 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2011 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p94 G) → (p353 G) → (p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2016 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p95 G) → (p410 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2027 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p96 G) → (p349 G) → (¬p351 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2030 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p96 G) → (p351 G) → (¬p353 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p96 G) → (p353 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2040 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p97 G) → (p351 G) → (¬p353 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2043 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p97 G) → (p353 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2058 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p99 G) → (p309 G) → (¬p311 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2068 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p100 G) → (p315 G) → (¬p317 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2071 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p100 G) → (p317 G) → (¬p319 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2079 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p101 G) → (¬p323 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2082 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p101 G) → (p323 G) → (¬p325 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2085 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p101 G) → (p325 G) → (¬p327 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2093 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p102 G) → (¬p331 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2096 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p102 G) → (p331 G) → (¬p333 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2099 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p102 G) → (p333 G) → (¬p335 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2106 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p103 G) → (¬p339 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2109 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p103 G) → (p339 G) → (¬p341 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p104 G) → (¬p347 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2121 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p104 G) → (p347 G) → (¬p349 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2125 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p105 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2127 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p105 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2130 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p105 G) → (p426 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2132 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p105 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2133 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p105 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2139 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p106 G) → (p426 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2145 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p106 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2146 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p107 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2147 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p107 G) → (p323 G) → (¬p325 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2149 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p107 G) → (p426 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2150 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p107 G) → (p325 G) → (¬p327 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2152 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p107 G) → (p427 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2155 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p107 G) → (p428 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2157 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p107 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2160 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p108 G) → (p426 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2161 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p108 G) → (p331 G) → (¬p333 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2163 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p108 G) → (p427 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p108 G) → (p333 G) → (¬p335 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2167 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p108 G) → (p335 G) → (¬p337 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p108 G) → (p429 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2175 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p109 G) → (p339 G) → (¬p341 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2178 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p109 G) → (p341 G) → (¬p343 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2180 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p109 G) → (p429 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2185 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p110 G) → (¬p347 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2188 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p110 G) → (p347 G) → (¬p349 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2191 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p110 G) → (p349 G) → (¬p351 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2196 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p111 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2201 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p111 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2203 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p111 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2204 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2205 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2208 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (p430 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (p431 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2213 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2214 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p112 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2221 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p113 G) → (p431 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p113 G) → (p335 G) → (¬p337 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2224 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p113 G) → (p432 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2233 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p114 G) → (p341 G) → (¬p343 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2244 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p115 G) → (p347 G) → (¬p349 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2247 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p115 G) → (p349 G) → (¬p351 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2250 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p115 G) → (p351 G) → (¬p353 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2254 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p116 G) → (¬p327 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2257 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p116 G) → (p434 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2259 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p116 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2261 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p116 G) → (p437 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2266 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p117 G) → (p434 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p117 G) → (p437 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2276 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p118 G) → (p434 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p119 G) → (p347 G) → (¬p349 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2291 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p119 G) → (p349 G) → (¬p351 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2294 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p119 G) → (p351 G) → (¬p353 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2297 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p119 G) → (p353 G) → (p437 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2305 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p120 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2307 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p120 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2318 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p121 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2323 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p122 G) → (p349 G) → (¬p351 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2326 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p122 G) → (p351 G) → (¬p353 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2329 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p122 G) → (p353 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2333 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p123 G) → (¬p343 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm (level_lo (i:=4) (j:=5) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2338 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p123 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2340 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p123 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2346 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p124 G) → (p351 G) → (¬p353 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p124 G) → (p353 G) → (p443 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2362 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p126 G) → (¬p306 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2363 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p126 G) → (p306 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p126 G) → (p358 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p126 G) → (p306 G) → (¬p308 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2375 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p127 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2380 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p127 G) → (p316 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2436 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p133 G) → (¬p314 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2437 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p133 G) → (p314 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2438 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p133 G) → (p362 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2439 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p133 G) → (p314 G) → (¬p316 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2440 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p133 G) → (p316 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2442 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p133 G) → (p316 G) → (¬p318 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2449 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p134 G) → (¬p362 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2450 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p134 G) → (¬p322 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2454 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p134 G) → (p324 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2464 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p135 G) → (p330 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2467 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p135 G) → (p332 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p136 G) → (p338 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2485 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p137 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2500 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p139 G) → (¬p322 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2501 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p139 G) → (p322 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2503 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p139 G) → (p322 G) → (¬p324 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2504 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p139 G) → (p324 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2506 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p139 G) → (p324 G) → (¬p326 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2513 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p140 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2514 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p140 G) → (¬p330 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2515 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p140 G) → (p330 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2516 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p140 G) → (p367 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2517 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p140 G) → (p330 G) → (¬p332 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2518 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p140 G) → (p332 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2520 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p140 G) → (p332 G) → (¬p334 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2521 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p140 G) → (p334 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2526 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p141 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2528 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p141 G) → (p338 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2531 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p141 G) → (p340 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2537 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p142 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2540 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p142 G) → (p346 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2544 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p142 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2547 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p143 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2549 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p143 G) → (¬p369 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2551 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p143 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2552 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p143 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2553 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p143 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2555 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p144 G) → (¬p330 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2556 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p144 G) → (p330 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2558 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p144 G) → (p330 G) → (¬p332 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2559 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p144 G) → (p332 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2561 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p144 G) → (p332 G) → (¬p334 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2562 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p144 G) → (p334 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2564 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p144 G) → (p334 G) → (¬p336 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p144 G) → (p336 G) → (p373 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2569 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p145 G) → (¬p338 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2572 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p145 G) → (p338 G) → (¬p340 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p145 G) → (p340 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2575 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p145 G) → (p340 G) → (¬p342 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2586 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p146 G) → (p348 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2593 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p147 G) → (¬p372 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2595 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p147 G) → (p354 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2598 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p147 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2599 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p147 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2604 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p148 G) → (p338 G) → (¬p340 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2607 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p148 G) → (p340 G) → (¬p342 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2610 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p148 G) → (p342 G) → (¬p344 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2613 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p148 G) → (p344 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2632 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p150 G) → (p355 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2635 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p150 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2645 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p151 G) → (p380 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2647 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p151 G) → (p352 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2652 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p152 G) → (p354 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2655 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p152 G) → (p355 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2657 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p152 G) → (p355 G) → (¬p356 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p152 G) → (p356 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2661 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p152 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2669 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p153 G) → (p356 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2670 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p153 G) → (p384 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2671 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p153 G) → (p356 G) → (¬p357 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2672 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p153 G) → (p357 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p153 G) → (p385 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2674 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p153 G) → (p357 G) → (p385 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2675 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p154 G) → (¬p306 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2676 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p154 G) → (p306 G) → (¬p308 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2678 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p154 G) → (p390 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2687 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p155 G) → (¬p314 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2688 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p155 G) → (p314 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2691 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p155 G) → (p316 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2701 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p156 G) → (¬p322 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2751 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p161 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2752 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p161 G) → (p314 G) → (¬p316 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2753 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p161 G) → (p316 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2754 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p161 G) → (p394 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2755 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p161 G) → (p316 G) → (¬p318 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2757 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p161 G) → (p395 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p162 G) → (¬p322 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2764 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p322 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p394 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p162 G) → (p322 G) → (¬p324 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2767 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p324 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2768 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p395 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2769 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p162 G) → (p324 G) → (¬p326 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2770 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p326 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2771 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p162 G) → (p396 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2772 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p162 G) → (p326 G) → (¬p328 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2776 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p163 G) → (¬p394 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2777 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p163 G) → (¬p330 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2778 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p163 G) → (p330 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p163 G) → (p395 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2780 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p163 G) → (p330 G) → (¬p332 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2781 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p163 G) → (p332 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2783 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p163 G) → (p332 G) → (¬p334 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p163 G) → (p334 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2789 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p164 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2790 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p164 G) → (¬p338 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2791 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p164 G) → (p338 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2793 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p164 G) → (p338 G) → (¬p340 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2794 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p164 G) → (p340 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2801 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p165 G) → (¬p396 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2803 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p165 G) → (p346 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2807 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p165 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2810 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p166 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2812 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p166 G) → (¬p397 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2814 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p166 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2815 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p166 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2816 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p166 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x08K16

