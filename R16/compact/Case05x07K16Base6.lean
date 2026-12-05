import Case05x07K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h2646 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p129 G) → (p264 G) → (¬p266 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2647 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p266 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2648 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p341 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2649 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p129 G) → (p266 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2650 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p129 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2651 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (¬p268 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2652 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p268 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2654 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (p268 G) → (¬p270 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2655 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p270 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2656 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p339 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2657 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (p270 G) → (¬p272 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p272 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2659 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p340 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2660 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (p272 G) → (¬p274 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2661 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p274 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2662 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p341 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2663 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (p274 G) → (¬p276 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2664 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p276 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2665 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p130 G) → (p342 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2666 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p130 G) → (p276 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2669 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p278 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2671 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p131 G) → (p278 G) → (¬p280 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2672 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p280 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p340 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2674 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p131 G) → (p280 G) → (¬p282 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2675 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p282 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2676 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p341 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2677 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p131 G) → (p282 G) → (¬p284 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2678 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p284 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2679 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p342 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2680 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p131 G) → (p284 G) → (¬p286 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2681 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p131 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2685 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p132 G) → (p288 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2687 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p132 G) → (p288 G) → (¬p289 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2688 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p132 G) → (p289 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2690 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p132 G) → (p289 G) → (¬p290 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2691 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p132 G) → (p290 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2693 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p132 G) → (p290 G) → (¬p291 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2694 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p132 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2695 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p132 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2696 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2697 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p133 G) → (p268 G) → (¬p270 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2699 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p343 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2700 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p133 G) → (p270 G) → (¬p272 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2701 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p272 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p344 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2703 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p133 G) → (p272 G) → (¬p274 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2704 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p274 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2705 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p345 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2706 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p133 G) → (p274 G) → (¬p276 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2707 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p276 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2708 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p346 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2709 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p133 G) → (p276 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2710 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p133 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2712 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p278 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2715 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p280 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2716 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p344 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2717 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p134 G) → (p280 G) → (¬p282 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2718 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p282 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2719 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p345 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2720 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p134 G) → (p282 G) → (¬p284 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2721 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p284 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2722 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p346 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2723 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p134 G) → (p284 G) → (¬p286 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2724 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p286 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2725 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p134 G) → (p347 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2726 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p134 G) → (p286 G) → (p347 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2731 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p135 G) → (p288 G) → (¬p289 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2732 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p135 G) → (p289 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2734 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p135 G) → (p289 G) → (¬p290 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2735 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p135 G) → (p290 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2737 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p135 G) → (p290 G) → (¬p291 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2738 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p135 G) → (p291 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2739 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p135 G) → (p347 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2740 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p135 G) → (p291 G) → (¬p292 G) → (p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2741 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p135 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p136 G) → (p280 G) → (¬p282 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2747 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p282 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2748 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p349 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2749 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p136 G) → (p282 G) → (¬p284 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2750 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p284 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2751 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p350 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2752 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p136 G) → (p284 G) → (¬p286 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2754 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p351 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2755 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p136 G) → (p286 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2756 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p136 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2763 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p137 G) → (p289 G) → (¬p290 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2764 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p137 G) → (p290 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2766 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p137 G) → (p290 G) → (¬p291 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2767 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p137 G) → (p291 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2768 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p137 G) → (p351 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2769 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p137 G) → (p291 G) → (¬p292 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2770 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p137 G) → (p292 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2771 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p137 G) → (p352 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2772 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p137 G) → (p292 G) → (p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2779 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p354 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2781 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p291 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2782 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p355 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2783 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p138 G) → (p291 G) → (¬p292 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p292 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2785 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p356 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2786 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p138 G) → (p292 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2787 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p138 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2790 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p139 G) → (p240 G) → (¬p242 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2793 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p139 G) → (p242 G) → (¬p244 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2803 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p140 G) → (p248 G) → (¬p250 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2806 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p140 G) → (p250 G) → (¬p252 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p140 G) → (p252 G) → (¬p254 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2812 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p140 G) → (p254 G) → (¬p256 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2815 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p140 G) → (p256 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2817 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (¬p258 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2820 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (p258 G) → (¬p260 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2823 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (p260 G) → (¬p262 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2826 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (p262 G) → (¬p264 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2829 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (p264 G) → (¬p266 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2832 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p141 G) → (p266 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2834 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p142 G) → (¬p268 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2837 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p142 G) → (p268 G) → (¬p270 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2840 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p142 G) → (p270 G) → (¬p272 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2843 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p142 G) → (p272 G) → (¬p274 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2846 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p142 G) → (p274 G) → (¬p276 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2850 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p143 G) → (¬p278 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2853 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p143 G) → (p278 G) → (¬p280 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2856 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p143 G) → (p280 G) → (¬p282 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2859 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p143 G) → (p282 G) → (¬p284 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p144 G) → (p288 G) → (¬p289 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2871 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p144 G) → (p289 G) → (¬p290 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2875 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2876 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2879 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (p368 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2882 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (p369 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2885 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (p370 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2887 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2888 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p145 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2892 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p368 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p146 G) → (p260 G) → (¬p262 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2895 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p369 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2896 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p146 G) → (p262 G) → (¬p264 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2897 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p264 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2898 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p370 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2899 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p146 G) → (p264 G) → (¬p266 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2900 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p266 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2901 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p371 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2902 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p146 G) → (p266 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2903 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p146 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2907 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p147 G) → (p268 G) → (¬p270 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p270 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2909 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p369 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p147 G) → (p270 G) → (¬p272 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2911 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p272 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p370 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p147 G) → (p272 G) → (¬p274 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2914 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p274 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2915 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p371 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2916 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p147 G) → (p274 G) → (¬p276 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2917 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p276 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2918 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p147 G) → (p372 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2919 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p147 G) → (p276 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2922 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p278 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2924 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p148 G) → (p278 G) → (¬p280 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2925 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p280 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2927 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p148 G) → (p280 G) → (¬p282 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2928 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p282 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2929 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p371 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2930 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p148 G) → (p282 G) → (¬p284 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2931 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p284 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2932 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p372 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2933 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p148 G) → (p284 G) → (¬p286 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2934 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p148 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2938 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p149 G) → (p288 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2941 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p149 G) → (p289 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2943 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p149 G) → (p289 G) → (¬p290 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2944 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p149 G) → (p290 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2946 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p149 G) → (p290 G) → (¬p291 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2947 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p149 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2948 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p149 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2950 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (¬p260 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2953 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (p373 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2956 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (p374 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2957 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p150 G) → (p264 G) → (¬p266 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2959 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (p375 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2960 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p150 G) → (p266 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2961 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (p376 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2962 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p150 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2966 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p151 G) → (p373 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2967 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p151 G) → (p270 G) → (¬p272 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p151 G) → (p374 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2970 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p151 G) → (p272 G) → (¬p274 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2972 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p151 G) → (p375 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2973 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p151 G) → (p274 G) → (¬p276 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2975 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p151 G) → (p376 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2976 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p151 G) → (p276 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2977 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p151 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2984 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p152 G) → (p280 G) → (¬p282 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2985 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p282 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2986 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p375 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2987 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p152 G) → (p282 G) → (¬p284 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2988 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p284 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2989 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p376 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2990 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p152 G) → (p284 G) → (¬p286 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2991 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p286 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2992 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p152 G) → (p377 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2993 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p152 G) → (p286 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3001 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p153 G) → (p289 G) → (¬p290 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p153 G) → (p290 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3004 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p153 G) → (p290 G) → (¬p291 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3005 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p153 G) → (p291 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3006 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p153 G) → (p377 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3007 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p153 G) → (p291 G) → (¬p292 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3008 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p153 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3010 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3013 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (p378 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3016 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (p379 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3019 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (p380 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3021 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3022 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p154 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3026 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p378 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3029 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p379 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3030 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p155 G) → (p282 G) → (¬p284 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3031 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p284 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3032 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p380 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3033 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p155 G) → (p284 G) → (¬p286 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3034 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p286 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3035 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p381 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3036 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p155 G) → (p286 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3037 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p155 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3040 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p378 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3043 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p379 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3045 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p290 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3046 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p380 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3047 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p156 G) → (p290 G) → (¬p291 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3048 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p291 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3049 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p381 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3050 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p156 G) → (p291 G) → (¬p292 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3051 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p292 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3052 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p156 G) → (p382 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3053 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p156 G) → (p292 G) → (p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3058 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p157 G) → (p383 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3061 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p157 G) → (p384 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3064 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p157 G) → (p385 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

end Green28R16.Case05x07K16

