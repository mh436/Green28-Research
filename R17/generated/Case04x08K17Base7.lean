import Case04x08K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h2594 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p290 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2595 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (p235 G) → (¬p237 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2596 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p237 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2597 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p291 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2598 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (p237 G) → (¬p239 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2599 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p239 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2600 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p292 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2601 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (p239 G) → (¬p241 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2602 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p241 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2603 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p293 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2604 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (p241 G) → (¬p243 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2605 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p243 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2606 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p294 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2607 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (p243 G) → (¬p245 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2608 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2609 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2610 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2612 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p247 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2613 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p291 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2614 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p112 G) → (p247 G) → (¬p249 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p249 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2616 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p292 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2617 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p112 G) → (p249 G) → (¬p251 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2618 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p251 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2619 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p293 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2620 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p112 G) → (p251 G) → (¬p253 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2621 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p253 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2622 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p294 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2623 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p112 G) → (p253 G) → (¬p255 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2624 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p255 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2625 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p112 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2627 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2628 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (¬p291 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2630 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p259 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2633 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p261 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2635 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p113 G) → (p261 G) → (¬p263 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p263 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2638 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p113 G) → (p263 G) → (¬p265 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2639 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p265 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2640 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2641 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p113 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2644 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (¬p291 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2645 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (¬p292 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2647 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p271 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2650 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p272 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2653 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2654 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2655 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2656 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p114 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2657 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (¬p235 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2658 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p235 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2659 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p295 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2660 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p235 G) → (¬p237 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2661 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p237 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2662 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p296 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2663 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p237 G) → (¬p239 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2664 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p239 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2665 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p297 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2666 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p239 G) → (¬p241 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2667 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p241 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2668 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p298 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2669 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p241 G) → (¬p243 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2670 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p243 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2671 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p299 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2672 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p243 G) → (¬p245 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2673 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p245 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2674 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p115 G) → (p300 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2675 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p115 G) → (p245 G) → (p300 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2676 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2678 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p247 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2679 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p296 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2680 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p116 G) → (p247 G) → (¬p249 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2681 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p249 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2682 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p297 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2683 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p116 G) → (p249 G) → (¬p251 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2684 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p251 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2685 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p298 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2686 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p116 G) → (p251 G) → (¬p253 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2687 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p253 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2688 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p299 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p116 G) → (p253 G) → (¬p255 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2690 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p255 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2691 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p300 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2692 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p116 G) → (p255 G) → (¬p257 G) → (p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2693 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p116 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2695 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2697 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p259 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2700 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p261 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2701 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p298 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2702 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p117 G) → (p261 G) → (¬p263 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p263 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2704 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p299 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2705 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p117 G) → (p263 G) → (¬p265 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2706 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p265 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2707 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p300 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2708 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p117 G) → (p265 G) → (¬p267 G) → (p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2709 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2710 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p117 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2712 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2713 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2715 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (p271 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2718 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (p272 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2720 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p118 G) → (p272 G) → (¬p273 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2721 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (p273 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2723 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p118 G) → (p273 G) → (¬p274 G) → (p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2724 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2725 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p118 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2728 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p247 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2729 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p301 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2730 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p247 G) → (¬p249 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2731 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p249 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p302 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2733 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p249 G) → (¬p251 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2734 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p251 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2735 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p303 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2736 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p251 G) → (¬p253 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2737 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p253 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2738 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p304 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2739 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p253 G) → (¬p255 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2740 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p255 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2741 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p305 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2742 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p255 G) → (¬p257 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2743 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p257 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2744 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p119 G) → (p306 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2745 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p119 G) → (p257 G) → (p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (¬p301 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2748 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p259 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2749 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p302 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2751 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p261 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2752 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p303 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2753 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p120 G) → (p261 G) → (¬p263 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2754 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p263 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2755 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p304 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2756 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p120 G) → (p263 G) → (¬p265 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2757 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p265 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2758 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p305 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2759 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p120 G) → (p265 G) → (¬p267 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2760 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p267 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2761 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p306 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2762 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p120 G) → (p267 G) → (¬p269 G) → (p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2763 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p120 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2765 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2767 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p271 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2770 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p272 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2773 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p273 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2776 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p274 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2777 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p306 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2778 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p121 G) → (p274 G) → (¬p275 G) → (p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2779 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2780 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p121 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2787 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p122 G) → (p261 G) → (¬p263 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2788 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p263 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2789 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p309 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2790 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p122 G) → (p263 G) → (¬p265 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2791 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p265 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2792 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p310 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2793 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p122 G) → (p265 G) → (¬p267 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2794 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p267 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2795 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p311 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2796 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p122 G) → (p267 G) → (¬p269 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2797 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p269 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2798 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p122 G) → (p312 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2799 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p122 G) → (p269 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2805 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p272 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2808 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p273 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2809 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p310 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2810 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p123 G) → (p273 G) → (¬p274 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2811 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p274 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2812 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p311 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2813 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p123 G) → (p274 G) → (¬p275 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2814 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p275 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2815 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p312 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2816 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p123 G) → (p275 G) → (¬p276 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2817 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p123 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2826 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p315 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2828 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p274 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2829 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p316 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2830 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p124 G) → (p274 G) → (¬p275 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2831 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p275 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2832 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p317 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p124 G) → (p275 G) → (¬p276 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2834 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p276 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2835 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p124 G) → (p318 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2836 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p124 G) → (p276 G) → (p318 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2838 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p125 G) → (p199 G) → (¬p201 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2841 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p125 G) → (p201 G) → (¬p203 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2844 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p125 G) → (p203 G) → (¬p205 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2855 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (¬p211 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2858 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (p211 G) → (¬p213 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2861 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (p213 G) → (¬p215 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2864 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (p215 G) → (¬p217 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2867 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (p217 G) → (¬p219 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2870 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p126 G) → (p219 G) → (¬p221 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2875 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (¬p223 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2878 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (p223 G) → (¬p225 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2881 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (p225 G) → (¬p227 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2884 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (p227 G) → (¬p229 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2887 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (p229 G) → (¬p231 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2890 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p127 G) → (p231 G) → (¬p233 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2894 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p128 G) → (¬p235 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2897 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p128 G) → (p235 G) → (¬p237 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2900 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p128 G) → (p237 G) → (¬p239 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2903 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p128 G) → (p239 G) → (¬p241 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2906 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p128 G) → (p241 G) → (¬p243 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2912 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p129 G) → (¬p247 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2915 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p129 G) → (p247 G) → (¬p249 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2918 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p129 G) → (p249 G) → (¬p251 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2921 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p129 G) → (p251 G) → (¬p253 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2932 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p130 G) → (p259 G) → (¬p261 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2935 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p130 G) → (p261 G) → (¬p263 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2948 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p131 G) → (p271 G) → (¬p272 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2954 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2955 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p132 G) → (p211 G) → (¬p213 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2957 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p331 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2958 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p132 G) → (p213 G) → (¬p215 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2959 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p215 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2960 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p332 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2961 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p132 G) → (p215 G) → (¬p217 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2962 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p217 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2963 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p333 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2964 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p132 G) → (p217 G) → (¬p219 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2965 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p219 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2966 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p334 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2967 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p132 G) → (p219 G) → (¬p221 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p335 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2971 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p132 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2974 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p331 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2975 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p223 G) → (¬p225 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2976 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p225 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2977 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p332 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2978 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p225 G) → (¬p227 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2979 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p227 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2980 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p333 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2981 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p227 G) → (¬p229 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2982 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p229 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2983 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p334 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2984 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p229 G) → (¬p231 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2985 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p231 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2986 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p335 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2987 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p231 G) → (¬p233 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x08K17

