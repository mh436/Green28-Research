import Case04x09K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K16

theorem h2073 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p117 G) → (p359 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2076 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p117 G) → (p360 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2078 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p117 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2085 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p118 G) → (p293 G) → (¬p295 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2088 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p118 G) → (p295 G) → (¬p297 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2091 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p118 G) → (p297 G) → (p361 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2099 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p119 G) → (p363 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2101 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p119 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2102 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p119 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2110 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p120 G) → (p295 G) → (¬p297 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2113 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p120 G) → (p297 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2126 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p122 G) → (¬p242 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2127 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p122 G) → (p242 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2128 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p122 G) → (p302 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2130 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p122 G) → (p244 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p123 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2140 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p123 G) → (¬p250 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2141 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p123 G) → (p250 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2144 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p123 G) → (p252 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p124 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2153 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p124 G) → (¬p258 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2154 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p124 G) → (p258 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p124 G) → (p260 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2164 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p125 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2175 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p126 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2211 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p130 G) → (¬p250 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2212 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p250 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2213 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p306 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2214 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p130 G) → (p250 G) → (¬p252 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2215 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p252 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2216 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p307 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2217 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p130 G) → (p252 G) → (¬p254 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2218 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p254 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2219 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p130 G) → (p308 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2225 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p131 G) → (¬p258 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2226 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p131 G) → (p258 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2227 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p131 G) → (p307 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2228 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p131 G) → (p258 G) → (¬p260 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2229 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p131 G) → (p260 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2231 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p131 G) → (p260 G) → (¬p262 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2232 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p131 G) → (p262 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2239 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p132 G) → (p266 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p132 G) → (p266 G) → (¬p268 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p132 G) → (p268 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2245 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p132 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2249 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p133 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2251 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p133 G) → (p274 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2260 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p134 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2262 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p134 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2286 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p258 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p310 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p137 G) → (p258 G) → (¬p260 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2289 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p260 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2290 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p311 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2291 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p137 G) → (p260 G) → (¬p262 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2292 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p262 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2293 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p137 G) → (p312 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2294 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p137 G) → (p262 G) → (¬p264 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2300 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p138 G) → (p266 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2302 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p138 G) → (p266 G) → (¬p268 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2303 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p138 G) → (p268 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2305 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p138 G) → (p268 G) → (¬p270 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2306 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p138 G) → (p270 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2316 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p139 G) → (p276 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2325 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p140 G) → (p282 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p141 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2355 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p143 G) → (p268 G) → (¬p270 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2357 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p143 G) → (p316 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2358 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p143 G) → (p270 G) → (¬p272 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p144 G) → (p274 G) → (¬p276 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2369 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p144 G) → (p276 G) → (¬p278 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2400 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p147 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2408 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p148 G) → (p276 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p148 G) → (p276 G) → (¬p278 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p148 G) → (p320 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2413 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p148 G) → (p278 G) → (¬p280 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2414 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p148 G) → (p280 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2416 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p148 G) → (p280 G) → (p321 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2447 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p151 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2448 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p151 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2457 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p152 G) → (p286 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2458 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p152 G) → (p324 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2460 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p152 G) → (p288 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2461 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p152 G) → (p325 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2468 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p153 G) → (p292 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2471 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p153 G) → (p294 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2474 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p153 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2481 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p154 G) → (p299 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2483 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p154 G) → (p299 G) → (¬p300 G) → (p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2484 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p154 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2485 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p154 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2493 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p155 G) → (p294 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2509 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p156 G) → (p300 G) → (¬p301 G) → (p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2510 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p156 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2518 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p157 G) → (p300 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2521 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p157 G) → (p301 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p157 G) → (p333 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2523 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p157 G) → (p301 G) → (p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2525 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p158 G) → (p242 G) → (¬p244 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2528 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p158 G) → (p244 G) → (¬p246 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2536 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p159 G) → (¬p250 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2539 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p159 G) → (p250 G) → (¬p252 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2542 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p159 G) → (p252 G) → (¬p254 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2545 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p159 G) → (p254 G) → (¬p256 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p160 G) → (¬p258 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2553 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p160 G) → (p258 G) → (¬p260 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2556 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p160 G) → (p260 G) → (¬p262 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2563 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p161 G) → (¬p266 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2566 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p161 G) → (p266 G) → (¬p268 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2575 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p162 G) → (¬p274 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2613 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p166 G) → (p342 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2614 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p166 G) → (p252 G) → (¬p254 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p166 G) → (p254 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2616 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p166 G) → (p343 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2617 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p166 G) → (p254 G) → (¬p256 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2619 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p166 G) → (p344 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p167 G) → (p342 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2626 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p167 G) → (p260 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2627 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p167 G) → (p343 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2628 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p167 G) → (p260 G) → (¬p262 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2629 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p167 G) → (p262 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2630 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p167 G) → (p344 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2631 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p167 G) → (p262 G) → (¬p264 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2638 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p168 G) → (p343 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2639 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p168 G) → (p266 G) → (¬p268 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2640 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p168 G) → (p268 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2641 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p168 G) → (p344 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2642 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p168 G) → (p268 G) → (¬p270 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2652 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p169 G) → (p274 G) → (¬p276 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2653 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p169 G) → (p276 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2662 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p170 G) → (p282 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p171 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2689 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p173 G) → (p346 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2693 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p173 G) → (p262 G) → (¬p264 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2695 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p173 G) → (p348 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2704 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p174 G) → (p268 G) → (¬p270 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2706 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p174 G) → (p348 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2707 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p174 G) → (p270 G) → (¬p272 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2718 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p175 G) → (p276 G) → (¬p278 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2729 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p176 G) → (p284 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2738 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p177 G) → (p290 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2749 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p178 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2760 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p179 G) → (p270 G) → (¬p272 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2771 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p180 G) → (p276 G) → (¬p278 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2774 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p180 G) → (p278 G) → (¬p280 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2785 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p181 G) → (p284 G) → (¬p286 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2788 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p181 G) → (p286 G) → (¬p288 G) → (p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2795 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p182 G) → (p290 G) → (¬p292 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2805 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p183 G) → (p298 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2817 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p184 G) → (p355 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2820 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p184 G) → (p356 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2822 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p184 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2829 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p185 G) → (p284 G) → (¬p286 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2830 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p185 G) → (p286 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2831 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p185 G) → (p356 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2832 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p185 G) → (p286 G) → (¬p288 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2833 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p185 G) → (p288 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p185 G) → (p357 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2835 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p185 G) → (p288 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2841 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p186 G) → (p292 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2843 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p186 G) → (p292 G) → (¬p294 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2844 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p186 G) → (p294 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2846 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p186 G) → (p294 G) → (¬p296 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2854 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p187 G) → (p299 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2857 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p187 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2858 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p187 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2865 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p188 G) → (p359 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2868 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p188 G) → (p360 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2870 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p188 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2878 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p189 G) → (p294 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2880 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p189 G) → (p294 G) → (¬p296 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p189 G) → (p361 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2883 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p189 G) → (p296 G) → (p361 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2894 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p190 G) → (p300 G) → (¬p301 G) → (p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2895 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p190 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2902 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p191 G) → (p363 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2905 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p191 G) → (p364 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2907 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p191 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2916 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p192 G) → (p364 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2918 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p192 G) → (p301 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2919 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p192 G) → (p365 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2920 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p192 G) → (p301 G) → (p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2932 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p193 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2933 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p194 G) → (¬p306 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2936 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p194 G) → (p306 G) → (¬p307 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2939 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p194 G) → (p307 G) → (¬p308 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2942 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p194 G) → (p308 G) → (¬p309 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2947 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p195 G) → (¬p310 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2950 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p195 G) → (p310 G) → (¬p311 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2953 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p195 G) → (p311 G) → (¬p312 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2960 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p196 G) → (¬p314 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2963 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p196 G) → (p314 G) → (¬p315 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2972 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p197 G) → (¬p318 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3019 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p310 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3020 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p342 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3021 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p202 G) → (p310 G) → (¬p311 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3022 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p311 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3023 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p343 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3024 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p202 G) → (p311 G) → (¬p312 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3025 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p312 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3026 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p202 G) → (p344 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3027 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p202 G) → (p312 G) → (¬p313 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3034 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p203 G) → (p343 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3036 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p203 G) → (p315 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3037 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p203 G) → (p344 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p203 G) → (p315 G) → (¬p316 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3048 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p204 G) → (p318 G) → (¬p319 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3049 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p204 G) → (p319 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3058 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p205 G) → (p322 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3061 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p205 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3067 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p206 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3098 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p209 G) → (p315 G) → (¬p316 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3100 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p209 G) → (p348 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3101 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p209 G) → (p316 G) → (¬p317 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3110 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p210 G) → (p319 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p210 G) → (p319 G) → (¬p320 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3123 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p211 G) → (p323 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3132 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p212 G) → (p326 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3143 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p213 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3162 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p215 G) → (p319 G) → (¬p320 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3165 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p215 G) → (p320 G) → (¬p321 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3168 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p215 G) → (p321 G) → (p353 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3174 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p216 G) → (p323 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3176 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p216 G) → (p323 G) → (¬p324 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3177 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p216 G) → (p324 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3179 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p216 G) → (p324 G) → (¬p325 G) → (p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3184 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p217 G) → (p326 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3196 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p218 G) → (p330 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3207 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p219 G) → (p334 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3217 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p220 G) → (p323 G) → (¬p324 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p220 G) → (p324 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3219 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p220 G) → (p356 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3220 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p220 G) → (p324 G) → (¬p325 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3222 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p220 G) → (p357 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3223 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p220 G) → (p325 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3229 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p221 G) → (p327 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3231 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p221 G) → (p327 G) → (¬p328 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3232 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p221 G) → (p328 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3234 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p221 G) → (p328 G) → (¬p329 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3239 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p222 G) → (p330 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

end Green28R16.Case04x09K16

