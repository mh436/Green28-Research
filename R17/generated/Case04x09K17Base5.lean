import Case04x09K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h2721 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p332 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2722 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p137 G) → (p269 G) → (¬p271 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2723 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p271 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2724 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p333 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2725 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p137 G) → (p271 G) → (¬p273 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2727 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p334 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2731 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p138 G) → (p275 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2732 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p138 G) → (p331 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2733 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p138 G) → (p275 G) → (¬p277 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2734 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p138 G) → (p277 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2735 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p138 G) → (p332 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2736 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p138 G) → (p277 G) → (¬p279 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2737 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p138 G) → (p279 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2739 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p138 G) → (p279 G) → (¬p281 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2744 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2745 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2747 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (p285 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2750 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (p287 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2752 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p139 G) → (p287 G) → (¬p289 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2753 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (p289 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p139 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2760 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p140 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2762 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p140 G) → (p295 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p140 G) → (p297 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2768 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p140 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2776 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p141 G) → (p305 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p141 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2780 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p141 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2789 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p142 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2797 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p143 G) → (p275 G) → (¬p277 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2798 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p143 G) → (p277 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p143 G) → (p336 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2800 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p143 G) → (p277 G) → (¬p279 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2802 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p143 G) → (p337 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2803 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p143 G) → (p279 G) → (¬p281 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2805 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p143 G) → (p338 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2806 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p143 G) → (p281 G) → (¬p283 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p143 G) → (p283 G) → (p339 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2811 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p144 G) → (¬p285 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2813 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p144 G) → (p336 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2814 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p144 G) → (p285 G) → (¬p287 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2815 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p144 G) → (p287 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2816 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p144 G) → (p337 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2817 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p144 G) → (p287 G) → (¬p289 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2818 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p144 G) → (p289 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2820 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p144 G) → (p289 G) → (¬p291 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2821 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p144 G) → (p291 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2823 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p144 G) → (p291 G) → (¬p293 G) → (p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2828 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p145 G) → (p295 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2830 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p145 G) → (p295 G) → (¬p297 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2831 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p145 G) → (p297 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2833 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p145 G) → (p297 G) → (¬p299 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2834 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p145 G) → (p299 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2836 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p145 G) → (p299 G) → (¬p301 G) → (p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2837 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p145 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2841 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p146 G) → (¬p337 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2843 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p146 G) → (p305 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2846 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p146 G) → (p307 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2848 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p146 G) → (p307 G) → (¬p309 G) → (p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2849 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p146 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2855 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p147 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=1) (j:=8) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2860 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p147 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2861 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p147 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2862 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p147 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2864 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (¬p285 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2867 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (p285 G) → (¬p287 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2868 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p287 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2869 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p341 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2870 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (p287 G) → (¬p289 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2871 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p289 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2872 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p342 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2873 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (p289 G) → (¬p291 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2874 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p291 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2875 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p343 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (p291 G) → (¬p293 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2877 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p293 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2878 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p148 G) → (p344 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2879 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p148 G) → (p293 G) → (p344 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2884 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p149 G) → (p295 G) → (¬p297 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2885 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p297 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2887 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p149 G) → (p297 G) → (¬p299 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2888 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p299 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2889 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p343 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2890 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p149 G) → (p299 G) → (¬p301 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2891 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p301 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2892 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p344 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2893 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p149 G) → (p301 G) → (¬p303 G) → (p344 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2894 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p149 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2898 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p150 G) → (p305 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2900 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p150 G) → (p305 G) → (¬p307 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2901 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p150 G) → (p307 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2903 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p150 G) → (p307 G) → (¬p309 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2904 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p150 G) → (p309 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2906 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p150 G) → (p309 G) → (¬p311 G) → (p344 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2907 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p150 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2908 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p150 G) → (p313 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2911 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=1) (j:=8) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2913 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (p315 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2916 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (p316 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2919 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2920 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2921 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p151 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2928 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p152 G) → (p297 G) → (¬p299 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2930 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p152 G) → (p347 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2931 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p152 G) → (p299 G) → (¬p301 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2932 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p152 G) → (p301 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2933 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p152 G) → (p348 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2934 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p152 G) → (p301 G) → (¬p303 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2935 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p152 G) → (p303 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2936 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p152 G) → (p349 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2937 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p152 G) → (p303 G) → (p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2942 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p153 G) → (p305 G) → (¬p307 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p307 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2944 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p347 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2945 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p153 G) → (p307 G) → (¬p309 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2946 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p309 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2947 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p348 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2948 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p153 G) → (p309 G) → (¬p311 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2949 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p311 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2950 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p349 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2951 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p153 G) → (p311 G) → (¬p313 G) → (p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2952 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p153 G) → (p313 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2959 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p154 G) → (p316 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2962 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p154 G) → (p317 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2964 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p154 G) → (p317 G) → (¬p318 G) → (p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2965 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p154 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2966 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p154 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2975 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p155 G) → (p352 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2976 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p155 G) → (p309 G) → (¬p311 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2977 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p155 G) → (p311 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2978 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p155 G) → (p353 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2979 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p155 G) → (p311 G) → (¬p313 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2980 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p155 G) → (p313 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2981 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p155 G) → (p354 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2982 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p155 G) → (p313 G) → (p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2988 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p156 G) → (p316 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2991 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p156 G) → (p317 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2993 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p156 G) → (p317 G) → (¬p318 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2994 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p156 G) → (p318 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2995 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p156 G) → (p354 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2996 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p156 G) → (p318 G) → (¬p319 G) → (p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2997 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p156 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3008 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p157 G) → (p318 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3009 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p157 G) → (p358 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3010 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p157 G) → (p318 G) → (¬p319 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3011 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p157 G) → (p319 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3012 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p157 G) → (p359 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3013 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p157 G) → (p319 G) → (p359 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3015 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p158 G) → (p245 G) → (¬p247 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3018 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p158 G) → (p247 G) → (¬p249 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3029 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p159 G) → (¬p255 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3032 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p159 G) → (p255 G) → (¬p257 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3035 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p159 G) → (p257 G) → (¬p259 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3038 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p159 G) → (p259 G) → (¬p261 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3041 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p159 G) → (p261 G) → (¬p263 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3046 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p160 G) → (¬p265 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3049 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p160 G) → (p265 G) → (¬p267 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3052 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p160 G) → (p267 G) → (¬p269 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3055 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p160 G) → (p269 G) → (¬p271 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3062 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p161 G) → (¬p275 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3065 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p161 G) → (p275 G) → (¬p277 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3068 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p161 G) → (p277 G) → (¬p279 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3077 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p162 G) → (¬p285 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3080 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p162 G) → (p285 G) → (¬p287 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3091 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p163 G) → (¬p295 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3122 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p166 G) → (p255 G) → (¬p257 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3124 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p166 G) → (p370 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3125 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p166 G) → (p257 G) → (¬p259 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3126 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p166 G) → (p259 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3127 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p166 G) → (p371 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3128 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p166 G) → (p259 G) → (¬p261 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3130 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p166 G) → (p372 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3131 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p166 G) → (p261 G) → (¬p263 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3133 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p166 G) → (p373 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3138 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p370 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3139 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p167 G) → (p265 G) → (¬p267 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3140 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p267 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3141 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p371 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3142 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p167 G) → (p267 G) → (¬p269 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3143 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p269 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3144 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p372 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3145 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p167 G) → (p269 G) → (¬p271 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3146 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p271 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3147 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p167 G) → (p373 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3148 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p167 G) → (p271 G) → (¬p273 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3154 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p275 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3155 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p371 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3156 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p168 G) → (p275 G) → (¬p277 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3157 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p277 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3158 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p372 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3159 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p168 G) → (p277 G) → (¬p279 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3160 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p279 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3161 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p373 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3162 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p168 G) → (p279 G) → (¬p281 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3163 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p168 G) → (p281 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3168 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p169 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3170 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p169 G) → (p285 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3172 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p169 G) → (p285 G) → (¬p287 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3173 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p169 G) → (p287 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3175 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p169 G) → (p287 G) → (¬p289 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3176 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p169 G) → (p289 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3185 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p170 G) → (p295 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3187 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p170 G) → (p295 G) → (¬p297 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3188 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p170 G) → (p297 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3191 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p170 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3197 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p171 G) → (¬p373 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3199 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p171 G) → (p305 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3202 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p171 G) → (p307 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3203 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p171 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3212 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p172 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3220 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p375 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3223 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p376 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3224 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p173 G) → (p269 G) → (¬p271 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3225 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p271 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3226 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p377 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3227 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p173 G) → (p271 G) → (¬p273 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3229 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p378 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3231 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p173 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3237 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p174 G) → (p376 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3238 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p174 G) → (p277 G) → (¬p279 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3240 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p174 G) → (p377 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3241 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p174 G) → (p279 G) → (¬p281 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3242 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p174 G) → (p281 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3243 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p174 G) → (p378 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3244 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p174 G) → (p281 G) → (¬p283 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3247 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p174 G) → (p283 G) → (p379 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3254 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p175 G) → (p377 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3255 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p175 G) → (p287 G) → (¬p289 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3256 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p175 G) → (p289 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3257 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p175 G) → (p378 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3258 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p175 G) → (p289 G) → (¬p291 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3259 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p175 G) → (p291 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3260 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p175 G) → (p379 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3261 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p175 G) → (p291 G) → (¬p293 G) → (p379 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3269 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p176 G) → (p297 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3271 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p176 G) → (p297 G) → (¬p299 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3272 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p176 G) → (p299 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3274 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p176 G) → (p299 G) → (¬p301 G) → (p379 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3281 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p177 G) → (p305 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3284 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p177 G) → (p307 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

end Green28R16.Case04x09K17

