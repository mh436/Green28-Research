import Case06x07K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K16

theorem h2036 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p88 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2037 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p88 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2040 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p88 G) → (p449 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2046 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p89 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2047 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p89 G) → (p360 G) → (¬p362 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2049 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p89 G) → (p449 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p89 G) → (p362 G) → (¬p364 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2052 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p89 G) → (p450 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p90 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2057 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p90 G) → (p366 G) → (¬p368 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2060 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p90 G) → (p368 G) → (¬p370 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2063 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p90 G) → (p370 G) → (¬p372 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2068 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p91 G) → (¬p374 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2071 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p91 G) → (p374 G) → (¬p376 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2074 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p91 G) → (p376 G) → (¬p378 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2077 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p91 G) → (p378 G) → (¬p380 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2080 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p91 G) → (p380 G) → (p452 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2086 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p92 G) → (p453 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p92 G) → (p454 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2100 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p93 G) → (p455 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2103 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p94 G) → (p374 G) → (¬p376 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2106 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p94 G) → (p376 G) → (¬p378 G) → (p453 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2109 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p94 G) → (p378 G) → (¬p380 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2112 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p94 G) → (p380 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2122 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p95 G) → (p459 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2132 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p96 G) → (p380 G) → (p458 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2166 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p100 G) → (p352 G) → (¬p354 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2169 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p100 G) → (p354 G) → (¬p356 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2176 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p101 G) → (p358 G) → (¬p360 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2179 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p101 G) → (p360 G) → (¬p362 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2182 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p101 G) → (p362 G) → (¬p364 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p102 G) → (¬p366 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2190 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p102 G) → (p366 G) → (¬p368 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2193 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p102 G) → (p368 G) → (¬p370 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2196 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p102 G) → (p370 G) → (¬p372 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2201 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p103 G) → (¬p374 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2204 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p103 G) → (p374 G) → (¬p376 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2207 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p103 G) → (p376 G) → (¬p378 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p103 G) → (p378 G) → (¬p380 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2215 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p104 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2217 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p104 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2220 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p104 G) → (p476 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2226 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p105 G) → (p473 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2230 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p105 G) → (p476 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2232 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p106 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2235 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p106 G) → (p473 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2238 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p106 G) → (p474 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2245 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p107 G) → (p473 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2246 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p107 G) → (p368 G) → (¬p370 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2248 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p107 G) → (p474 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2249 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p107 G) → (p370 G) → (¬p372 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2257 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p108 G) → (p374 G) → (¬p376 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2260 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p108 G) → (p376 G) → (¬p378 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2263 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p108 G) → (p378 G) → (¬p380 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2266 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p108 G) → (p380 G) → (p476 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2270 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p109 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2275 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p109 G) → (p480 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2281 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p110 G) → (p477 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p110 G) → (p480 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2290 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p111 G) → (p477 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2291 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p111 G) → (p370 G) → (¬p372 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2304 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p112 G) → (p378 G) → (¬p380 G) → (p478 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2307 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p112 G) → (p380 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2314 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p113 G) → (p481 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2317 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p113 G) → (p484 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2323 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p114 G) → (p481 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p115 G) → (p380 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2342 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p116 G) → (¬p372 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm (level_lo (i:=5) (j:=4) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2344 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p116 G) → (p485 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2347 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p116 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2367 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p119 G) → (¬p341 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2368 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p119 G) → (p341 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2369 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p119 G) → (p385 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2380 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p120 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2382 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p120 G) → (p349 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2385 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p120 G) → (p351 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2393 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p121 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2398 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p121 G) → (p359 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2407 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p122 G) → (p365 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p122 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=2) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2416 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p123 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2431 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p125 G) → (¬p349 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2432 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p125 G) → (p349 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2434 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p125 G) → (p349 G) → (¬p351 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2440 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p125 G) → (p353 G) → (¬p355 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2445 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p126 G) → (¬p357 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2448 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p126 G) → (p357 G) → (¬p359 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2454 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p126 G) → (p361 G) → (¬p363 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2471 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p128 G) → (p373 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2489 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p130 G) → (p357 G) → (¬p359 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2492 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p130 G) → (p359 G) → (¬p361 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2495 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p130 G) → (p361 G) → (¬p363 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2498 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p130 G) → (p363 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2500 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p131 G) → (¬p365 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2501 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p131 G) → (p365 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2503 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p131 G) → (p365 G) → (¬p367 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2504 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p131 G) → (p367 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2506 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p131 G) → (p367 G) → (¬p369 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2509 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p131 G) → (p369 G) → (¬p371 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2514 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p132 G) → (p373 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2532 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p134 G) → (¬p365 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2533 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p134 G) → (p365 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2534 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p134 G) → (p397 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2535 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p134 G) → (p365 G) → (¬p367 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2538 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p134 G) → (p367 G) → (¬p369 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2541 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p134 G) → (p369 G) → (¬p371 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2544 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p134 G) → (p371 G) → (p400 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2546 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p135 G) → (¬p373 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2549 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p135 G) → (p373 G) → (¬p375 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p135 G) → (p375 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2552 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p135 G) → (p375 G) → (¬p377 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2555 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p135 G) → (p377 G) → (¬p379 G) → (p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2568 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p137 G) → (¬p373 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2571 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p137 G) → (p373 G) → (¬p375 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2574 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p137 G) → (p375 G) → (¬p377 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2575 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p137 G) → (p377 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2576 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p137 G) → (p403 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2577 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p137 G) → (p377 G) → (¬p379 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2580 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p137 G) → (p379 G) → (p404 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2591 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p138 G) → (p383 G) → (¬p384 G) → (p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2602 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p139 G) → (p383 G) → (¬p384 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2605 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p139 G) → (p384 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2606 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p140 G) → (¬p341 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2607 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p140 G) → (p341 G) → (¬p343 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2619 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p141 G) → (p349 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2622 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p141 G) → (p351 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2633 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p142 G) → (p357 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2636 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p142 G) → (p359 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2644 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p143 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2646 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p143 G) → (p365 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2649 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p143 G) → (p367 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2658 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p144 G) → (p373 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2661 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p144 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=3) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2667 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p145 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2674 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p146 G) → (p349 G) → (¬p351 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2675 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p146 G) → (p351 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2685 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p147 G) → (¬p357 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2688 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p147 G) → (p357 G) → (¬p359 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2690 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p147 G) → (p418 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2691 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p147 G) → (p359 G) → (¬p361 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2699 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p148 G) → (¬p365 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2702 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p148 G) → (p365 G) → (¬p367 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2705 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p148 G) → (p367 G) → (¬p369 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2708 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p148 G) → (p369 G) → (¬p371 G) → (p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2713 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p149 G) → (p373 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p151 G) → (p357 G) → (¬p359 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2735 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p151 G) → (p359 G) → (¬p361 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2738 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p151 G) → (p361 G) → (¬p363 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2741 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p151 G) → (p363 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2743 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p152 G) → (¬p365 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2744 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p152 G) → (p365 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2745 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p152 G) → (p421 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2746 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p152 G) → (p365 G) → (¬p367 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2747 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p152 G) → (p367 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2748 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p152 G) → (p422 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2749 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p152 G) → (p367 G) → (¬p369 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2752 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p152 G) → (p369 G) → (¬p371 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2755 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p152 G) → (p371 G) → (p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2757 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p153 G) → (¬p373 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2760 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p153 G) → (p373 G) → (¬p375 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2763 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p153 G) → (p375 G) → (¬p377 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2780 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p155 G) → (p365 G) → (¬p367 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2782 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p155 G) → (p425 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2783 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p155 G) → (p367 G) → (¬p369 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2785 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p155 G) → (p426 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2786 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p155 G) → (p369 G) → (¬p371 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2789 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p155 G) → (p371 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2790 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p155 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2793 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p425 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2794 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p156 G) → (p373 G) → (¬p375 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2795 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p375 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p426 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2797 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p156 G) → (p375 G) → (¬p377 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2798 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p377 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p427 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2800 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p156 G) → (p377 G) → (¬p379 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2801 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p379 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p156 G) → (p428 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2803 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p156 G) → (p379 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2814 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p157 G) → (p383 G) → (¬p384 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2820 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p158 G) → (p375 G) → (¬p377 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2823 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p158 G) → (p377 G) → (¬p379 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2826 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p158 G) → (p379 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2827 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p158 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2840 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p159 G) → (p384 G) → (p432 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2854 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p161 G) → (¬p343 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2855 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p161 G) → (p343 G) → (¬p345 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2865 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p162 G) → (p349 G) → (¬p351 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2866 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p162 G) → (p351 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2876 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p163 G) → (¬p357 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2879 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p163 G) → (p357 G) → (¬p359 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2885 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p163 G) → (p361 G) → (¬p363 G) → (p443 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2890 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p164 G) → (¬p365 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2896 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p164 G) → (p367 G) → (¬p369 G) → (p443 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2902 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p165 G) → (¬p442 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2926 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p167 G) → (p445 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2937 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p168 G) → (p359 G) → (¬p361 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2940 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p168 G) → (p361 G) → (¬p363 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p168 G) → (p363 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2959 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p170 G) → (¬p373 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2960 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p170 G) → (p373 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2962 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p170 G) → (p373 G) → (¬p375 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2965 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p170 G) → (p375 G) → (¬p377 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2968 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p170 G) → (p377 G) → (¬p379 G) → (p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2993 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p173 G) → (p365 G) → (¬p367 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2996 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p173 G) → (p367 G) → (¬p369 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2999 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p173 G) → (p369 G) → (¬p371 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p173 G) → (p371 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3003 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p173 G) → (p452 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3004 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p174 G) → (¬p373 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3007 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p174 G) → (p373 G) → (¬p375 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3008 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p174 G) → (p375 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3010 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p174 G) → (p375 G) → (¬p377 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3013 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p174 G) → (p377 G) → (¬p379 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3015 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p174 G) → (p452 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3016 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p174 G) → (p379 G) → (p452 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3024 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p175 G) → (p382 G) → (¬p383 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3027 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p175 G) → (p383 G) → (¬p384 G) → (p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3047 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p177 G) → (p377 G) → (¬p379 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3050 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p177 G) → (p379 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3051 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p177 G) → (p456 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3075 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p179 G) → (p460 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3086 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p180 G) → (p384 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3102 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p182 G) → (p345 G) → (¬p347 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3111 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p183 G) → (p351 G) → (¬p353 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3114 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p183 G) → (p353 G) → (¬p355 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3117 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p183 G) → (p355 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3121 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p184 G) → (p357 G) → (¬p359 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3124 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p184 G) → (p359 G) → (¬p361 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3127 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p184 G) → (p361 G) → (¬p363 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3130 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p184 G) → (p363 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3132 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p185 G) → (¬p365 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3135 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p185 G) → (p365 G) → (¬p367 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3138 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p185 G) → (p367 G) → (¬p369 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3141 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p185 G) → (p369 G) → (¬p371 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3144 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p185 G) → (p371 G) → (p472 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3146 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p186 G) → (¬p373 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3149 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p186 G) → (p373 G) → (¬p375 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3152 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p186 G) → (p375 G) → (¬p377 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3155 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p186 G) → (p377 G) → (¬p379 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

end Green28R16.Case06x07K16

