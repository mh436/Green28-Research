import Case04x07K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h2271 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p98 G) → (p188 G) → (¬p190 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2275 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p99 G) → (¬p192 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2278 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p99 G) → (p192 G) → (¬p194 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2281 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p99 G) → (p194 G) → (¬p196 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2284 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p99 G) → (p196 G) → (¬p198 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2287 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p99 G) → (p198 G) → (¬p200 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2293 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p100 G) → (¬p204 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2296 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p100 G) → (p204 G) → (¬p206 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p100 G) → (p206 G) → (¬p208 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2302 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p100 G) → (p208 G) → (¬p210 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p101 G) → (p217 G) → (¬p218 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2321 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2324 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p270 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2325 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p102 G) → (p170 G) → (¬p172 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2326 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p172 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2327 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p271 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2328 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p102 G) → (p172 G) → (¬p174 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2329 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p174 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2330 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p272 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p102 G) → (p174 G) → (¬p176 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p176 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p273 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p274 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2338 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p102 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2341 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p270 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p180 G) → (¬p182 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p182 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p271 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p182 G) → (¬p184 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2346 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p184 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p272 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p184 G) → (¬p186 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p186 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p273 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p186 G) → (¬p188 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p188 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p274 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p188 G) → (¬p190 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p190 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2356 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p103 G) → (p275 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2357 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p103 G) → (p190 G) → (p275 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2360 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p192 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2361 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p271 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2363 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p194 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p272 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p104 G) → (p194 G) → (¬p196 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p196 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2367 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p273 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2368 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p104 G) → (p196 G) → (¬p198 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2369 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p198 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p274 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p104 G) → (p198 G) → (¬p200 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p200 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p275 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2374 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p104 G) → (p200 G) → (¬p202 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2375 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p104 G) → (p202 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2377 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2379 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p204 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2381 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p105 G) → (p204 G) → (¬p206 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2382 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p206 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p273 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2384 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p105 G) → (p206 G) → (¬p208 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2385 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p208 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p274 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2387 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p105 G) → (p208 G) → (¬p210 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p210 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p275 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p105 G) → (p210 G) → (¬p212 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2391 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2392 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p105 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2395 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2397 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p216 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2400 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p217 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p106 G) → (p217 G) → (¬p218 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p218 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2405 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p106 G) → (p218 G) → (¬p219 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2406 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2407 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2408 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p106 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2409 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2412 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p276 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2413 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p107 G) → (p182 G) → (¬p184 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2414 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p184 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2415 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p277 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2416 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p107 G) → (p184 G) → (¬p186 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2417 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p186 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2418 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p278 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2419 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p107 G) → (p186 G) → (¬p188 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2420 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p188 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2421 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p279 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2422 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p107 G) → (p188 G) → (¬p190 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2424 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p280 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2425 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p107 G) → (p190 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2426 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p107 G) → (p281 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2429 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p276 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2431 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p194 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2432 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p277 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2433 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p108 G) → (p194 G) → (¬p196 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2434 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p196 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2435 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p278 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2436 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p108 G) → (p196 G) → (¬p198 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2437 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p198 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2438 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p279 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2439 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p108 G) → (p198 G) → (¬p200 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2440 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p200 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2441 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p280 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2442 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p108 G) → (p200 G) → (¬p202 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2443 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p202 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2444 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p108 G) → (p281 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2445 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p108 G) → (p202 G) → (p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2448 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p204 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2449 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p277 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2450 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p109 G) → (p204 G) → (¬p206 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2451 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p206 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2452 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p278 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2453 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p109 G) → (p206 G) → (¬p208 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2454 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p208 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p279 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2456 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p109 G) → (p208 G) → (¬p210 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2457 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p210 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2458 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p280 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2459 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p109 G) → (p210 G) → (¬p212 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2460 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p212 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2461 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p281 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2462 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p109 G) → (p212 G) → (¬p214 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2463 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p109 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2465 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2470 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p217 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p218 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2475 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p110 G) → (p218 G) → (¬p219 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p219 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2477 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p281 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2478 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p110 G) → (p219 G) → (¬p220 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2479 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2480 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p110 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2484 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p282 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2485 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p111 G) → (p194 G) → (¬p196 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2486 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p196 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2487 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p283 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2489 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p198 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2490 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p284 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2492 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p200 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2493 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p285 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p111 G) → (p200 G) → (¬p202 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2495 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p202 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2496 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p286 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p111 G) → (p202 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2498 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p111 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2502 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p204 G) → (¬p206 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2503 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p206 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2504 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p283 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2505 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p206 G) → (¬p208 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2506 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p208 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2507 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p284 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2508 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p208 G) → (¬p210 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2509 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p210 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2510 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p285 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2511 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p210 G) → (¬p212 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2512 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p212 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2513 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p286 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2514 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p212 G) → (¬p214 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2515 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p214 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2516 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p112 G) → (p287 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2517 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p112 G) → (p214 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2522 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p113 G) → (p216 G) → (¬p217 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2523 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p217 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2524 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p284 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2525 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p113 G) → (p217 G) → (¬p218 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2526 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p218 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2527 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p285 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p113 G) → (p218 G) → (¬p219 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2529 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p219 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2530 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p286 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2531 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p113 G) → (p219 G) → (¬p220 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2532 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p220 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2533 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p287 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2534 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p113 G) → (p220 G) → (¬p221 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2535 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p113 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2536 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2539 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p288 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2541 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p208 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2542 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p289 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2544 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p210 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2545 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p290 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2547 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p212 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p291 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2549 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p114 G) → (p212 G) → (¬p214 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2551 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p292 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2552 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p114 G) → (p214 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2553 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p114 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2558 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p217 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2559 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p289 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2561 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p218 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2562 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p290 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2563 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p115 G) → (p218 G) → (¬p219 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2564 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p219 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2565 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p291 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2566 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p115 G) → (p219 G) → (¬p220 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p220 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2568 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p292 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2569 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p115 G) → (p220 G) → (¬p221 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p221 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2571 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p115 G) → (p293 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2572 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p115 G) → (p221 G) → (p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2576 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p294 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2579 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p295 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2582 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p296 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2584 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p220 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2585 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p297 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2588 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p298 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2589 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p116 G) → (p221 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2590 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p116 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2591 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (¬p228 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2594 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p228 G) → (¬p229 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2597 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p229 G) → (¬p230 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2600 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p230 G) → (¬p231 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2603 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p231 G) → (¬p232 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2606 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p232 G) → (¬p233 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2609 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p117 G) → (p233 G) → (p269 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2611 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (¬p234 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2614 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (p234 G) → (¬p235 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2617 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (p235 G) → (¬p236 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2620 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (p236 G) → (¬p237 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2623 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (p237 G) → (¬p238 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2626 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p118 G) → (p238 G) → (¬p239 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2630 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p119 G) → (¬p240 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2633 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p119 G) → (p240 G) → (¬p241 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p119 G) → (p241 G) → (¬p242 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2639 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p119 G) → (p242 G) → (¬p243 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p119 G) → (p243 G) → (¬p244 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2651 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p120 G) → (p246 G) → (¬p247 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2654 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p120 G) → (p247 G) → (¬p248 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2657 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p120 G) → (p248 G) → (¬p249 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2692 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p270 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2693 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p234 G) → (¬p235 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2694 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p235 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2695 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p271 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2696 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p235 G) → (¬p236 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2697 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p236 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2698 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p272 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

end Green28R16.Case04x07K16

