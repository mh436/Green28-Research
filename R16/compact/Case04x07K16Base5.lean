import Case04x07K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h1918 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (p196 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1921 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (p198 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1922 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (p200 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1926 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1927 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1929 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (p204 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1932 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (p206 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1935 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1936 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1937 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p79 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1941 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1943 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1945 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (p216 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1948 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (p217 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1950 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1951 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p80 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1953 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (¬p168 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1954 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p168 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p228 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (p168 G) → (¬p170 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1957 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p170 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1958 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p229 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (p170 G) → (¬p172 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1960 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p172 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1961 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p230 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1962 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (p172 G) → (¬p174 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1963 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p174 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1964 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p231 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1965 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (p174 G) → (¬p176 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1966 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p176 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1967 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p232 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1968 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p81 G) → (p176 G) → (¬p178 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1970 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p81 G) → (p233 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1972 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1973 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (¬p180 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1974 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p180 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1975 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p229 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1976 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (p180 G) → (¬p182 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1977 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p182 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1978 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p230 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1979 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (p182 G) → (¬p184 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p184 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1981 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p231 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1982 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (p184 G) → (¬p186 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1983 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p186 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1984 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p232 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1985 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (p186 G) → (¬p188 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p188 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1987 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p233 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1988 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p82 G) → (p188 G) → (¬p190 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1989 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p82 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1990 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1991 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1992 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p83 G) → (¬p192 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1993 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p192 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1995 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p83 G) → (p192 G) → (¬p194 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1996 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p194 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1997 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p231 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1998 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p83 G) → (p194 G) → (¬p196 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1999 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p196 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2000 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p232 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2001 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p83 G) → (p196 G) → (¬p198 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2002 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p198 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2004 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p83 G) → (p198 G) → (¬p200 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2005 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p83 G) → (p200 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2008 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2009 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (¬p230 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2011 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (p204 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2014 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (p206 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2017 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (p208 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2020 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2021 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p84 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2025 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (¬p230 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2026 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2028 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (p216 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2031 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (p217 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2034 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (p218 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2035 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2036 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p85 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2038 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (¬p180 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2039 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p180 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2040 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p234 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p180 G) → (¬p182 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p182 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2043 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p235 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2044 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p182 G) → (¬p184 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p184 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2046 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p236 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p184 G) → (¬p186 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p186 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2049 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p237 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p186 G) → (¬p188 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p188 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2052 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p238 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p188 G) → (¬p190 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p190 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2055 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p86 G) → (p239 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p86 G) → (p190 G) → (p239 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2057 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2059 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p192 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2061 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p87 G) → (p192 G) → (¬p194 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2062 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p194 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2063 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p236 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2064 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p87 G) → (p194 G) → (¬p196 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2065 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p196 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2066 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p237 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2067 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p87 G) → (p196 G) → (¬p198 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2068 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p198 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2069 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p238 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2070 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p87 G) → (p198 G) → (¬p200 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p200 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2072 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p239 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p87 G) → (p200 G) → (¬p202 G) → (p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2074 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p87 G) → (p202 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2075 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2076 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2078 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p204 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2080 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p88 G) → (p204 G) → (¬p206 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2081 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p206 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2082 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p237 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2083 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p88 G) → (p206 G) → (¬p208 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2084 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p208 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2085 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p238 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2086 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p88 G) → (p208 G) → (¬p210 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p210 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2088 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p239 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2089 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p88 G) → (p210 G) → (¬p212 G) → (p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2090 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2091 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p88 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2093 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2094 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2096 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p216 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2099 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p217 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2101 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p89 G) → (p217 G) → (¬p218 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2102 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p218 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2105 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2106 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2107 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p89 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2109 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p192 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2110 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p240 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2111 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p192 G) → (¬p194 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2112 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p194 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2113 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p241 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2114 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p194 G) → (¬p196 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2115 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p196 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2116 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p242 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2117 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p196 G) → (¬p198 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p198 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2119 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p243 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2120 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p198 G) → (¬p200 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2121 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p200 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2122 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p244 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2123 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p200 G) → (¬p202 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2124 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p202 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2125 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p90 G) → (p245 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2126 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p90 G) → (p202 G) → (p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2129 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p204 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2131 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p91 G) → (p204 G) → (¬p206 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p206 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p242 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p91 G) → (p206 G) → (¬p208 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p208 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p243 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p91 G) → (p208 G) → (¬p210 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p210 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p244 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p91 G) → (p210 G) → (¬p212 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2141 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p212 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2142 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p245 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2143 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p91 G) → (p212 G) → (¬p214 G) → (p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2144 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p91 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2146 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2148 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p216 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2151 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p217 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p243 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2154 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p218 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2155 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p244 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2156 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p92 G) → (p218 G) → (¬p219 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2157 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p219 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2158 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p245 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2159 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p92 G) → (p219 G) → (¬p220 G) → (p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2160 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2161 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p92 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2163 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p204 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2166 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p206 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2167 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p247 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2168 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p93 G) → (p206 G) → (¬p208 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p208 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2170 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p248 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2171 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p93 G) → (p208 G) → (¬p210 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2172 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p210 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2173 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p249 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p93 G) → (p210 G) → (¬p212 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2175 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p212 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2176 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p250 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2177 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p93 G) → (p212 G) → (¬p214 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2178 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p214 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2179 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p93 G) → (p251 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2180 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p93 G) → (p214 G) → (p251 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2183 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p216 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2186 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p217 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2189 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p218 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2190 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p249 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2191 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p94 G) → (p218 G) → (¬p219 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2192 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p219 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2193 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p250 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2194 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p94 G) → (p219 G) → (¬p220 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2195 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p220 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2196 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p251 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2197 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p94 G) → (p220 G) → (¬p221 G) → (p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2198 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p94 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2204 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p253 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2206 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p218 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p254 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2208 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p95 G) → (p218 G) → (¬p219 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2209 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p219 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2210 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p255 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p95 G) → (p219 G) → (¬p220 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2212 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p220 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2213 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p256 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2214 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p95 G) → (p220 G) → (¬p221 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2215 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p221 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2216 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p95 G) → (p257 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2217 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p95 G) → (p221 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2219 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p96 G) → (p156 G) → (¬p158 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2222 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p96 G) → (p158 G) → (¬p160 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2225 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p96 G) → (p160 G) → (¬p162 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2228 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p96 G) → (p162 G) → (¬p164 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2236 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (¬p168 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2239 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p168 G) → (¬p170 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p170 G) → (¬p172 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2245 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p172 G) → (¬p174 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2248 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p174 G) → (¬p176 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2251 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p176 G) → (¬p178 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2254 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p97 G) → (p178 G) → (p269 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2256 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (¬p180 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2259 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (p180 G) → (¬p182 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2262 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (p182 G) → (¬p184 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2265 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (p184 G) → (¬p186 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2268 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (p186 G) → (¬p188 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x07K16

