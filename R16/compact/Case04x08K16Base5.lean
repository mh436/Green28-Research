import Case04x08K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h2284 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (p232 G) → (¬p234 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p234 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2286 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p115 G) → (p280 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2287 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p115 G) → (p234 G) → (p280 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2288 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2290 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p236 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2292 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p116 G) → (p236 G) → (¬p238 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p238 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2295 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p116 G) → (p238 G) → (¬p240 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p240 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2297 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p279 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2298 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p116 G) → (p240 G) → (¬p242 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p242 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2301 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p116 G) → (p242 G) → (¬p244 G) → (p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2302 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p116 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2306 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p117 G) → (p246 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2309 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p117 G) → (p248 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2312 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p117 G) → (p250 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2314 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p117 G) → (p250 G) → (¬p252 G) → (p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2315 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p117 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p117 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2321 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p118 G) → (p256 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p118 G) → (p257 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2327 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p118 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2329 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p118 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2330 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (¬p236 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2331 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p236 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (p236 G) → (¬p238 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2334 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p238 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2335 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p282 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (p238 G) → (¬p240 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2337 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p240 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p283 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (p240 G) → (¬p242 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2340 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p242 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2341 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p284 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (p242 G) → (¬p244 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p244 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p119 G) → (p285 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p119 G) → (p244 G) → (p285 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2346 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2348 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p246 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2351 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p248 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p120 G) → (p248 G) → (¬p250 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2354 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p250 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2355 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p284 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2356 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p120 G) → (p250 G) → (¬p252 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2357 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p252 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2358 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p285 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2359 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p120 G) → (p252 G) → (¬p254 G) → (p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2360 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p120 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2367 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p121 G) → (p257 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p121 G) → (p258 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p121 G) → (p258 G) → (¬p259 G) → (p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2373 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p121 G) → (p259 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2374 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p121 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2382 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p250 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p288 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2385 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p252 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p289 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2387 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p122 G) → (p252 G) → (¬p254 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p254 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p122 G) → (p290 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p122 G) → (p254 G) → (p290 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2393 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p123 G) → (p256 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2399 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p123 G) → (p258 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p123 G) → (p259 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2403 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p123 G) → (p290 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2404 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p123 G) → (p259 G) → (¬p260 G) → (p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2405 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p123 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2415 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p124 G) → (p258 G) → (¬p259 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2416 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p124 G) → (p259 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2418 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p124 G) → (p259 G) → (¬p260 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2419 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p124 G) → (p260 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2420 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p124 G) → (p295 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2421 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p124 G) → (p260 G) → (p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2423 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p125 G) → (p196 G) → (¬p198 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2426 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p125 G) → (p198 G) → (¬p200 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2429 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p125 G) → (p200 G) → (¬p202 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2437 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (¬p206 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2440 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (p206 G) → (¬p208 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2443 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (p208 G) → (¬p210 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2446 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (p210 G) → (¬p212 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2449 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (p212 G) → (¬p214 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2452 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p126 G) → (p214 G) → (p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2454 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p127 G) → (¬p216 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2457 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p127 G) → (p216 G) → (¬p218 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2460 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p127 G) → (p218 G) → (¬p220 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2463 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p127 G) → (p220 G) → (¬p222 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2466 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p127 G) → (p222 G) → (¬p224 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2470 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p128 G) → (¬p226 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2473 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p128 G) → (p226 G) → (¬p228 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p128 G) → (p228 G) → (¬p230 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2479 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p128 G) → (p230 G) → (¬p232 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2485 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p129 G) → (¬p236 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2488 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p129 G) → (p236 G) → (¬p238 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2491 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p129 G) → (p238 G) → (¬p240 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2499 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p130 G) → (¬p246 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2502 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p130 G) → (p246 G) → (¬p248 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2512 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p131 G) → (¬p256 G) → (p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2518 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2521 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p306 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2522 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p132 G) → (p208 G) → (¬p210 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2523 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p210 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2524 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p307 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2525 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p132 G) → (p210 G) → (¬p212 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2526 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p212 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2527 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p308 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p132 G) → (p212 G) → (¬p214 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2530 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p309 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2532 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p132 G) → (p310 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2535 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p306 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2536 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p133 G) → (p216 G) → (¬p218 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p218 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2538 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p307 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2539 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p133 G) → (p218 G) → (¬p220 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2540 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p220 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2541 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p308 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2542 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p133 G) → (p220 G) → (¬p222 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2543 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p222 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2544 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p309 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2545 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p133 G) → (p222 G) → (¬p224 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2547 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p133 G) → (p310 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2548 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p133 G) → (p224 G) → (p310 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2552 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p307 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2553 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p134 G) → (p226 G) → (¬p228 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2554 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p228 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2555 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p308 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2556 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p134 G) → (p228 G) → (¬p230 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2557 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p230 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2558 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p309 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2559 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p134 G) → (p230 G) → (¬p232 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2560 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p232 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2561 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p134 G) → (p310 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2562 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p134 G) → (p232 G) → (¬p234 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2567 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p236 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2568 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p308 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2569 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p135 G) → (p236 G) → (¬p238 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p238 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2571 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p309 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2572 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p135 G) → (p238 G) → (¬p240 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p240 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2574 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p310 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2575 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p135 G) → (p240 G) → (¬p242 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2576 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p135 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2580 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2582 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (p246 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2584 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p136 G) → (p246 G) → (¬p248 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2585 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (p248 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2587 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p136 G) → (p248 G) → (¬p250 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2588 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (p250 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2589 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2590 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p136 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2593 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2594 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2596 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (p256 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2599 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2600 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2602 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p137 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2606 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p311 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2608 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p220 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2609 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p312 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2610 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p138 G) → (p220 G) → (¬p222 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2612 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p313 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2613 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p138 G) → (p222 G) → (¬p224 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p314 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2617 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p138 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2622 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p228 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p312 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p139 G) → (p228 G) → (¬p230 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p230 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p313 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p139 G) → (p230 G) → (¬p232 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p232 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p314 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p139 G) → (p232 G) → (¬p234 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2632 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p139 G) → (p315 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2633 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p139 G) → (p234 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2637 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p312 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2639 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p238 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2640 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p313 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2641 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p140 G) → (p238 G) → (¬p240 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p240 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p314 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p140 G) → (p240 G) → (¬p242 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2645 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p242 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2646 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p315 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2647 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p140 G) → (p242 G) → (¬p244 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2648 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p140 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2655 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p248 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2656 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p314 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2657 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p141 G) → (p248 G) → (¬p250 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p250 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2659 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p315 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2660 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p141 G) → (p250 G) → (¬p252 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2661 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2662 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p141 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2667 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p142 G) → (p256 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2670 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p142 G) → (p257 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2672 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p142 G) → (p257 G) → (¬p258 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2673 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p142 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2674 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p142 G) → (p259 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2675 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p142 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2679 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p316 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p317 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2683 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p143 G) → (p230 G) → (¬p232 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2684 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p232 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2685 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p318 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2686 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p143 G) → (p232 G) → (¬p234 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2688 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p319 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p143 G) → (p234 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2690 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p143 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2693 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p316 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2695 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p238 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2696 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p317 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2698 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p240 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p318 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2700 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p144 G) → (p240 G) → (¬p242 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2701 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p242 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p319 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2703 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p144 G) → (p242 G) → (¬p244 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2704 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p244 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2705 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p144 G) → (p320 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2706 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p144 G) → (p244 G) → (p320 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2710 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p317 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2712 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p248 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2714 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p145 G) → (p248 G) → (¬p250 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2715 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p250 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2716 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p319 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2717 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p145 G) → (p250 G) → (¬p252 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2718 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p252 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2719 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p320 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2720 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p145 G) → (p252 G) → (¬p254 G) → (p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2721 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p145 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2728 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p146 G) → (p257 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2730 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p146 G) → (p257 G) → (¬p258 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2731 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p146 G) → (p258 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p146 G) → (p320 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2733 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p146 G) → (p258 G) → (¬p259 G) → (p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2734 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p146 G) → (p259 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x08K16

