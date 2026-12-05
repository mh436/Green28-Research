import Case05x06K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h2703 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p305 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2704 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p241 G) → (¬p242 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2705 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p242 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2706 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p306 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2707 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p242 G) → (¬p243 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2708 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p243 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2709 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p307 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2710 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p243 G) → (¬p244 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2711 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p244 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2712 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p308 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2713 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p98 G) → (p244 G) → (¬p245 G) → (p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2714 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p98 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2718 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p309 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2719 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p227 G) → (¬p229 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2720 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p229 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2721 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p310 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2722 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p229 G) → (¬p231 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2723 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p231 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2724 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p311 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2725 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p231 G) → (¬p233 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2726 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p233 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2727 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p312 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2728 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p233 G) → (¬p235 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2729 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p235 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2730 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p313 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2731 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p235 G) → (¬p237 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2732 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p237 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2733 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p314 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2734 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p99 G) → (p237 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2735 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p99 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2740 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p240 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2741 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p310 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2742 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p240 G) → (¬p241 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2743 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p241 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2744 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p311 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2745 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p241 G) → (¬p242 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2746 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p242 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2747 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p312 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2748 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p242 G) → (¬p243 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2749 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p243 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2750 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p313 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2751 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p243 G) → (¬p244 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2752 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p244 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2753 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p314 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2754 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p244 G) → (¬p245 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2755 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p245 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2756 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p100 G) → (p315 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2757 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p100 G) → (p245 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2761 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p316 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p241 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2764 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p317 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p242 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2767 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p318 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2768 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p101 G) → (p242 G) → (¬p243 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2769 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p243 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2770 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p319 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2771 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p101 G) → (p243 G) → (¬p244 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2772 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p244 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2773 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p320 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2774 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p101 G) → (p244 G) → (¬p245 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2775 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p245 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2776 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p321 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2777 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p101 G) → (p245 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2778 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p101 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2781 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p102 G) → (p185 G) → (¬p187 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2784 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p102 G) → (p187 G) → (¬p189 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2787 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p102 G) → (p189 G) → (¬p191 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2790 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p102 G) → (p191 G) → (¬p193 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2800 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p197 G) → (¬p199 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2803 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p199 G) → (¬p201 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2806 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p201 G) → (¬p203 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p203 G) → (¬p205 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2812 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p205 G) → (¬p207 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2815 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p103 G) → (p207 G) → (¬p209 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2820 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (¬p211 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2823 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p211 G) → (¬p213 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2826 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p213 G) → (¬p215 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2829 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p215 G) → (¬p217 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2832 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p217 G) → (¬p219 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2835 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p219 G) → (¬p221 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2838 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p221 G) → (¬p223 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2841 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p104 G) → (p223 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2846 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p225 G) → (¬p227 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2849 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p227 G) → (¬p229 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2852 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p229 G) → (¬p231 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2855 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p231 G) → (¬p233 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2858 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p233 G) → (¬p235 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2861 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p105 G) → (p235 G) → (¬p237 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p106 G) → (p239 G) → (¬p240 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2871 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p106 G) → (p240 G) → (¬p241 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2874 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p106 G) → (p241 G) → (¬p242 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2877 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p106 G) → (p242 G) → (¬p243 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2880 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p106 G) → (p243 G) → (¬p244 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2883 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2884 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2887 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p337 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2888 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p107 G) → (p201 G) → (¬p203 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2889 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p203 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2890 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p338 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2891 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p107 G) → (p203 G) → (¬p205 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2892 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p205 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2893 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p339 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2894 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p107 G) → (p205 G) → (¬p207 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2896 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p340 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2897 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p107 G) → (p207 G) → (¬p209 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2899 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p341 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2901 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2902 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p107 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2903 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2906 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p337 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2907 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p213 G) → (¬p215 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p215 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2909 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p338 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p215 G) → (¬p217 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2911 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p217 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p339 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p217 G) → (¬p219 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2914 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p219 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2915 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p340 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2916 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p219 G) → (¬p221 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2917 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p221 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2918 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p341 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2919 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p221 G) → (¬p223 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2920 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p223 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2921 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p342 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2922 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p108 G) → (p223 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2923 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p108 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2925 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p225 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2926 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p337 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2927 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p225 G) → (¬p227 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2928 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p227 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2929 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p338 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2930 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p227 G) → (¬p229 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2931 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p229 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2932 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p339 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2933 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p229 G) → (¬p231 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p231 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2935 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p340 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2936 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p231 G) → (¬p233 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2937 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p233 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2938 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p341 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2939 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p233 G) → (¬p235 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2940 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p235 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2941 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p342 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2942 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p235 G) → (¬p237 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p237 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2944 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p109 G) → (p343 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2945 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p109 G) → (p237 G) → (p343 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2950 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p239 G) → (¬p240 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2953 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p240 G) → (¬p241 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2956 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p241 G) → (¬p242 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2959 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p242 G) → (¬p243 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2961 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p110 G) → (p342 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2962 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p243 G) → (¬p244 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2964 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p110 G) → (p343 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2965 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p110 G) → (p244 G) → (¬p245 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2968 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (¬p213 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2971 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p344 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2974 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p345 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2975 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p111 G) → (p217 G) → (¬p219 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2976 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p219 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2977 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p346 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2978 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p111 G) → (p219 G) → (¬p221 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2979 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p221 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2980 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p347 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2982 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p223 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2983 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p348 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2984 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p111 G) → (p223 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2985 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p349 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2986 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p111 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2987 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2990 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p344 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2992 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p229 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2993 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p345 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2995 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p231 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2996 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p346 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2997 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p112 G) → (p231 G) → (¬p233 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2998 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p233 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2999 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p347 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3000 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p112 G) → (p233 G) → (¬p235 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3001 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p235 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3002 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p348 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3003 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p112 G) → (p235 G) → (¬p237 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3004 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p237 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3005 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p349 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3006 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p112 G) → (p237 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3007 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p112 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3010 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p344 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3012 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p240 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3014 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p240 G) → (¬p241 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3015 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p241 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3016 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p346 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3017 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p241 G) → (¬p242 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3018 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p242 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3019 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p347 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3020 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p242 G) → (¬p243 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3021 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p243 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3022 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p348 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3023 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p243 G) → (¬p244 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3024 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p244 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3025 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p349 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3026 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p244 G) → (¬p245 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3027 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p245 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3028 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p113 G) → (p350 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3029 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p113 G) → (p245 G) → (p350 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3031 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (¬p227 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3034 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p351 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3036 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p231 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3037 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p352 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p114 G) → (p231 G) → (¬p233 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3039 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p233 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3040 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p353 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3041 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p114 G) → (p233 G) → (¬p235 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3042 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p235 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3043 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p354 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3046 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p355 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3047 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p114 G) → (p237 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3048 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3049 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p114 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3053 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p351 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3055 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p241 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p352 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3057 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p115 G) → (p241 G) → (¬p242 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3058 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p242 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3059 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p353 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3060 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p115 G) → (p242 G) → (¬p243 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3061 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p243 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3062 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p354 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3063 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p115 G) → (p243 G) → (¬p244 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3064 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p244 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3065 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p355 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3066 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p115 G) → (p244 G) → (¬p245 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3067 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p245 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3068 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p356 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3069 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p115 G) → (p245 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3070 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p115 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3072 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3075 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p358 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3077 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p242 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3078 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p359 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case05x06K17

