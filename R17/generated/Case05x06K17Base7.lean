import Case05x06K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h2439 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p273 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2440 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p244 G) → (¬p245 G) → (p273 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2441 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2443 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p239 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2445 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p239 G) → (¬p240 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2446 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p240 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2447 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p275 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p240 G) → (¬p241 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2449 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p241 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2450 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p276 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2451 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p241 G) → (¬p242 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2452 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p242 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2453 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p277 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2454 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p242 G) → (¬p243 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2455 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p243 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2456 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p278 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2457 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p243 G) → (¬p244 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2458 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p244 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2459 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p279 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2460 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p244 G) → (¬p245 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2461 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p245 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2462 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p86 G) → (p280 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2463 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p86 G) → (p245 G) → (p280 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2464 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2465 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p87 G) → (p183 G) → (¬p185 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2466 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p185 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2467 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p288 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2468 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p87 G) → (p185 G) → (¬p187 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2469 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p187 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2470 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p289 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2471 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p87 G) → (p187 G) → (¬p189 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2472 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p189 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p290 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2474 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p87 G) → (p189 G) → (¬p191 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2475 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p191 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p291 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2477 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p87 G) → (p191 G) → (¬p193 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2479 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p292 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2482 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p293 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2484 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p87 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2485 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (¬p197 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2486 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p197 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2487 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p288 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2488 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p197 G) → (¬p199 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2489 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p199 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2490 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p289 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2491 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p199 G) → (¬p201 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2492 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p201 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2493 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p290 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p201 G) → (¬p203 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2495 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p203 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2496 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p291 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p203 G) → (¬p205 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2498 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p205 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2499 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p292 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2500 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p205 G) → (¬p207 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2501 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p207 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2502 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p293 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2503 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p88 G) → (p207 G) → (¬p209 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2504 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p209 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2505 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p88 G) → (p294 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2507 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2508 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p89 G) → (¬p211 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2509 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p211 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2510 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p289 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2511 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p89 G) → (p211 G) → (¬p213 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2512 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p213 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2513 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p290 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2514 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p89 G) → (p213 G) → (¬p215 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2515 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p215 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2516 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p291 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2517 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p89 G) → (p215 G) → (¬p217 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2518 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p217 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2519 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p292 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2520 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p89 G) → (p217 G) → (¬p219 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2521 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p219 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p293 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2524 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p221 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2525 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p89 G) → (p294 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2529 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2530 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (¬p225 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2531 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p225 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2532 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p290 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2533 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (p225 G) → (¬p227 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2534 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p227 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2535 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p291 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2536 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (p227 G) → (¬p229 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p229 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2538 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p292 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2539 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (p229 G) → (¬p231 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2540 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p231 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2542 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (p231 G) → (¬p233 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2543 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p233 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2545 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p90 G) → (p233 G) → (¬p235 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2546 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2547 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p90 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2548 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2549 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2550 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2552 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p239 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2554 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p91 G) → (p239 G) → (¬p240 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2555 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p240 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2556 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p292 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2557 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p91 G) → (p240 G) → (¬p241 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2558 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p241 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2559 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p293 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2560 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p91 G) → (p241 G) → (¬p242 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2561 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p242 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2564 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2565 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p91 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2567 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2568 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p197 G) → (¬p199 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2569 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p199 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2570 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p295 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2571 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p199 G) → (¬p201 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2572 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p201 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2573 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p296 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2574 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p201 G) → (¬p203 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2575 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p203 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2576 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p297 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2577 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p203 G) → (¬p205 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2578 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p205 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2579 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p298 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2580 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p205 G) → (¬p207 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2581 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p207 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2582 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p299 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2583 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p92 G) → (p207 G) → (¬p209 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2584 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p209 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2585 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p300 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2587 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p92 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2588 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (¬p211 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2589 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p211 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2590 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p295 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2591 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p211 G) → (¬p213 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2592 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p213 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2593 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p296 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2594 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p213 G) → (¬p215 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2595 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p215 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2596 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p297 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2597 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p215 G) → (¬p217 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2598 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p217 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2599 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p298 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2600 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p217 G) → (¬p219 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2601 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p219 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2602 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p299 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2603 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p219 G) → (¬p221 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2604 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p221 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2605 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p300 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2606 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p93 G) → (p221 G) → (¬p223 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2607 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p223 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2608 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p93 G) → (p301 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2610 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2611 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (¬p225 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2612 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p225 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2613 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p296 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2614 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p225 G) → (¬p227 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p227 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2616 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p297 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2617 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p227 G) → (¬p229 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2618 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p229 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2619 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p298 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2620 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p229 G) → (¬p231 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2621 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p231 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2622 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p299 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2623 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p231 G) → (¬p233 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2624 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p233 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2625 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p300 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2626 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p233 G) → (¬p235 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2627 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p235 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2628 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p301 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2629 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p94 G) → (p235 G) → (¬p237 G) → (p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2630 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p94 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2631 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2632 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2634 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p239 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2636 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p95 G) → (p239 G) → (¬p240 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2637 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p240 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2638 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p298 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2639 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p95 G) → (p240 G) → (¬p241 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2640 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p241 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2641 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p299 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2642 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p95 G) → (p241 G) → (¬p242 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2643 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p242 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2644 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p300 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2645 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p95 G) → (p242 G) → (¬p243 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2646 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p243 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2647 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p301 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2648 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p95 G) → (p243 G) → (¬p244 G) → (p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2649 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2650 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p95 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2651 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2652 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p211 G) → (¬p213 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2653 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p213 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2654 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p302 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2655 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p213 G) → (¬p215 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2656 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p215 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2657 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p303 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2658 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p215 G) → (¬p217 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2659 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p217 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2660 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p304 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2661 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p217 G) → (¬p219 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2662 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p219 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2663 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p305 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2664 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p219 G) → (¬p221 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2665 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p221 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2666 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p306 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p221 G) → (¬p223 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2668 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p223 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2669 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p307 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2670 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p96 G) → (p223 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2671 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p96 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2673 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p225 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2674 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p302 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2675 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p225 G) → (¬p227 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2676 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p227 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2677 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p303 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2678 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p227 G) → (¬p229 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2679 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p229 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2680 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p304 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2681 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p229 G) → (¬p231 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2682 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p231 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2683 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p305 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2684 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p231 G) → (¬p233 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2685 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p233 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2686 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p306 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2687 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p233 G) → (¬p235 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2688 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p235 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2689 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p307 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2690 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p235 G) → (¬p237 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2691 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p237 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2692 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p97 G) → (p308 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2693 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p97 G) → (p237 G) → (p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2694 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2696 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p239 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2698 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p239 G) → (¬p240 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2699 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p240 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2700 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p304 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2701 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p240 G) → (¬p241 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2702 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p241 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

end Green28R16.Case05x06K17

