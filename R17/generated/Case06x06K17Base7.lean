import Case06x06K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h2676 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p260 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2677 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p347 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2678 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p103 G) → (p260 G) → (¬p262 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2679 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p262 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2680 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p348 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p264 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2683 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p349 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2686 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p103 G) → (p350 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p104 G) → (¬p268 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2690 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p268 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2691 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p346 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2692 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p104 G) → (p268 G) → (¬p270 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2693 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p270 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2694 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p347 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2695 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p104 G) → (p270 G) → (¬p272 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2696 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p272 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2697 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p348 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2698 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p104 G) → (p272 G) → (¬p274 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2699 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p274 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2700 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p349 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2703 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p104 G) → (p350 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2708 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2709 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p105 G) → (¬p280 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2710 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p280 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2711 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p347 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2712 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p105 G) → (p280 G) → (¬p282 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2713 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p282 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2714 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p348 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2715 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p105 G) → (p282 G) → (¬p284 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2716 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p284 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2717 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p349 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2718 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p105 G) → (p284 G) → (¬p286 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2719 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p286 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2720 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p350 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2721 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p105 G) → (p286 G) → (¬p288 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2725 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p105 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2726 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2727 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2728 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p106 G) → (¬p292 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2729 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p292 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2730 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p348 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2731 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p106 G) → (p292 G) → (¬p294 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2732 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p294 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2733 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p349 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2734 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p106 G) → (p294 G) → (¬p296 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2735 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p296 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2738 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p298 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2741 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2742 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p106 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2743 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2744 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2745 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2747 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p304 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2749 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p107 G) → (p304 G) → (¬p305 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2750 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p305 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2753 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p306 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2757 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2758 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p107 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2759 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2760 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p108 G) → (p268 G) → (¬p270 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2761 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p270 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2762 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p352 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p108 G) → (p270 G) → (¬p272 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2764 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p272 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p353 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p108 G) → (p272 G) → (¬p274 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2767 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p274 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2768 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p354 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2769 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p108 G) → (p274 G) → (¬p276 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2770 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p276 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2771 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p355 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2772 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p108 G) → (p276 G) → (¬p278 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2774 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p108 G) → (p356 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2777 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (¬p280 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2778 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p280 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p352 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2780 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p280 G) → (¬p282 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2781 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p282 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2782 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p353 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2783 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p282 G) → (¬p284 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p284 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2785 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p354 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2786 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p284 G) → (¬p286 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2787 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p286 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2788 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p355 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2789 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p286 G) → (¬p288 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2790 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p288 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2791 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p356 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2792 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p288 G) → (¬p290 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2793 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p290 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2794 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p109 G) → (p357 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2795 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p109 G) → (p290 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2796 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2797 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (¬p292 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2798 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p292 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p353 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2800 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (p292 G) → (¬p294 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2801 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p294 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p354 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2803 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (p294 G) → (¬p296 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2804 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p296 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p355 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2806 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (p296 G) → (¬p298 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2807 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p298 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2808 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p356 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2809 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (p298 G) → (¬p300 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2810 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p300 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2811 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p357 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2812 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p110 G) → (p300 G) → (¬p302 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2813 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p110 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2814 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2815 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (¬p353 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2817 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p304 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2819 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p111 G) → (p304 G) → (¬p305 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2820 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p305 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2821 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p355 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2822 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p111 G) → (p305 G) → (¬p306 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2823 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p306 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2824 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p356 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2825 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p111 G) → (p306 G) → (¬p307 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2826 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p307 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2828 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p111 G) → (p307 G) → (¬p308 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2829 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2830 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p111 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2831 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2832 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p112 G) → (p280 G) → (¬p282 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2833 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p282 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p358 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2835 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p112 G) → (p282 G) → (¬p284 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2836 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p284 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2837 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p359 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2838 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p112 G) → (p284 G) → (¬p286 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2839 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p286 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2840 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p360 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2841 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p112 G) → (p286 G) → (¬p288 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2842 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p288 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2843 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p361 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2844 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p112 G) → (p288 G) → (¬p290 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2845 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p290 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2846 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p362 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2848 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p112 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2850 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p292 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2851 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p358 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2852 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p292 G) → (¬p294 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2853 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p294 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2854 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p359 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2855 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p294 G) → (¬p296 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2856 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p296 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2857 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p360 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2858 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p296 G) → (¬p298 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2859 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p298 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2860 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p361 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2861 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p298 G) → (¬p300 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2862 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p300 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2863 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p362 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2864 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p300 G) → (¬p302 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2865 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p302 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2866 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p113 G) → (p363 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2867 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p113 G) → (p302 G) → (p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2870 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p304 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2872 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p114 G) → (p304 G) → (¬p305 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2873 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p305 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2875 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p114 G) → (p305 G) → (¬p306 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2876 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p306 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2877 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p361 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2878 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p114 G) → (p306 G) → (¬p307 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2879 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p307 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2880 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p362 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2881 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p114 G) → (p307 G) → (¬p308 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p308 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2883 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p363 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2884 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p114 G) → (p308 G) → (¬p309 G) → (p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2885 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p114 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2886 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (¬p292 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2888 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p294 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2889 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p364 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2890 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p115 G) → (p294 G) → (¬p296 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2891 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p296 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2892 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p365 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p115 G) → (p296 G) → (¬p298 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2894 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p298 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2895 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p366 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2896 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p115 G) → (p298 G) → (¬p300 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2897 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p300 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2898 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p367 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2899 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p115 G) → (p300 G) → (¬p302 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2900 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p302 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2901 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p368 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2902 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p115 G) → (p302 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2903 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p115 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2907 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p304 G) → (¬p305 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p305 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2909 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p365 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p305 G) → (¬p306 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2911 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p306 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p366 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p306 G) → (¬p307 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2914 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p307 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2915 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p367 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2916 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p307 G) → (¬p308 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2917 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p308 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2918 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p368 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2919 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p308 G) → (¬p309 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2920 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p309 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2921 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p116 G) → (p369 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2922 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p116 G) → (p309 G) → (p369 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2925 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p305 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2926 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p370 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2929 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p371 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2930 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p117 G) → (p306 G) → (¬p307 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2931 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p307 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2932 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p372 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2933 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p117 G) → (p307 G) → (¬p308 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p308 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2935 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p373 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2936 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p117 G) → (p308 G) → (¬p309 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2937 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p309 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2938 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p374 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2939 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p117 G) → (p309 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2940 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p117 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2941 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2942 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2943 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p118 G) → (p258 G) → (¬p260 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2944 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p260 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2945 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p382 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2946 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p118 G) → (p260 G) → (¬p262 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2947 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p262 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p383 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2951 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p384 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2954 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p385 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2956 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p118 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2958 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2959 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p119 G) → (p268 G) → (¬p270 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2960 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p270 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2961 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p382 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2962 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p119 G) → (p270 G) → (¬p272 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2963 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p272 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2964 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p383 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

end Green28R16.Case06x06K17

