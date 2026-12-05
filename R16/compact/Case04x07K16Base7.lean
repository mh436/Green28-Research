import Case04x07K16Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h2699 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p236 G) → (¬p237 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2700 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p237 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2701 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p273 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2702 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p237 G) → (¬p238 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p238 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2704 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p274 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2705 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p238 G) → (¬p239 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2706 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p239 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2707 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p123 G) → (p275 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2708 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p123 G) → (p239 G) → (p275 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2711 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p240 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2713 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p124 G) → (p240 G) → (¬p241 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2714 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p241 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2715 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p272 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2716 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p124 G) → (p241 G) → (¬p242 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2717 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p242 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2718 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p273 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2719 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p124 G) → (p242 G) → (¬p243 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2720 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p243 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2721 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p274 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2722 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p124 G) → (p243 G) → (¬p244 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2723 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p244 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2724 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p275 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2725 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p124 G) → (p244 G) → (¬p245 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2726 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p124 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2728 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2730 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p246 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2733 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p247 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2734 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p273 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2735 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p125 G) → (p247 G) → (¬p248 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2736 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p248 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2737 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p274 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2738 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p125 G) → (p248 G) → (¬p249 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2739 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p249 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2740 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p275 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2741 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p125 G) → (p249 G) → (¬p250 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2742 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p250 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2743 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p125 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2746 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2748 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p252 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2751 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p253 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2754 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p254 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p126 G) → (p254 G) → (¬p255 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2757 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p255 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2758 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2759 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p126 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2762 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2763 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2765 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (p258 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2768 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (p259 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2771 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2772 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2773 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p127 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2777 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p276 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2778 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p240 G) → (¬p241 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2779 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p241 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2780 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p277 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2781 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p241 G) → (¬p242 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2782 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p242 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2783 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p278 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2784 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p242 G) → (¬p243 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2785 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p243 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2786 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p279 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2787 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p243 G) → (¬p244 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2788 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p244 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2789 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p280 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2790 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p244 G) → (¬p245 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2791 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p245 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2792 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p128 G) → (p281 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2793 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p128 G) → (p245 G) → (p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2799 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p247 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2800 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p278 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2801 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p129 G) → (p247 G) → (¬p248 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2802 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p248 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2803 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p279 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2804 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p129 G) → (p248 G) → (¬p249 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2805 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p249 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2806 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p280 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2807 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p129 G) → (p249 G) → (¬p250 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2808 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p250 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2809 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p281 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2810 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p129 G) → (p250 G) → (¬p251 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2811 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p129 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2815 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p252 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2818 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p253 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2821 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p254 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2823 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p130 G) → (p254 G) → (¬p255 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2824 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p255 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2825 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p281 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2827 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2828 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p130 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2833 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p258 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2836 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p259 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2839 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p260 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2842 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2843 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2844 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p131 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2849 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p247 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2850 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p283 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2851 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p132 G) → (p247 G) → (¬p248 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2852 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p248 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2853 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p284 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2854 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p132 G) → (p248 G) → (¬p249 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2855 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p249 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2856 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p285 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2857 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p132 G) → (p249 G) → (¬p250 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2858 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p250 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2859 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p286 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2860 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p132 G) → (p250 G) → (¬p251 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2861 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p251 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2862 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p132 G) → (p287 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2863 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p132 G) → (p251 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2869 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p253 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2872 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p254 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2873 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p285 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2875 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p255 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2876 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p286 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2877 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p133 G) → (p255 G) → (¬p256 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2878 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p256 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2879 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p287 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2880 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p133 G) → (p256 G) → (¬p257 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2881 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p133 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2888 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p134 G) → (p259 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2891 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p134 G) → (p260 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2894 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p134 G) → (p261 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2896 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p134 G) → (p261 G) → (¬p262 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2897 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p134 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2898 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p134 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2903 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p253 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2904 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p289 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2906 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p254 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2907 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p290 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2908 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p135 G) → (p254 G) → (¬p255 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2909 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p255 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2910 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p291 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2911 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p135 G) → (p255 G) → (¬p256 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2912 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p256 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2913 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p292 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2914 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p135 G) → (p256 G) → (¬p257 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2915 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p257 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2916 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p135 G) → (p293 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2917 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p135 G) → (p257 G) → (p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2920 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p258 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2923 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p259 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2924 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p290 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2926 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p260 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2927 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p291 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2929 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p261 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2930 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p292 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2932 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p262 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2933 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p293 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2934 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p136 G) → (p262 G) → (¬p263 G) → (p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2935 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p136 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2940 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p259 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2941 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p295 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2943 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p260 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2944 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p296 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2946 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p261 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2947 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p297 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2949 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p262 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2950 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p298 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2952 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p263 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2953 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p137 G) → (p299 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2954 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p137 G) → (p263 G) → (p299 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2955 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2957 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2958 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2959 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2960 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2961 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2962 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2963 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2964 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2965 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2966 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2967 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2968 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2969 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2970 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h2971 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2972 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2973 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h2975 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2977 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2978 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2980 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2982 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2983 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2984 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2986 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2987 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2988 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2989 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 3)) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2990 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2991 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2994 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2995 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h2997 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2998 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2999 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3002 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3003 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3004 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3005 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3006 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3007 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3008 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3009 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3010 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3011 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3012 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3013 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h3014 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 1 + G.y 6 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h3015 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3016 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3018 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3019 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3020 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3022 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3023 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3024 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3025 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3026 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h3027 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h3028 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3030 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3031 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3033 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3034 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3035 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3036 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3037 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3039 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3040 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h3041 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3042 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3043 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3044 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3045 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3046 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case04x07K16

