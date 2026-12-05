import Case03x11K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x11K17

theorem h2015 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p127 G) → (¬p208 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2018 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p127 G) → (p208 G) → (¬p210 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p135 G) → (p200 G) → (¬p202 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2102 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p135 G) → (p202 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2104 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p135 G) → (p202 G) → (¬p204 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2107 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p135 G) → (p204 G) → (¬p206 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2115 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p136 G) → (p208 G) → (¬p210 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p136 G) → (p210 G) → (¬p212 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p137 G) → (p216 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2127 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p137 G) → (p274 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2129 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p137 G) → (p218 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p138 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2138 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p138 G) → (p224 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2149 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p139 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2200 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p144 G) → (p277 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2202 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p144 G) → (p212 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2203 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p144 G) → (p278 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2204 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p144 G) → (p212 G) → (¬p214 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2213 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p145 G) → (p218 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2214 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p145 G) → (p278 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2215 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p145 G) → (p218 G) → (¬p220 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2216 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p145 G) → (p220 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2223 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p146 G) → (p224 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2226 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p146 G) → (p226 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2235 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p147 G) → (p232 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2246 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p148 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2285 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p152 G) → (p281 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2286 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p152 G) → (p218 G) → (¬p220 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2288 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p152 G) → (p282 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2289 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p152 G) → (p220 G) → (¬p222 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2298 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p153 G) → (p226 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p153 G) → (p226 G) → (¬p228 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2301 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p153 G) → (p228 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2311 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p154 G) → (p234 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2320 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p155 G) → (p240 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2331 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p156 G) → (p248 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2360 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p159 G) → (p226 G) → (¬p228 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2361 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p159 G) → (p228 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2362 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p159 G) → (p286 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2363 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p159 G) → (p228 G) → (¬p230 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p160 G) → (p234 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2374 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p160 G) → (p234 G) → (¬p236 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2375 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p160 G) → (p236 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2382 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p161 G) → (p240 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2385 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p161 G) → (p242 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2394 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p162 G) → (p248 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2399 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p162 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2405 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p163 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2424 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p165 G) → (p234 G) → (¬p236 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2426 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p165 G) → (p290 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2427 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p165 G) → (p236 G) → (¬p238 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2436 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p166 G) → (p242 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2438 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p166 G) → (p242 G) → (¬p244 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2439 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p166 G) → (p244 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2449 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p167 G) → (p250 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2453 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p167 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2458 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p168 G) → (p256 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2469 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p169 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2479 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p170 G) → (p242 G) → (¬p244 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2481 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p170 G) → (p294 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2482 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p170 G) → (p244 G) → (¬p246 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2483 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p170 G) → (p246 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2484 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p170 G) → (p295 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2491 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p171 G) → (p250 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2494 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p171 G) → (p252 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2497 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p171 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2504 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p172 G) → (p258 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2507 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p172 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2516 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p173 G) → (p265 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2528 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p174 G) → (p252 G) → (¬p254 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2529 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p174 G) → (p254 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2530 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p174 G) → (p299 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2540 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p175 G) → (p260 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2543 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p175 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2550 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p176 G) → (p265 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2553 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p176 G) → (p266 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2554 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p176 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2561 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p177 G) → (p258 G) → (¬p260 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2563 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p177 G) → (p302 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2565 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p177 G) → (p262 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2566 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p177 G) → (p303 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2567 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p177 G) → (p262 G) → (p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2576 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p178 G) → (p266 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2579 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p178 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2587 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p179 G) → (p266 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2591 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p179 G) → (p307 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h2592 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p179 G) → (p267 G) → (p307 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=9) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2593 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2594 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2595 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 2 + G.y 7)) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_9 := G.yStrict (i:=7) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2596 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 1 + G.y 9)) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_9 := G.yStrict (i:=3) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2598 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h2601 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2604 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2605 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2607 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2608 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2610 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 5) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2611 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2612 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 1 + G.y 7)) → (G.x 0 + G.y 9 = G.x 2 + G.y 5) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_9 := G.yStrict (i:=7) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2613 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 9 = G.x 1 + G.y 6) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2618 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2620 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_9 := G.yStrict (i:=7) (j:=9) (by decide) (by decide)
  omega

theorem h2622 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2624 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h2625 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2630 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2631 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2634 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 1 + G.y 8)) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_8 := G.yStrict (i:=5) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2635 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2636 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2637 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 1 + G.y 8)) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2639 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2640 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2643 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_9 := G.yStrict (i:=7) (j:=9) (by decide) (by decide)
  omega

theorem h2644 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h2645 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_8 := G.yStrict (i:=5) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2646 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2647 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2649 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2651 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2652 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2654 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h2656 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2657 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 7 = G.x 2 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h2658 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → (G.x 0 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2661 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2662 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2664 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2665 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 7) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_7 := G.yStrict (i:=4) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2667 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_8 := G.yStrict (i:=4) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

end Green28R16.Case03x11K17

