import Case04x06K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K17

theorem h2454 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p185 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p274 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2457 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p187 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2458 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p275 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2459 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p83 G) → (p187 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2460 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2465 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p190 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2468 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p191 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2469 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p271 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2470 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p84 G) → (p191 G) → (¬p192 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2471 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p192 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2472 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p272 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2474 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p193 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2475 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p273 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2477 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p194 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2478 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p274 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2479 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p84 G) → (p194 G) → (¬p195 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2480 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p195 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2481 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p275 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2483 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p196 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2484 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p84 G) → (p276 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2485 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p84 G) → (p196 G) → (p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2489 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p277 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2492 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p278 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p192 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2495 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p279 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2498 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p280 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2501 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p281 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2504 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p282 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2507 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p283 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2509 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p85 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2510 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (¬p205 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2513 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p205 G) → (¬p206 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2516 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p206 G) → (¬p207 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2519 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p207 G) → (¬p208 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2522 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p208 G) → (¬p209 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2525 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p209 G) → (¬p210 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2528 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p210 G) → (¬p211 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2531 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p211 G) → (¬p212 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2534 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p86 G) → (p212 G) → (p252 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2536 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (¬p213 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2539 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p213 G) → (¬p214 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2542 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p214 G) → (¬p215 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2545 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p215 G) → (¬p216 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2548 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p216 G) → (¬p217 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2551 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p217 G) → (¬p218 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2554 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p218 G) → (¬p219 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2557 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p87 G) → (p219 G) → (¬p220 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2570 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p88 G) → (p223 G) → (¬p224 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p88 G) → (p224 G) → (¬p225 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2576 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p88 G) → (p225 G) → (¬p226 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2626 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p213 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2627 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p253 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2628 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p213 G) → (¬p214 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2629 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p214 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2630 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p254 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2631 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p214 G) → (¬p215 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2632 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p215 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2633 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p255 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2634 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p215 G) → (¬p216 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2635 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p216 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2636 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p256 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2637 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p216 G) → (¬p217 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2638 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p217 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2639 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p257 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2640 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p217 G) → (¬p218 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2641 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p218 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2642 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p258 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2643 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p218 G) → (¬p219 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2644 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p219 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2645 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p259 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2646 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p219 G) → (¬p220 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2647 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p220 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2648 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p91 G) → (p260 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2649 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p91 G) → (p220 G) → (p260 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2650 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2652 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p221 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2654 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p92 G) → (p221 G) → (¬p222 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2655 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p222 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2656 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p255 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2657 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p92 G) → (p222 G) → (¬p223 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p223 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2659 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p256 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2661 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p224 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2662 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p257 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2664 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p225 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2665 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p258 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p226 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2668 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p259 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2670 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p227 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2671 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p260 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2672 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p92 G) → (p227 G) → (¬p228 G) → (p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2673 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p92 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2674 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2675 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2677 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p229 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2680 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p230 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2683 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p231 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2684 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p257 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2686 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p232 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2687 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p258 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p233 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2690 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p259 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2692 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p234 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2693 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p260 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2695 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2696 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p93 G) → (p236 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2699 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2701 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p237 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2707 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p239 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2710 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p240 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2713 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p241 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2716 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2718 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p94 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2720 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p221 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2721 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p261 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2723 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p222 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2724 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p262 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2726 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p223 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2727 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p263 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2728 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p223 G) → (¬p224 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2729 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p224 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2730 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p264 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2731 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p224 G) → (¬p225 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2732 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p225 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2733 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p265 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2734 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p225 G) → (¬p226 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2735 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p226 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2736 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p266 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2737 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p226 G) → (¬p227 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2738 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p227 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2739 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p267 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2740 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p227 G) → (¬p228 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2741 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p228 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2742 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p95 G) → (p268 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2743 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p95 G) → (p228 G) → (p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p229 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2749 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p230 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2752 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p231 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2753 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p264 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2754 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p96 G) → (p231 G) → (¬p232 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2755 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p232 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p265 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2758 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p233 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2759 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p266 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2761 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p234 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2762 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p267 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p96 G) → (p234 G) → (¬p235 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2764 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p235 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p268 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p96 G) → (p235 G) → (¬p236 G) → (p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2767 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p96 G) → (p236 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2771 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p237 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2774 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p238 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2777 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p239 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2780 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p240 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2783 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p241 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2786 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p242 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2789 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p97 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2793 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p269 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2795 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p230 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p270 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2797 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p98 G) → (p230 G) → (¬p231 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2798 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p231 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p271 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2801 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p232 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p272 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2804 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p233 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p273 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2806 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p98 G) → (p233 G) → (¬p234 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2807 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p234 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2808 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p274 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2810 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p235 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2811 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p275 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2812 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p98 G) → (p235 G) → (¬p236 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2813 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p236 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2814 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p98 G) → (p276 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2815 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p98 G) → (p236 G) → (p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2818 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p237 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2821 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p238 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2824 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p239 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2827 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p240 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2828 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p273 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2830 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p241 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2831 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p274 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p242 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p275 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2836 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p243 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2837 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p276 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2839 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p99 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2842 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p277 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2844 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p238 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2845 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p278 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2847 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p239 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2848 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p279 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2850 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p240 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2851 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p280 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2853 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p241 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2854 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p281 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2856 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p242 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2857 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p282 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p243 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2860 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p283 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p244 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h2863 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p100 G) → (p284 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h2864 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p100 G) → (p244 G) → (p284 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2865 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 0)) → (G.x 1 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_5 := G.yStrict (i:=1) (j:=5) (by decide) (by decide)
  omega

theorem h2866 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2867 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2868 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h2869 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2871 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2872 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 2)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2873 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h2874 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2875 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2876 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2877 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2878 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2879 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2880 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2881 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2882 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2883 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 3 + G.y 2)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2884 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 2)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2885 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2886 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2887 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2888 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2889 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h2890 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2891 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2892 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2893 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2894 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2895 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2896 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2897 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2898 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2899 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case04x06K17

