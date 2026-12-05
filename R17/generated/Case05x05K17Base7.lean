import Case05x05K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h2459 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p205 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2460 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p237 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2461 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p205 G) → (¬p206 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2462 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p206 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2463 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p238 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2465 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2466 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (¬p207 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2467 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p207 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2468 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p232 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2469 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p207 G) → (¬p208 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2470 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p208 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2471 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p233 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p208 G) → (¬p209 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p209 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2474 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p234 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2475 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p209 G) → (¬p210 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p210 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2477 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p235 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2478 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p210 G) → (¬p211 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2479 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p211 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2480 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p236 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2481 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p211 G) → (¬p212 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2482 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p212 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2483 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p237 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2484 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p82 G) → (p212 G) → (¬p213 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2485 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p213 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2486 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p238 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2488 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p82 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2489 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2490 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2492 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p215 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2493 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p233 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2495 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p216 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2496 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p234 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2498 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p217 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2499 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p235 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2501 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p218 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2502 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p236 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2504 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p219 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2505 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p237 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2507 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p220 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2508 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p238 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2510 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2511 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p83 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2512 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2513 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2514 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (¬p233 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2516 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p223 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2519 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p224 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p225 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2525 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p226 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2528 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p227 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2531 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2532 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2533 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p84 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=0) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2534 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (¬p207 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2535 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p207 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2536 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p239 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2537 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p207 G) → (¬p208 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2538 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p208 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2539 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p240 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2540 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p208 G) → (¬p209 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2541 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p209 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2542 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p241 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2543 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p209 G) → (¬p210 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2544 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p210 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2545 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p242 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2546 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p210 G) → (¬p211 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2547 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p211 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p243 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2549 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p211 G) → (¬p212 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p212 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2551 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p244 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2552 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p212 G) → (¬p213 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2553 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p213 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2554 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p245 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2555 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p213 G) → (¬p214 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2556 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p214 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2557 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p85 G) → (p246 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2558 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p85 G) → (p214 G) → (p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2559 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2561 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p215 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2563 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p215 G) → (¬p216 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2564 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p216 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2565 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p241 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2566 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p216 G) → (¬p217 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p217 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2568 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p242 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2569 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p217 G) → (¬p218 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p218 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2571 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p243 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2572 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p218 G) → (¬p219 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p219 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2574 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p244 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2575 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p219 G) → (¬p220 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2576 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p220 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2577 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p245 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2578 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p220 G) → (¬p221 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2579 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p221 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2580 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p246 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2581 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p86 G) → (p221 G) → (¬p222 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2582 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p86 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2583 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2584 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2586 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p223 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p224 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2591 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p87 G) → (p224 G) → (¬p225 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2592 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p225 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2593 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p243 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2594 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p87 G) → (p225 G) → (¬p226 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2595 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p226 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2598 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p227 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2599 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p245 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2600 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p87 G) → (p227 G) → (¬p228 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2601 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p228 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2603 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p87 G) → (p228 G) → (¬p229 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2604 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2605 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p87 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2607 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p215 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2608 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p247 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2609 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p215 G) → (¬p216 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2610 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p216 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2611 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p248 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2612 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p216 G) → (¬p217 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2613 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p217 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2614 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p249 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2615 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p217 G) → (¬p218 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2616 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p218 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2617 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p250 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2618 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p218 G) → (¬p219 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2619 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p219 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2620 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p251 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2621 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p219 G) → (¬p220 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2622 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p220 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p252 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p220 G) → (¬p221 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p221 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p253 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p221 G) → (¬p222 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p222 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p88 G) → (p254 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p88 G) → (p222 G) → (p254 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2631 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2633 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p223 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2635 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p223 G) → (¬p224 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p224 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2637 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p249 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2638 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p224 G) → (¬p225 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2639 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p225 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2640 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p250 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2641 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p225 G) → (¬p226 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p226 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p251 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p226 G) → (¬p227 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2645 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p227 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2646 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p252 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2647 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p227 G) → (¬p228 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2648 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p228 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2649 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p253 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2650 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p228 G) → (¬p229 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2651 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p229 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2652 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p254 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2653 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p89 G) → (p229 G) → (¬p230 G) → (p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2654 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p89 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2659 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p224 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2660 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p256 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2661 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p224 G) → (¬p225 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2662 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p225 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2663 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p257 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2664 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p225 G) → (¬p226 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2665 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p226 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2666 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p258 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p226 G) → (¬p227 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2668 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p227 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2669 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p259 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2670 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p227 G) → (¬p228 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2671 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p228 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2672 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p260 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2673 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p228 G) → (¬p229 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2674 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p229 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2675 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p261 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2676 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p229 G) → (¬p230 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2677 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p230 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2678 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p90 G) → (p262 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2679 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p90 G) → (p230 G) → (p262 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2681 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p199 G) → (¬p200 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2684 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p200 G) → (¬p201 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2687 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p201 G) → (¬p202 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2690 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p202 G) → (¬p203 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2693 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p203 G) → (¬p204 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2696 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p204 G) → (¬p205 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2699 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p205 G) → (¬p206 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2702 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p91 G) → (p206 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2704 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (¬p207 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2707 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p207 G) → (¬p208 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2710 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p208 G) → (¬p209 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2713 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p209 G) → (¬p210 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2716 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p210 G) → (¬p211 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2719 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p211 G) → (¬p212 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2722 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p212 G) → (¬p213 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2725 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p213 G) → (¬p214 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2728 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p92 G) → (p214 G) → (p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2736 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p93 G) → (p216 G) → (¬p217 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2742 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p93 G) → (p218 G) → (¬p219 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2745 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p93 G) → (p219 G) → (¬p220 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2748 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p93 G) → (p220 G) → (¬p221 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2751 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p93 G) → (p221 G) → (¬p222 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2767 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p94 G) → (p226 G) → (¬p227 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2773 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p94 G) → (p228 G) → (¬p229 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2776 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2778 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p208 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p279 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2781 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p209 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2782 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p280 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2783 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p209 G) → (¬p210 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p210 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2785 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p281 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2786 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p210 G) → (¬p211 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2787 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p211 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2788 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p282 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2789 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p211 G) → (¬p212 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2790 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p212 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2791 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p283 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2792 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p212 G) → (¬p213 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2793 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p213 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2794 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p284 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2795 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p213 G) → (¬p214 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2796 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p214 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2797 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p285 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2798 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p95 G) → (p214 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2799 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p95 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2801 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p215 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p279 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2804 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p216 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p280 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2806 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p216 G) → (¬p217 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2807 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p217 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2808 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p281 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2809 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p217 G) → (¬p218 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2810 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p218 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

end Green28R16.Case05x05K17

