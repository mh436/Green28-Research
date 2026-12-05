import Case04x07K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h2901 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p113 G) → (p230 G) → (¬p231 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2902 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p231 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2903 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p309 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2904 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p113 G) → (p231 G) → (¬p232 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2905 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p232 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2906 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p310 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2907 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p113 G) → (p232 G) → (¬p233 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p233 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2909 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p311 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p113 G) → (p233 G) → (¬p234 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2911 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p234 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p312 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2913 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p113 G) → (p234 G) → (¬p235 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2914 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p113 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2915 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2918 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p313 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2920 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p219 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2921 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p314 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2923 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p221 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2924 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p315 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2925 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p114 G) → (p221 G) → (¬p223 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2926 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p223 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2927 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p316 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2929 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p225 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2930 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p317 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2931 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p114 G) → (p225 G) → (¬p227 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2932 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p227 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2933 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p318 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2935 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p114 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2938 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p313 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2940 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p230 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2941 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p314 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2942 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p230 G) → (¬p231 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p231 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2944 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p315 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2945 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p231 G) → (¬p232 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2946 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p232 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2947 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p316 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2948 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p232 G) → (¬p233 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2949 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p233 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2950 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p317 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2951 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p233 G) → (¬p234 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2952 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p234 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2953 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p318 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2954 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p234 G) → (¬p235 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2955 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p235 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2956 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p115 G) → (p319 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2957 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p115 G) → (p235 G) → (p319 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2958 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2961 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p320 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2964 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p321 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2967 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p322 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2970 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p323 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2973 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p324 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2976 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p325 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2977 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p116 G) → (p235 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2978 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p116 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2979 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (¬p243 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2982 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p243 G) → (¬p244 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2985 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p244 G) → (¬p245 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2988 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p245 G) → (¬p246 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2991 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p246 G) → (¬p247 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2994 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p247 G) → (¬p248 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2997 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p248 G) → (¬p249 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3000 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p117 G) → (p249 G) → (p291 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3002 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (¬p250 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3005 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p250 G) → (¬p251 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3008 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p251 G) → (¬p252 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3011 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p252 G) → (¬p253 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3014 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p253 G) → (¬p254 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3017 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p254 G) → (¬p255 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3020 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p118 G) → (p255 G) → (¬p256 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3024 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (¬p257 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3027 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (p257 G) → (¬p258 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3030 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (p258 G) → (¬p259 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3033 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (p259 G) → (¬p260 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3036 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (p260 G) → (¬p261 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3039 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p119 G) → (p261 G) → (¬p262 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3051 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p120 G) → (p265 G) → (¬p266 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3054 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p120 G) → (p266 G) → (¬p267 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3057 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p120 G) → (p267 G) → (¬p268 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3098 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p292 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3099 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p250 G) → (¬p251 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3100 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p251 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3101 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p293 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3102 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p251 G) → (¬p252 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3103 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p252 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3104 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p294 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3105 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p252 G) → (¬p253 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3106 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p253 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3107 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p295 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3108 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p253 G) → (¬p254 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3109 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p254 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3110 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p296 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3111 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p254 G) → (¬p255 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3112 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p255 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3113 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p297 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3114 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p255 G) → (¬p256 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3115 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p256 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3116 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p123 G) → (p298 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3117 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p123 G) → (p256 G) → (p298 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3120 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p257 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3122 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p257 G) → (¬p258 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3123 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p258 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3124 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p294 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3125 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p258 G) → (¬p259 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3126 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p259 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3127 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p295 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3128 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p259 G) → (¬p260 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3129 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p260 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3130 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p296 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3131 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p260 G) → (¬p261 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3132 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p261 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3133 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p297 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3134 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p261 G) → (¬p262 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3135 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p262 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3136 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p298 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3137 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p124 G) → (p262 G) → (¬p263 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3138 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p124 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3139 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (¬p292 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3140 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3142 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p264 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3144 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p125 G) → (p264 G) → (¬p265 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3145 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p265 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3146 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p295 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3147 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p125 G) → (p265 G) → (¬p266 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3148 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p266 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3149 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p296 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3150 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p125 G) → (p266 G) → (¬p267 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3151 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p267 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3152 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p297 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3153 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p125 G) → (p267 G) → (¬p268 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3154 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p268 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3155 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p298 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3156 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p125 G) → (p268 G) → (¬p269 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3157 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3158 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p125 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3161 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3163 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p271 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3166 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p272 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3169 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p273 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3171 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p126 G) → (p273 G) → (¬p274 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3172 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p274 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3175 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3176 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3177 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p126 G) → (p277 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3180 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3181 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3183 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p278 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3186 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p279 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3189 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p280 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3191 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p127 G) → (p280 G) → (¬p281 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3192 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p281 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3193 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3194 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3195 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p127 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3198 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p299 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3199 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p257 G) → (¬p258 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3200 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p258 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3201 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p300 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3202 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p258 G) → (¬p259 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3203 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p259 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3204 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p301 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3205 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p259 G) → (¬p260 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3206 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p260 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3207 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p302 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3208 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p260 G) → (¬p261 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3209 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p261 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3210 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p303 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3211 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p261 G) → (¬p262 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3212 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p262 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3213 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p304 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3214 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p262 G) → (¬p263 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3215 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p263 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3216 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p128 G) → (p305 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3217 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p128 G) → (p263 G) → (p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3218 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3220 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p264 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3221 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p300 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3222 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p264 G) → (¬p265 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3223 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p265 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3224 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p301 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3225 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p265 G) → (¬p266 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3226 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p266 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3227 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p302 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3228 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p266 G) → (¬p267 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3229 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p267 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3230 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p303 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3231 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p267 G) → (¬p268 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3232 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p268 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3233 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p304 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3234 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p268 G) → (¬p269 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3235 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p269 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3236 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p305 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3237 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p129 G) → (p269 G) → (¬p270 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3238 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p129 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3242 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p271 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3245 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p272 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3248 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p273 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3251 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p274 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3252 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p304 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3253 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p130 G) → (p274 G) → (¬p275 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3254 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p275 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3255 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p305 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3256 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p130 G) → (p275 G) → (¬p276 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3257 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3258 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p130 G) → (p277 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3261 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (¬p301 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3263 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p278 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3266 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p279 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3269 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p280 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3272 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p281 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3274 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p131 G) → (p281 G) → (¬p282 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3275 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3276 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3277 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p131 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3280 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p306 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3282 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p265 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3283 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p307 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3284 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p265 G) → (¬p266 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3285 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p266 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3286 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p308 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3287 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p266 G) → (¬p267 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3288 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p267 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3289 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p309 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3290 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p267 G) → (¬p268 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3291 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p268 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3292 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p310 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3293 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p268 G) → (¬p269 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3294 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p269 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3295 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p311 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3296 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p269 G) → (¬p270 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3297 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p270 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3298 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p132 G) → (p312 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3299 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p132 G) → (p270 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3302 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p133 G) → (p271 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3305 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p133 G) → (p272 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3306 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p133 G) → (p308 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3308 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p133 G) → (p273 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3309 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p133 G) → (p309 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case04x07K17

