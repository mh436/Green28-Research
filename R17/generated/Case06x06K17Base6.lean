import Case06x06K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h2332 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p430 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2335 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p431 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2338 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p432 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2340 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2341 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p434 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2342 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p83 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2348 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p84 G) → (p297 G) → (¬p299 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2351 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p84 G) → (p299 G) → (¬p301 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2354 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p84 G) → (p301 G) → (¬p303 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2357 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p84 G) → (p303 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2360 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2361 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2362 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2363 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (¬p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2366 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p436 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2369 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p437 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2372 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2373 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2374 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p85 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2378 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p86 G) → (p297 G) → (¬p299 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h2381 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p86 G) → (p299 G) → (¬p301 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2384 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p86 G) → (p301 G) → (¬p303 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2387 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p86 G) → (p303 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2406 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p88 G) → (¬p256 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2407 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p256 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2408 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p310 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2409 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p88 G) → (p256 G) → (¬p258 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2410 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p258 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2411 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p311 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2412 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p88 G) → (p258 G) → (¬p260 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2413 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p260 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2414 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p312 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2415 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p88 G) → (p260 G) → (¬p262 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2416 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p262 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2417 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p313 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2418 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p88 G) → (p262 G) → (¬p264 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2419 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p264 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2420 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p88 G) → (p314 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2425 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2426 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p89 G) → (¬p268 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2427 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p268 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2428 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p311 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2429 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p89 G) → (p268 G) → (¬p270 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2430 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p270 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2431 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p312 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2432 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p89 G) → (p270 G) → (¬p272 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2433 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p272 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2436 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p274 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2439 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p89 G) → (p276 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2443 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2444 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2445 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p90 G) → (¬p280 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2446 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (p280 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2447 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (p312 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p90 G) → (p280 G) → (¬p282 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2449 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (p282 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2452 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (p284 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p90 G) → (p286 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2460 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2461 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2462 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (¬p312 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2463 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p91 G) → (¬p292 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2464 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p292 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2466 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p91 G) → (p292 G) → (¬p294 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2467 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p294 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2470 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p296 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2474 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2475 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p91 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2476 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2477 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2478 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (¬p312 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2479 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2481 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p304 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2484 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p305 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2487 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2488 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2489 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2490 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p92 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2491 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (¬p268 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2492 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p268 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2493 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p316 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (p268 G) → (¬p270 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2495 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p270 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2496 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p317 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (p270 G) → (¬p272 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2498 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p272 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2499 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p318 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2500 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (p272 G) → (¬p274 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2501 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p274 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2502 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p319 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2503 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (p274 G) → (¬p276 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2504 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p276 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2505 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p320 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2506 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p93 G) → (p276 G) → (¬p278 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2508 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p93 G) → (p321 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2510 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2511 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p94 G) → (¬p280 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2512 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p280 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2513 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p317 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2514 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p94 G) → (p280 G) → (¬p282 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2515 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p282 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2516 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p318 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2517 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p94 G) → (p282 G) → (¬p284 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2518 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p284 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2519 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p319 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2520 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p94 G) → (p284 G) → (¬p286 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2521 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p286 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p320 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2523 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p94 G) → (p286 G) → (¬p288 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2524 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p288 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2527 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p94 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2528 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2529 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (¬p317 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2530 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p95 G) → (¬p292 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2531 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p292 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2533 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p95 G) → (p292 G) → (¬p294 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2534 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p294 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2536 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p95 G) → (p294 G) → (¬p296 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p296 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2539 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p95 G) → (p296 G) → (¬p298 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2540 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p298 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2543 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2544 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p95 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2545 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2546 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (¬p317 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2547 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (¬p318 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2549 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p304 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2551 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p96 G) → (p304 G) → (¬p305 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2552 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p305 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2555 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p306 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2558 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2559 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2560 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p96 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2561 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (¬p280 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2562 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p280 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2563 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p322 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2564 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p280 G) → (¬p282 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2565 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p282 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2566 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p323 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2567 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p282 G) → (¬p284 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2568 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p284 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2569 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p324 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2570 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p284 G) → (¬p286 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2571 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p286 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2572 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p325 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2573 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p286 G) → (¬p288 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2574 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p288 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2575 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p326 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2576 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p288 G) → (¬p290 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2577 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p290 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2578 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p97 G) → (p327 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2579 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p97 G) → (p290 G) → (p327 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2580 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2581 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (¬p292 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2582 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p292 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2583 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p323 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2584 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (p292 G) → (¬p294 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2585 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p294 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2586 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p324 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2587 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (p294 G) → (¬p296 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2588 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p296 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p325 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2590 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (p296 G) → (¬p298 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2591 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p298 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2592 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p326 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2593 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (p298 G) → (¬p300 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2594 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p300 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2595 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p327 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2596 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p98 G) → (p300 G) → (¬p302 G) → (p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2597 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p98 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2598 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2599 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2601 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p304 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2603 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p99 G) → (p304 G) → (¬p305 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2604 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p305 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2606 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p99 G) → (p305 G) → (¬p306 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2607 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p306 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2608 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p326 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2609 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p99 G) → (p306 G) → (¬p307 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2610 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p307 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2612 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p99 G) → (p307 G) → (¬p308 G) → (p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2613 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2614 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p99 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2616 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p292 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2617 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p328 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2618 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p292 G) → (¬p294 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2619 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p294 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2620 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p329 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2621 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p294 G) → (¬p296 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2622 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p296 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p330 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p296 G) → (¬p298 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p298 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p331 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p298 G) → (¬p300 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p300 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p332 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p300 G) → (¬p302 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2631 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p302 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2632 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p100 G) → (p333 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2633 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p100 G) → (p302 G) → (p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2634 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2636 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p304 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2638 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p101 G) → (p304 G) → (¬p305 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2639 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p305 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2640 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p330 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2641 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p101 G) → (p305 G) → (¬p306 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p306 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p331 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p101 G) → (p306 G) → (¬p307 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2645 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p307 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2646 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p332 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2647 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p101 G) → (p307 G) → (¬p308 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2648 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p308 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2649 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p333 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2650 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p101 G) → (p308 G) → (¬p309 G) → (p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2651 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p101 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2655 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p304 G) → (¬p305 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2656 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p305 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2657 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p335 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2658 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p305 G) → (¬p306 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2659 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p306 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2660 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p336 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2661 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p306 G) → (¬p307 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2662 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p307 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2663 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p337 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2664 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p307 G) → (¬p308 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2665 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p308 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2666 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p338 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p308 G) → (¬p309 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2668 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p309 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2669 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p102 G) → (p339 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2670 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p102 G) → (p309 G) → (p339 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2671 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2672 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p103 G) → (p256 G) → (¬p258 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2673 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p258 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2674 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p346 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2675 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p103 G) → (p258 G) → (¬p260 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x06K17

