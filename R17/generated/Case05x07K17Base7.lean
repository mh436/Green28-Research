import Case05x07K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h2650 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p104 G) → (p269 G) → (¬p271 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2651 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p271 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2652 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p317 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2653 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p104 G) → (p271 G) → (¬p273 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2654 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p273 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2655 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p318 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2658 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2659 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2660 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p105 G) → (¬p277 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2661 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p277 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2662 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p315 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2663 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p105 G) → (p277 G) → (¬p279 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2664 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p279 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2665 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p316 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2666 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p105 G) → (p279 G) → (¬p281 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2667 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p281 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2668 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p317 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2669 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p105 G) → (p281 G) → (¬p283 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2670 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p283 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2674 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p105 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2675 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2676 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2677 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2679 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p289 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2680 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p316 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p291 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2685 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p293 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2688 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2689 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p106 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2691 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2692 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2693 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2694 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2696 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p301 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p302 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2703 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p304 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2704 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2705 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p107 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2706 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (¬p265 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2707 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p265 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2708 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p319 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2709 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (p265 G) → (¬p267 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2710 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p267 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2711 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p320 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2712 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (p267 G) → (¬p269 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2713 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p269 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2714 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p321 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2715 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (p269 G) → (¬p271 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2716 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p271 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2717 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p322 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2718 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (p271 G) → (¬p273 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2719 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p273 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2720 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p323 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2721 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p108 G) → (p273 G) → (¬p275 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2722 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p275 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2723 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p108 G) → (p324 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2725 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2726 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (¬p277 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2727 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p277 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2728 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p320 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2729 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (p277 G) → (¬p279 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2730 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p279 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2731 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p321 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2732 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (p279 G) → (¬p281 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2733 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p281 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2734 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p322 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2735 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (p281 G) → (¬p283 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2736 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p283 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2737 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p323 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2738 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (p283 G) → (¬p285 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2739 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p285 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2740 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p324 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2741 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p109 G) → (p285 G) → (¬p287 G) → (p324 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2742 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p109 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2743 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2744 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2745 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p110 G) → (¬p289 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2746 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p289 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2747 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p321 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2748 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p110 G) → (p289 G) → (¬p291 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2749 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p291 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2750 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p322 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2751 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p110 G) → (p291 G) → (¬p293 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2752 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p293 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2753 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p323 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2754 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p110 G) → (p293 G) → (¬p295 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2755 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p295 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2757 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p110 G) → (p295 G) → (¬p297 G) → (p324 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2758 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2759 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p110 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2760 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2761 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2762 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2764 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p301 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p322 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p111 G) → (p301 G) → (¬p302 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2767 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p302 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2769 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p111 G) → (p302 G) → (¬p303 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2770 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p303 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2773 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p304 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2774 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2775 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p111 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2776 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (¬p277 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2777 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p277 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2778 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p325 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2779 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p277 G) → (¬p279 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2780 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p279 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2781 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p326 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2782 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p279 G) → (¬p281 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2783 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p281 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2784 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p327 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2785 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p281 G) → (¬p283 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2786 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p283 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2787 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p328 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2788 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p283 G) → (¬p285 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2789 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p285 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2790 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p329 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2791 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p285 G) → (¬p287 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2792 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p287 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2793 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p112 G) → (p330 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2794 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p112 G) → (p287 G) → (p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2795 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2797 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p289 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p113 G) → (p289 G) → (¬p291 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2800 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p291 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2801 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p327 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2802 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p113 G) → (p291 G) → (¬p293 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2803 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p293 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2804 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p328 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2805 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p113 G) → (p293 G) → (¬p295 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2806 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p295 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2807 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p329 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2808 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p113 G) → (p295 G) → (¬p297 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p297 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2810 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p330 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2811 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p113 G) → (p297 G) → (¬p299 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2812 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p113 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2813 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2814 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2816 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p301 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2818 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p114 G) → (p301 G) → (¬p302 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2819 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p302 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2820 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p328 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2821 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p114 G) → (p302 G) → (¬p303 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2822 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p303 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2824 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p114 G) → (p303 G) → (¬p304 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2825 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p304 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2826 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p330 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2827 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p114 G) → (p304 G) → (¬p305 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2828 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2829 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p114 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2830 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (¬p289 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2832 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p331 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p289 G) → (¬p291 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2834 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p291 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2835 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p332 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2836 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p291 G) → (¬p293 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2837 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p293 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2838 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p333 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2839 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p293 G) → (¬p295 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2840 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p295 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2841 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p334 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2842 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p295 G) → (¬p297 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2843 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p297 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2844 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p335 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2845 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p297 G) → (¬p299 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2846 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p299 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2847 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p115 G) → (p336 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2848 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p115 G) → (p299 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2851 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p301 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2854 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p302 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2856 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p116 G) → (p302 G) → (¬p303 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2857 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p303 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2858 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p334 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p116 G) → (p303 G) → (¬p304 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2860 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p304 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2861 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p335 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p116 G) → (p304 G) → (¬p305 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2863 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p305 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2864 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p336 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2865 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p116 G) → (p305 G) → (¬p306 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2866 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p116 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p301 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2871 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p302 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2873 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p117 G) → (p302 G) → (¬p303 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2874 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p303 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2875 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p339 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p117 G) → (p303 G) → (¬p304 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2877 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p304 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2878 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p340 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2879 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p117 G) → (p304 G) → (¬p305 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2880 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p305 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2881 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p341 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2882 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p117 G) → (p305 G) → (¬p306 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2883 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p306 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2884 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p117 G) → (p342 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2885 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p117 G) → (p306 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2886 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2887 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p118 G) → (p241 G) → (¬p243 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2888 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p243 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2889 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p349 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2890 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p118 G) → (p243 G) → (¬p245 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2891 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p245 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2892 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p350 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2894 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p247 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2895 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p351 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2896 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p118 G) → (p247 G) → (¬p249 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2897 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p249 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2898 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p352 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2901 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p118 G) → (p353 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2904 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (¬p253 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2905 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p253 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2906 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p349 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2907 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (p253 G) → (¬p255 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p255 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2909 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p350 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (p255 G) → (¬p257 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2911 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p257 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p351 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (p257 G) → (¬p259 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2914 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p259 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2915 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p352 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2916 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (p259 G) → (¬p261 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2917 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p119 G) → (p261 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2919 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p119 G) → (p261 G) → (¬p263 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2923 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2924 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p120 G) → (¬p265 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2925 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p265 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2926 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p350 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2927 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p120 G) → (p265 G) → (¬p267 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2928 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p267 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2929 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p351 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2930 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p120 G) → (p267 G) → (¬p269 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2931 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p269 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2932 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p352 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2933 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p120 G) → (p269 G) → (¬p271 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p271 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2935 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p353 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

end Green28R16.Case05x07K17

