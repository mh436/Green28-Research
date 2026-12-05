import Case06x07K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h2391 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2392 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p90 G) → (p375 G) → (¬p377 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2394 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (p479 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2395 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p90 G) → (p377 G) → (¬p379 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2396 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (p379 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2397 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (p480 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2398 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p90 G) → (p379 G) → (¬p381 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2400 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (p481 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2401 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p90 G) → (p381 G) → (¬p383 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p90 G) → (p482 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2404 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p90 G) → (p383 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2409 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p91 G) → (p385 G) → (¬p387 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p91 G) → (p387 G) → (¬p389 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2415 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p91 G) → (p389 G) → (¬p391 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2418 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p91 G) → (p391 G) → (¬p393 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2421 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p91 G) → (p393 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2423 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p92 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2424 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p92 G) → (¬p369 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2427 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p92 G) → (p484 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2430 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p92 G) → (p485 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2435 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2436 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2437 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p93 G) → (p377 G) → (¬p379 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2438 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p379 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2439 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p484 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2440 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p93 G) → (p379 G) → (¬p381 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2442 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p485 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2443 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p93 G) → (p381 G) → (¬p383 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2445 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p486 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2447 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p487 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2448 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p93 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2450 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p94 G) → (p385 G) → (¬p387 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2453 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p94 G) → (p387 G) → (¬p389 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2456 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p94 G) → (p389 G) → (¬p391 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2459 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p94 G) → (p391 G) → (¬p393 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2462 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p94 G) → (p393 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2466 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2469 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (p489 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (p490 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2474 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (p491 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2475 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (p492 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2476 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p95 G) → (p493 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2485 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p96 G) → (p391 G) → (¬p393 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2488 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p96 G) → (p393 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2500 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p97 G) → (p393 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2519 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p99 G) → (p349 G) → (¬p351 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2531 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p100 G) → (p357 G) → (¬p359 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2534 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p100 G) → (p359 G) → (¬p361 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p100 G) → (p361 G) → (¬p363 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2544 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p101 G) → (p365 G) → (¬p367 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2547 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p101 G) → (p367 G) → (¬p369 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p101 G) → (p369 G) → (¬p371 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2553 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p101 G) → (p371 G) → (¬p373 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2558 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p102 G) → (¬p375 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2561 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p102 G) → (p375 G) → (¬p377 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2564 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p102 G) → (p377 G) → (¬p379 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p102 G) → (p379 G) → (¬p381 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p102 G) → (p381 G) → (¬p383 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2575 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p103 G) → (¬p385 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2578 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p103 G) → (p385 G) → (¬p387 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2581 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p103 G) → (p387 G) → (¬p389 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2584 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p103 G) → (p389 G) → (¬p391 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2587 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p103 G) → (p391 G) → (¬p393 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2591 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p104 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2592 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p104 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2595 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p104 G) → (p509 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2597 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p104 G) → (p510 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2600 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p104 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2601 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2602 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2603 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2606 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (p509 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2609 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (p510 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2611 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (p511 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2613 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p105 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2615 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p106 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2618 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p106 G) → (p509 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2619 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p106 G) → (p369 G) → (¬p371 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2621 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p106 G) → (p510 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2622 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p106 G) → (p371 G) → (¬p373 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2624 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p106 G) → (p511 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2628 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2631 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p509 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2632 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p107 G) → (p377 G) → (¬p379 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2633 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p379 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2634 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p510 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2635 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p107 G) → (p379 G) → (¬p381 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p381 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2637 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p511 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2638 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p107 G) → (p381 G) → (¬p383 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2640 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p512 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2642 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p107 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2649 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p108 G) → (p387 G) → (¬p389 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2652 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p108 G) → (p389 G) → (¬p391 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2655 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p108 G) → (p391 G) → (¬p393 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p108 G) → (p393 G) → (p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2661 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p109 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2665 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p109 G) → (p514 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p109 G) → (p515 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2670 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p109 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2673 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p110 G) → (¬p369 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2676 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p110 G) → (p514 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2684 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2685 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2688 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (p514 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p111 G) → (p379 G) → (¬p381 G) → (p514 G) → (¬p515 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2691 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (p515 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2692 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p111 G) → (p381 G) → (¬p383 G) → (p515 G) → (¬p516 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2694 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (p516 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2696 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (p517 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2697 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p111 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2705 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p112 G) → (p389 G) → (¬p391 G) → (p515 G) → (¬p516 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2708 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p112 G) → (p391 G) → (¬p393 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2711 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p112 G) → (p393 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2715 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p113 G) → (¬p369 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2719 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p113 G) → (p519 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2726 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2727 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2730 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (p519 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2731 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p114 G) → (p381 G) → (¬p383 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=5) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2733 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (p520 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2735 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (p521 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2736 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (p522 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2737 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p114 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p115 G) → (p391 G) → (¬p393 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2749 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p115 G) → (p393 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2754 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2755 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm (level_lo (i:=5) (j:=4) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2758 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (p524 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2760 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (p525 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2761 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (p526 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2762 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (p527 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2763 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p116 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2773 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p117 G) → (p393 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=5) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2789 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p119 G) → (¬p344 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2790 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p119 G) → (p344 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2791 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p119 G) → (p399 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2792 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p119 G) → (p344 G) → (¬p346 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2793 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p119 G) → (p346 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p119 G) → (p350 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p120 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2806 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p120 G) → (¬p354 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2807 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p120 G) → (p354 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2809 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p120 G) → (p354 G) → (¬p356 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2810 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p120 G) → (p356 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2820 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p121 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2821 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p121 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2823 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p121 G) → (p364 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2826 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p121 G) → (p366 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2835 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2836 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2838 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (p374 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2841 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (p376 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2844 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2845 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p122 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2847 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2848 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2849 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2850 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (¬p402 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2852 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (p384 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2855 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2856 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p123 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2861 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p124 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2862 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p124 G) → (¬p402 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2866 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p124 G) → (p395 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2867 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p124 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p124 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2870 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p125 G) → (¬p354 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2871 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p354 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2872 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p404 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2873 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p125 G) → (p354 G) → (¬p356 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2874 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p356 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2875 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p405 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p125 G) → (p356 G) → (¬p358 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2877 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p358 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2878 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p406 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2879 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p125 G) → (p358 G) → (¬p360 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2880 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p360 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2881 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p125 G) → (p407 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2886 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2887 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p126 G) → (¬p364 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2888 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p364 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2890 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p126 G) → (p364 G) → (¬p366 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2891 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p366 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2892 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p406 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p126 G) → (p366 G) → (¬p368 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2894 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p368 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2896 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p126 G) → (p368 G) → (¬p370 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2897 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p370 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2900 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p126 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2901 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2902 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (¬p405 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2903 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p127 G) → (¬p374 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2904 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (p374 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2907 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (p376 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2910 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (p378 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2913 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2914 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p127 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2916 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (¬p405 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2917 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (¬p406 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2919 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (p384 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2922 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (p386 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2925 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2926 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p128 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2931 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p129 G) → (¬p407 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2936 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p129 G) → (p395 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2937 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p129 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2938 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p129 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2940 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (¬p364 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2941 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p364 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2942 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p409 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2943 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (p364 G) → (¬p366 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2944 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p366 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2945 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p410 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2946 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (p366 G) → (¬p368 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2947 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p368 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p411 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2949 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (p368 G) → (¬p370 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2950 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p370 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2951 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p412 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2952 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (p370 G) → (¬p372 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2954 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p130 G) → (p413 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2955 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p130 G) → (p372 G) → (p413 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2956 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (¬p409 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2957 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p131 G) → (¬p374 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2958 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p374 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2959 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p410 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2960 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p131 G) → (p374 G) → (¬p376 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2961 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p376 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2963 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p131 G) → (p376 G) → (¬p378 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2964 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p378 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2966 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p131 G) → (p378 G) → (¬p380 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2967 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p380 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2969 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p131 G) → (p380 G) → (¬p382 G) → (p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2970 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p131 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2972 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (¬p410 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2974 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p384 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2975 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p411 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2977 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p386 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

end Green28R16.Case06x07K17

