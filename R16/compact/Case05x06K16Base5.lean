import Case05x06K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h1944 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p210 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1947 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1948 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1949 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1950 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1951 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1953 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (p216 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1956 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (p218 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1959 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (p220 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1962 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1963 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p75 G) → (p224 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1965 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1966 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1967 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1968 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1970 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (p228 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1973 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (p229 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1976 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1977 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p76 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1980 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p77 G) → (¬p192 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1981 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p192 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1982 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p240 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1983 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p77 G) → (p192 G) → (¬p194 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1984 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p194 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1985 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p241 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1986 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p77 G) → (p194 G) → (¬p196 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1987 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p196 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1988 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p242 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1989 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p77 G) → (p196 G) → (¬p198 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1990 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p198 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1991 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p243 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1992 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p77 G) → (p198 G) → (¬p200 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1993 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p200 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1994 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p77 G) → (p244 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2000 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p78 G) → (¬p204 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2001 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p204 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2002 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p241 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2003 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p78 G) → (p204 G) → (¬p206 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2004 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p206 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2005 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p242 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2006 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p78 G) → (p206 G) → (¬p208 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2007 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p208 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2008 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p243 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2009 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p78 G) → (p208 G) → (¬p210 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2010 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p210 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2011 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p244 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p212 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2016 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p78 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2017 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2018 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2019 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p79 G) → (¬p216 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2020 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p216 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2021 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p242 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p79 G) → (p216 G) → (¬p218 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p218 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p243 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p79 G) → (p218 G) → (¬p220 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p220 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p244 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2029 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p222 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2032 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p79 G) → (p224 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2034 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2035 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2036 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2038 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (p228 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2041 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (p229 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2044 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (p230 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2047 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2048 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p80 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2050 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (¬p204 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2051 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p204 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2052 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p246 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p204 G) → (¬p206 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p206 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2055 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p247 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p206 G) → (¬p208 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2057 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p208 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2058 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p248 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2059 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p208 G) → (¬p210 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2060 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p210 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2061 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p249 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p210 G) → (¬p212 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2063 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p212 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2064 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p250 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2065 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p212 G) → (¬p214 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2066 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p214 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2067 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p81 G) → (p251 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2068 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p81 G) → (p214 G) → (p251 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2069 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2071 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p216 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2072 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p247 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p82 G) → (p216 G) → (¬p218 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2074 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p218 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2075 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p248 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2076 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p82 G) → (p218 G) → (¬p220 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2077 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p220 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2078 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p249 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2079 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p82 G) → (p220 G) → (¬p222 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2080 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p222 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p250 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2082 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p82 G) → (p222 G) → (¬p224 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2083 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p224 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2084 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p251 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2085 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p82 G) → (p224 G) → (¬p226 G) → (p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2086 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p82 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2087 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2088 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2090 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p228 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p229 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2094 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p249 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2095 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p83 G) → (p229 G) → (¬p230 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2096 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p230 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2097 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p250 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2098 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p83 G) → (p230 G) → (¬p231 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2099 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p231 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2100 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p251 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2101 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p83 G) → (p231 G) → (¬p232 G) → (p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2102 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2103 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p83 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2105 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p216 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2106 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p252 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2107 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p216 G) → (¬p218 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2108 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p218 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2109 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p253 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2110 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p218 G) → (¬p220 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2111 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p220 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2112 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p254 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2113 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p220 G) → (¬p222 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2114 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p222 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2115 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p255 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2116 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p222 G) → (¬p224 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2117 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p224 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2118 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p256 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2119 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p224 G) → (¬p226 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2120 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p226 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2121 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p84 G) → (p257 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2122 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p84 G) → (p226 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2123 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (¬p252 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2125 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p228 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2127 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p85 G) → (p228 G) → (¬p229 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2128 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p229 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p85 G) → (p229 G) → (¬p230 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2131 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p230 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2132 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p255 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2133 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p85 G) → (p230 G) → (¬p231 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2134 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p231 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2135 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p256 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2136 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p85 G) → (p231 G) → (¬p232 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2137 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p232 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2138 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p257 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2139 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p85 G) → (p232 G) → (¬p233 G) → (p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2140 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p85 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2142 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p228 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2144 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p228 G) → (¬p229 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2145 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p229 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2147 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p229 G) → (¬p230 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2148 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p230 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2149 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p260 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2150 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p230 G) → (¬p231 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2151 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p231 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p261 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2153 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p231 G) → (¬p232 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2154 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p232 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2155 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p262 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2156 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p232 G) → (¬p233 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2157 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p233 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2158 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p86 G) → (p263 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2159 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p86 G) → (p233 G) → (p263 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2160 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2161 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p87 G) → (p180 G) → (¬p182 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2162 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p182 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p270 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p87 G) → (p182 G) → (¬p184 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2165 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p184 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2166 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p271 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2167 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p87 G) → (p184 G) → (¬p186 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p272 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2170 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p87 G) → (p186 G) → (¬p188 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2171 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p188 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2172 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p273 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2175 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p87 G) → (p274 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2178 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (¬p192 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2179 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p192 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2180 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p270 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2181 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (p192 G) → (¬p194 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2182 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p194 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2183 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p271 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2184 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (p194 G) → (¬p196 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2185 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p196 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2186 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p272 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2187 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (p196 G) → (¬p198 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2188 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p198 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2189 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p273 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2190 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (p198 G) → (¬p200 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2191 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p200 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2192 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p274 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2193 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p88 G) → (p200 G) → (¬p202 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2194 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p202 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2195 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p88 G) → (p275 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2197 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2198 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p89 G) → (¬p204 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2199 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p204 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2200 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p271 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2201 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p89 G) → (p204 G) → (¬p206 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2202 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p206 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2203 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p272 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2204 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p89 G) → (p206 G) → (¬p208 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2205 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p208 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2206 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p273 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2207 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p89 G) → (p208 G) → (¬p210 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2208 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p210 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2209 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p274 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p212 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2213 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p89 G) → (p212 G) → (¬p214 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2214 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p89 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2215 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2216 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2217 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p90 G) → (¬p216 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2218 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p216 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2219 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p272 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2220 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p90 G) → (p216 G) → (¬p218 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2221 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p218 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2222 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p273 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2223 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p90 G) → (p218 G) → (¬p220 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2224 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p220 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2226 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p90 G) → (p220 G) → (¬p222 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p90 G) → (p222 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2229 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p90 G) → (p222 G) → (¬p224 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2232 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2233 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2234 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2236 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p228 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2238 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p91 G) → (p228 G) → (¬p229 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2239 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p229 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2240 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p274 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2242 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p230 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2245 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2246 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x06K16

