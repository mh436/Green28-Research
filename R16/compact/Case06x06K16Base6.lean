import Case06x06K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h2569 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p279 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2570 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p361 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2571 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p120 G) → (p279 G) → (¬p281 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2572 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p281 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2575 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2576 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p121 G) → (¬p283 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2577 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p283 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2579 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p121 G) → (p283 G) → (¬p285 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2580 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p285 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2581 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p360 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2582 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p121 G) → (p285 G) → (¬p287 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2583 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p287 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2584 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p361 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2585 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p121 G) → (p287 G) → (¬p289 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2586 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p289 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p121 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2590 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2591 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2593 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (p293 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2595 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p122 G) → (p293 G) → (¬p294 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2596 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (p294 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2598 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p122 G) → (p294 G) → (¬p295 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2599 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (p295 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2602 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2603 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p122 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2604 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2605 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2606 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p123 G) → (p265 G) → (¬p267 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2608 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (p363 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2609 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p123 G) → (p267 G) → (¬p269 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2611 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (p364 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2614 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (p365 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2616 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p123 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2618 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2619 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p124 G) → (p273 G) → (¬p275 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2620 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p275 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2621 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p363 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2622 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p124 G) → (p275 G) → (¬p277 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2623 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p277 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2624 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p364 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2625 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p124 G) → (p277 G) → (¬p279 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2626 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p279 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2627 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p365 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2628 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p124 G) → (p279 G) → (¬p281 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2629 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p281 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2630 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p124 G) → (p366 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2631 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p124 G) → (p281 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2634 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p283 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2635 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p363 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2636 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p125 G) → (p283 G) → (¬p285 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2637 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p285 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2638 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p364 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2639 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p125 G) → (p285 G) → (¬p287 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2640 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p287 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2641 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p365 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2642 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p125 G) → (p287 G) → (¬p289 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2643 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p289 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2644 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p366 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2645 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p125 G) → (p289 G) → (¬p291 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2646 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p291 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2647 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p125 G) → (p367 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2648 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p125 G) → (p291 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2649 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (¬p363 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2654 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p294 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2655 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p365 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2656 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p126 G) → (p294 G) → (¬p295 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2657 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p295 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2658 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p366 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2659 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p126 G) → (p295 G) → (¬p296 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2660 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p296 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2661 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p367 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2662 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p126 G) → (p296 G) → (¬p297 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2663 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p126 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2665 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (¬p275 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2666 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p127 G) → (p275 G) → (¬p277 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2668 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (p368 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2671 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (p369 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2672 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p127 G) → (p279 G) → (¬p281 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2674 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (p370 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2676 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2677 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p127 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2678 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2681 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p368 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p128 G) → (p285 G) → (¬p287 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2683 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p287 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2684 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p369 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2685 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p128 G) → (p287 G) → (¬p289 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2686 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p289 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2687 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p370 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2688 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p128 G) → (p289 G) → (¬p291 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2689 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p291 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2690 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p371 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2691 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p128 G) → (p291 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2692 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p128 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2697 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p294 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p129 G) → (p294 G) → (¬p295 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2700 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p295 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2701 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p370 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2702 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p129 G) → (p295 G) → (¬p296 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p296 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2704 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p371 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2705 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p129 G) → (p296 G) → (¬p297 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2706 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p297 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2707 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p129 G) → (p372 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2708 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p129 G) → (p297 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2710 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2713 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p373 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2716 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p374 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2717 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p130 G) → (p289 G) → (¬p291 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2718 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p291 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2719 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p375 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2720 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p130 G) → (p291 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2721 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p376 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2722 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p130 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2726 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p373 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2730 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p131 G) → (p295 G) → (¬p296 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2731 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p296 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p375 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2733 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p131 G) → (p296 G) → (¬p297 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2734 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p297 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2735 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p376 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2736 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p131 G) → (p297 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2737 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p131 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2745 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p132 G) → (p379 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2748 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p132 G) → (p380 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2749 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p132 G) → (p297 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2750 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p132 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2751 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p132 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2755 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p133 G) → (p257 G) → (¬p259 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2767 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p134 G) → (p265 G) → (¬p267 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2770 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p134 G) → (p267 G) → (¬p269 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2773 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p134 G) → (p269 G) → (¬p271 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2776 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p134 G) → (p271 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2780 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p135 G) → (p273 G) → (¬p275 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2783 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p135 G) → (p275 G) → (¬p277 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2786 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p135 G) → (p277 G) → (¬p279 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2789 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p135 G) → (p279 G) → (¬p281 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2792 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p135 G) → (p281 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2794 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (¬p283 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2797 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (p283 G) → (¬p285 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2800 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (p285 G) → (¬p287 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2803 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (p287 G) → (¬p289 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2806 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (p289 G) → (¬p291 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p136 G) → (p291 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2814 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p137 G) → (p293 G) → (¬p294 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2817 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p137 G) → (p294 G) → (¬p295 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2820 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p137 G) → (p295 G) → (¬p296 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2823 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p137 G) → (p296 G) → (¬p297 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2825 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2826 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2827 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2830 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (p393 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (p394 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2835 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (p395 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2836 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2837 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p138 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2839 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (¬p275 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2842 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (p393 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2843 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p139 G) → (p277 G) → (¬p279 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2845 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (p394 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2846 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p139 G) → (p279 G) → (¬p281 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2848 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (p395 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2849 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p139 G) → (p281 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2850 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2851 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p139 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2855 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p393 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2858 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p394 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p140 G) → (p287 G) → (¬p289 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2861 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p395 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p140 G) → (p289 G) → (¬p291 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2863 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p291 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2864 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p396 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2865 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p140 G) → (p291 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2866 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p140 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2872 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p394 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2874 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p295 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2875 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p395 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p141 G) → (p295 G) → (¬p296 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2877 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p296 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2878 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p396 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2879 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p141 G) → (p296 G) → (¬p297 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2880 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p297 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2881 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p141 G) → (p397 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2882 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p141 G) → (p297 G) → (p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2884 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (¬p275 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2885 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2888 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (p398 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2891 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (p399 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2894 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2895 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p142 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2897 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2900 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p398 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2903 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p399 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2904 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p143 G) → (p289 G) → (¬p291 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2905 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p291 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2906 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p400 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2907 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p143 G) → (p291 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2908 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2909 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p143 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2916 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p144 G) → (p399 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2917 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p144 G) → (p295 G) → (¬p296 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2919 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p144 G) → (p400 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2920 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p144 G) → (p296 G) → (¬p297 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2921 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p144 G) → (p297 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2922 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p144 G) → (p401 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2923 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p144 G) → (p297 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2924 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p144 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2926 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2927 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (¬p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2930 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (p403 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2933 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (p404 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2935 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2936 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2937 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p145 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2939 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2942 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (p403 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2945 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (p404 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2948 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (p405 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2949 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p146 G) → (p297 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2950 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2951 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p146 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2957 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p147 G) → (p408 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2960 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p147 G) → (p409 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2962 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p147 G) → (p410 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2963 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p147 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2964 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p147 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2965 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p148 G) → (¬p303 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2966 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p303 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2967 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p328 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2968 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p148 G) → (p303 G) → (¬p304 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p304 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2970 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p329 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2971 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p148 G) → (p304 G) → (¬p305 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2972 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p305 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2973 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p330 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2974 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p148 G) → (p305 G) → (¬p306 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2975 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p306 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2976 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p148 G) → (p331 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2977 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p148 G) → (p306 G) → (¬p307 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x06K16

