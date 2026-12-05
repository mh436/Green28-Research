import Case05x05K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h2811 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p282 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2812 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p218 G) → (¬p219 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2813 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p219 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2814 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p283 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2815 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p219 G) → (¬p220 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2816 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p220 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2817 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p284 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2818 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p220 G) → (¬p221 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2819 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p221 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2820 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p285 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2821 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p221 G) → (¬p222 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2822 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p222 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2823 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p96 G) → (p286 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2824 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p96 G) → (p222 G) → (p286 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2827 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p223 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2828 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p280 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2830 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p224 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2831 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p281 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p225 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p282 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2835 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p97 G) → (p225 G) → (¬p226 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2836 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p226 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2837 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p283 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2838 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p97 G) → (p226 G) → (¬p227 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2839 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p227 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2840 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p284 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2841 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p97 G) → (p227 G) → (¬p228 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2842 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p228 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2843 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p285 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2844 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p97 G) → (p228 G) → (¬p229 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2845 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p229 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2846 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p286 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2847 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p97 G) → (p229 G) → (¬p230 G) → (p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2848 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p97 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2849 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2852 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p287 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2854 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p217 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2855 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p288 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2857 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p218 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2858 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p289 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2859 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p98 G) → (p218 G) → (¬p219 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2860 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p219 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2861 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p290 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2862 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p98 G) → (p219 G) → (¬p220 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2863 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p220 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2864 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p291 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2865 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p98 G) → (p220 G) → (¬p221 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2866 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p221 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2867 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p292 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2868 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p98 G) → (p221 G) → (¬p222 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2869 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p222 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2870 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p293 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2871 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p98 G) → (p222 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2872 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p98 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2875 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p287 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2877 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p224 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2878 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p288 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2879 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p224 G) → (¬p225 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2880 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p225 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2881 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p289 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2882 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p225 G) → (¬p226 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2883 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p226 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2884 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p290 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2885 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p226 G) → (¬p227 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2886 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p227 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2887 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p291 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2888 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p227 G) → (¬p228 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2889 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p228 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2890 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p292 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2891 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p228 G) → (¬p229 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2892 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p229 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2893 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p293 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2894 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p229 G) → (¬p230 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2895 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p230 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2896 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p99 G) → (p294 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2897 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p99 G) → (p230 G) → (p294 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2901 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p295 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2904 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p296 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2906 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p226 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2907 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p297 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2909 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p227 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2910 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p298 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2912 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p228 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2913 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p299 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2914 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p100 G) → (p228 G) → (¬p229 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2915 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p229 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2916 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p300 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2918 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p230 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2919 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p301 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2920 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p100 G) → (p230 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2921 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p100 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2922 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (¬p239 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2925 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p239 G) → (¬p240 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2928 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p240 G) → (¬p241 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2931 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p241 G) → (¬p242 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p242 G) → (¬p243 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2937 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p243 G) → (¬p244 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2940 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p244 G) → (¬p245 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p245 G) → (¬p246 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2946 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p101 G) → (p246 G) → (p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2951 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p247 G) → (¬p248 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2954 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p248 G) → (¬p249 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2960 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p250 G) → (¬p251 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2963 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p251 G) → (¬p252 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2966 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p252 G) → (¬p253 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p102 G) → (p253 G) → (¬p254 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2985 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p103 G) → (p258 G) → (¬p259 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2988 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p103 G) → (p259 G) → (¬p260 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2991 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p103 G) → (p260 G) → (¬p261 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3017 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p247 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3018 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p279 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3019 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p247 G) → (¬p248 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3020 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p248 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3021 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p280 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3022 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p248 G) → (¬p249 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3023 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p249 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3024 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p281 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3025 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p249 G) → (¬p250 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3026 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p250 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3027 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p282 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3028 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p250 G) → (¬p251 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3029 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p251 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3030 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p283 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3031 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p251 G) → (¬p252 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3032 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p252 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3033 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p284 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3034 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p252 G) → (¬p253 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3035 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p253 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3036 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p285 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3037 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p253 G) → (¬p254 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3038 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p254 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3039 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p105 G) → (p286 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3040 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p105 G) → (p254 G) → (p286 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3041 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3043 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p255 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3045 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p255 G) → (¬p256 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3046 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p256 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3047 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p281 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3048 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p256 G) → (¬p257 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3049 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p257 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3050 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p282 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3051 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p257 G) → (¬p258 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3052 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p258 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3053 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p283 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3054 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p258 G) → (¬p259 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3055 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p259 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p284 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3057 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p259 G) → (¬p260 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3058 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p260 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3059 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p285 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3060 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p260 G) → (¬p261 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3061 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p261 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3062 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p286 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3063 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p106 G) → (p261 G) → (¬p262 G) → (p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3064 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p106 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3068 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p263 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3071 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p264 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3074 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p265 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3077 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p266 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3080 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p267 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3083 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p268 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3086 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3087 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p107 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3090 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p287 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3092 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p256 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p288 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3094 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p256 G) → (¬p257 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p257 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p289 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3097 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p257 G) → (¬p258 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p258 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p290 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p258 G) → (¬p259 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3101 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p259 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3102 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p291 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3103 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p259 G) → (¬p260 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3104 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p260 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3105 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p292 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3106 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p260 G) → (¬p261 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3107 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p261 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3108 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p293 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3109 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p261 G) → (¬p262 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3110 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p262 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3111 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p108 G) → (p294 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3112 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p108 G) → (p262 G) → (p294 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3115 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p263 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3118 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p264 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3121 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p265 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3124 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p266 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3125 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p291 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3127 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p267 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3128 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p292 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3130 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p268 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3131 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p293 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3133 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p269 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3134 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p294 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3135 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p109 G) → (p269 G) → (¬p270 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3136 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p109 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3139 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p295 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3141 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p264 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3142 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p296 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3144 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p265 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3145 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p297 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3147 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p266 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3148 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p298 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3150 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p267 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3151 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p299 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3153 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p268 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3154 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p300 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3156 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p269 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3157 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p301 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3159 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p270 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h3160 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p110 G) → (p302 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h3161 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p110 G) → (p270 G) → (p302 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h3162 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3163 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3164 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h3165 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3166 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3167 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3168 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3169 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3170 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3172 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3173 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3174 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3175 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3176 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3177 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3178 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3179 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3180 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3181 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3182 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3183 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3184 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3185 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3186 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h3187 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3188 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case05x05K17

