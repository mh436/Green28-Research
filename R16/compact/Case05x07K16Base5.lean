import Case05x07K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h2305 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2307 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (p278 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2310 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (p280 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2313 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2314 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p106 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2317 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2318 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2319 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (¬p301 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2321 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (p288 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2325 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2326 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p107 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2328 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (¬p258 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2329 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p258 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2330 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p303 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (p258 G) → (¬p260 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p260 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p304 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2334 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (p260 G) → (¬p262 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2335 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p262 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p305 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2337 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (p262 G) → (¬p264 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2338 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p264 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2339 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p306 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2340 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (p264 G) → (¬p266 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2341 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p266 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2342 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p108 G) → (p307 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2343 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p108 G) → (p266 G) → (p307 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2344 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2345 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p109 G) → (¬p268 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2346 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p268 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p304 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p109 G) → (p268 G) → (¬p270 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p270 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p305 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p109 G) → (p270 G) → (¬p272 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p272 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2354 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p109 G) → (p272 G) → (¬p274 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p274 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2357 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p109 G) → (p274 G) → (¬p276 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2358 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p109 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2360 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p110 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2361 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p110 G) → (¬p278 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2362 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p110 G) → (p278 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p110 G) → (p278 G) → (¬p280 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2365 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p110 G) → (p280 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2367 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p110 G) → (p280 G) → (¬p282 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2368 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p110 G) → (p282 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p110 G) → (p282 G) → (¬p284 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2371 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p110 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2374 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2375 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2377 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (p288 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2380 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (p289 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2384 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p111 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2386 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (¬p268 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2387 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p268 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (p268 G) → (¬p270 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2390 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p270 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2391 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p309 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2392 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (p270 G) → (¬p272 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2393 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p272 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2394 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p310 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2395 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (p272 G) → (¬p274 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2396 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p274 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2397 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p311 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2398 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (p274 G) → (¬p276 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2399 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p112 G) → (p276 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2401 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p112 G) → (p276 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2403 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p113 G) → (¬p278 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2404 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p278 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2406 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p113 G) → (p278 G) → (¬p280 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2407 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p280 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2409 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p113 G) → (p280 G) → (¬p282 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2410 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p282 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2411 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p311 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2412 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p113 G) → (p282 G) → (¬p284 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2413 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p284 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2414 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p113 G) → (p312 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2415 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p113 G) → (p284 G) → (¬p286 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2420 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p114 G) → (p288 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2423 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p114 G) → (p289 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2425 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p114 G) → (p289 G) → (¬p290 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2426 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p114 G) → (p290 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2428 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p114 G) → (p290 G) → (¬p291 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2429 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p114 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2430 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p114 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2434 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p115 G) → (p278 G) → (¬p280 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2435 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p280 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2436 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p314 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2437 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p115 G) → (p280 G) → (¬p282 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2438 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p282 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2439 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p315 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2440 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p115 G) → (p282 G) → (¬p284 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2441 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p284 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2442 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p316 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2443 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p115 G) → (p284 G) → (¬p286 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2444 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p286 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2445 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p115 G) → (p317 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2446 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p115 G) → (p286 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2449 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p288 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2452 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p289 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2454 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p116 G) → (p289 G) → (¬p290 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2455 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p290 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2456 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p316 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2457 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p116 G) → (p290 G) → (¬p291 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2458 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p291 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2459 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p317 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2460 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p116 G) → (p291 G) → (¬p292 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2461 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p116 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2469 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p117 G) → (p290 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2471 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p117 G) → (p290 G) → (¬p291 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2472 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p117 G) → (p291 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p117 G) → (p321 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2474 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p117 G) → (p291 G) → (¬p292 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2475 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p117 G) → (p292 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p117 G) → (p322 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2477 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p117 G) → (p292 G) → (p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2478 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2479 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p118 G) → (p238 G) → (¬p240 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2480 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p240 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2481 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p328 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2482 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p118 G) → (p240 G) → (¬p242 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2483 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p242 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2484 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p329 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2487 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p330 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2490 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p118 G) → (p331 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2493 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p119 G) → (¬p248 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2494 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p248 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2495 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p328 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2496 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p119 G) → (p248 G) → (¬p250 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2497 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p250 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2498 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p329 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p119 G) → (p250 G) → (¬p252 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2500 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p252 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2501 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p119 G) → (p330 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2502 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p119 G) → (p252 G) → (¬p254 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2505 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p119 G) → (p254 G) → (¬p256 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2509 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2510 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p120 G) → (¬p258 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2511 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p258 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2512 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p329 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2513 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p120 G) → (p258 G) → (¬p260 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2514 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p260 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2515 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p330 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2516 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p120 G) → (p260 G) → (¬p262 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2517 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p262 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2519 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p120 G) → (p262 G) → (¬p264 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2520 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p120 G) → (p264 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2525 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2526 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p121 G) → (¬p268 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2527 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (p268 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2528 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (p330 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2529 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p121 G) → (p268 G) → (¬p270 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2530 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (p270 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2532 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p121 G) → (p270 G) → (¬p272 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2533 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (p272 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2536 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p121 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2539 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2540 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2541 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p122 G) → (¬p278 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2542 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (p278 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2544 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p122 G) → (p278 G) → (¬p280 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2545 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (p280 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2549 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p122 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2552 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2553 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2554 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2556 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (p288 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2559 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2560 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2561 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p123 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2563 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2564 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p124 G) → (p248 G) → (¬p250 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2565 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p250 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2566 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p333 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2567 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p124 G) → (p250 G) → (¬p252 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2568 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p252 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2569 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p334 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2570 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p124 G) → (p252 G) → (¬p254 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2571 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p254 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2572 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p335 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2575 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p124 G) → (p336 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2578 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p125 G) → (¬p258 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2579 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p258 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2580 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p333 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2581 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p125 G) → (p258 G) → (¬p260 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2582 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p260 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2583 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p334 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2584 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p125 G) → (p260 G) → (¬p262 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2585 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p262 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2586 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p335 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2587 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p125 G) → (p262 G) → (¬p264 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2588 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p264 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p336 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2590 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p125 G) → (p264 G) → (¬p266 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2591 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p125 G) → (p266 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2594 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2595 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p126 G) → (¬p268 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2596 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p268 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2598 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p126 G) → (p268 G) → (¬p270 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2599 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p270 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2600 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p335 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2601 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p126 G) → (p270 G) → (¬p272 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2602 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p272 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2603 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p336 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2604 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p126 G) → (p272 G) → (¬p274 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2605 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p274 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2607 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p126 G) → (p274 G) → (¬p276 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2608 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p126 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2610 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2611 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p127 G) → (¬p278 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2612 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (p278 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2614 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p127 G) → (p278 G) → (¬p280 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (p280 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2617 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p127 G) → (p280 G) → (¬p282 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2618 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (p282 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2619 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (p337 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2620 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p127 G) → (p282 G) → (¬p284 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2621 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p127 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2624 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2625 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2627 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (p288 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p128 G) → (p288 G) → (¬p289 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2630 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (p289 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2632 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p128 G) → (p289 G) → (¬p290 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2633 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2634 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p128 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2636 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2637 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p129 G) → (p258 G) → (¬p260 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2638 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p260 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2639 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p338 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2640 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p129 G) → (p260 G) → (¬p262 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2641 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p262 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2642 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p339 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2643 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p129 G) → (p262 G) → (¬p264 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2644 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p264 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2645 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p340 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

end Green28R16.Case05x07K16

