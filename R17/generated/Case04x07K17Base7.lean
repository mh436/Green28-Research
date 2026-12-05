import Case04x07K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h2515 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p269 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2516 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p94 G) → (p233 G) → (¬p234 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2517 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p234 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2518 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p270 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2519 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p94 G) → (p234 G) → (¬p235 G) → (p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2520 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2526 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p272 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p231 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2529 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p273 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2530 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p95 G) → (p231 G) → (¬p232 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2531 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p232 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2532 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p274 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2533 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p95 G) → (p232 G) → (¬p233 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2534 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p233 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2535 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p275 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2536 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p95 G) → (p233 G) → (¬p234 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p234 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2538 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p276 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2539 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p95 G) → (p234 G) → (¬p235 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2540 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p235 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2541 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p95 G) → (p277 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2542 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p95 G) → (p235 G) → (p277 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2544 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p96 G) → (p159 G) → (¬p161 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2547 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p96 G) → (p161 G) → (¬p163 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2550 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p96 G) → (p163 G) → (¬p165 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2564 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (¬p173 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2567 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p173 G) → (¬p175 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p175 G) → (¬p177 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p177 G) → (¬p179 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2576 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p179 G) → (¬p181 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2579 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p181 G) → (¬p183 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2585 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p97 G) → (p185 G) → (p291 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2587 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (¬p187 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2590 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p187 G) → (¬p189 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2593 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p189 G) → (¬p191 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2596 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p191 G) → (¬p193 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2599 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p193 G) → (¬p195 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2602 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p195 G) → (¬p197 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2605 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p98 G) → (p197 G) → (¬p199 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2609 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (¬p201 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2612 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (p201 G) → (¬p203 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (p203 G) → (¬p205 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2618 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (p205 G) → (¬p207 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2621 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (p207 G) → (¬p209 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2624 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p99 G) → (p209 G) → (¬p211 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2633 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p100 G) → (p215 G) → (¬p217 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p100 G) → (p217 G) → (¬p219 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2639 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p100 G) → (p219 G) → (¬p221 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p100 G) → (p221 G) → (¬p223 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2659 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p101 G) → (p231 G) → (¬p232 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2664 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (¬p173 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2667 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p292 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2668 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p102 G) → (p175 G) → (¬p177 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2669 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p177 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2670 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p293 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2671 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p102 G) → (p177 G) → (¬p179 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2672 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p179 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p294 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2674 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p102 G) → (p179 G) → (¬p181 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2675 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p181 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2676 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p295 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2677 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p102 G) → (p181 G) → (¬p183 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2678 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p183 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2679 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p296 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p297 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2684 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p102 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2686 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p187 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2687 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p292 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2688 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p187 G) → (¬p189 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2689 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p189 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2690 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p293 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2691 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p189 G) → (¬p191 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2692 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p191 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2693 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p294 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2694 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p191 G) → (¬p193 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2695 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p193 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2696 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p295 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2697 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p193 G) → (¬p195 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2698 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p195 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p296 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2700 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p195 G) → (¬p197 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2701 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p197 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p297 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2703 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p103 G) → (p197 G) → (¬p199 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2704 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p199 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2705 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p103 G) → (p298 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2707 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (¬p292 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2709 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p201 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2711 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p201 G) → (¬p203 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2712 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p203 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2713 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p294 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2714 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p203 G) → (¬p205 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2715 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p205 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2716 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p295 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2717 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p205 G) → (¬p207 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2718 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p207 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2719 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p296 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2720 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p207 G) → (¬p209 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2721 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p209 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2722 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p297 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2723 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p209 G) → (¬p211 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2724 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p211 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2725 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p298 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2726 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p104 G) → (p211 G) → (¬p213 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2727 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p104 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2729 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2731 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p215 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p294 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2733 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p105 G) → (p215 G) → (¬p217 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2734 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p217 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2735 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p295 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2736 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p105 G) → (p217 G) → (¬p219 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2737 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p219 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2738 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p296 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2739 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p105 G) → (p219 G) → (¬p221 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2740 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p221 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2741 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p297 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2742 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p105 G) → (p221 G) → (¬p223 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2743 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p223 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2744 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p298 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2745 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p105 G) → (p223 G) → (¬p225 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2747 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p105 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2750 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2752 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p229 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2755 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p230 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p296 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2757 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p106 G) → (p230 G) → (¬p231 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2758 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p231 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2759 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p297 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2760 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p106 G) → (p231 G) → (¬p232 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2761 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p232 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2762 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p298 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p106 G) → (p232 G) → (¬p233 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2764 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2765 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2766 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p106 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2767 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (¬p187 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2770 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p299 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2772 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p191 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2773 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p300 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2774 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p107 G) → (p191 G) → (¬p193 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2775 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p193 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2776 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p301 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2777 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p107 G) → (p193 G) → (¬p195 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2778 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p195 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p302 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2780 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p107 G) → (p195 G) → (¬p197 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2781 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p197 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2782 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p303 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2783 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p107 G) → (p197 G) → (¬p199 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2785 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p304 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2787 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p107 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2792 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p203 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2793 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p300 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2794 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p203 G) → (¬p205 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2795 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p205 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p301 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2797 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p205 G) → (¬p207 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2798 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p207 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p302 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2800 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p207 G) → (¬p209 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2801 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p209 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p303 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2803 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p209 G) → (¬p211 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2804 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p211 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p304 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2806 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p211 G) → (¬p213 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2807 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p213 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2808 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p108 G) → (p305 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2809 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p108 G) → (p213 G) → (p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2810 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2812 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p215 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2814 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p215 G) → (¬p217 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2815 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p217 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2816 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p301 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2817 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p217 G) → (¬p219 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2818 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p219 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2819 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p302 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2820 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p219 G) → (¬p221 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2821 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p221 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2822 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p303 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2823 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p221 G) → (¬p223 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2824 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p223 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2825 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p304 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2826 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p223 G) → (¬p225 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2827 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p225 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2828 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p305 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2829 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p109 G) → (p225 G) → (¬p227 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2830 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p109 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2834 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p229 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2837 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p230 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2838 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p302 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2840 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p231 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2841 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p303 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2842 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p110 G) → (p231 G) → (¬p232 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2843 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p232 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2844 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p304 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2845 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p110 G) → (p232 G) → (¬p233 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2846 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p233 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2847 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p305 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2848 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p110 G) → (p233 G) → (¬p234 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2849 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2850 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p110 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2854 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p306 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2855 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p111 G) → (p203 G) → (¬p205 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2857 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p307 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p207 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2860 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p308 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p209 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2863 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p309 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2864 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p111 G) → (p209 G) → (¬p211 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2865 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p211 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2866 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p310 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2867 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p111 G) → (p211 G) → (¬p213 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2868 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p213 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2869 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p311 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2871 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p111 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2874 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p306 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p217 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2877 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p307 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2878 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p217 G) → (¬p219 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2879 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p219 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2880 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p308 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2881 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p219 G) → (¬p221 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p221 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2883 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p309 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2884 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p221 G) → (¬p223 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2885 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p223 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2886 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p310 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2887 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p223 G) → (¬p225 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2888 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p225 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2889 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p311 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2890 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p225 G) → (¬p227 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2891 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p227 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2892 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p112 G) → (p312 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p112 G) → (p227 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2896 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p229 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2899 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p230 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2900 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p308 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case04x07K17

