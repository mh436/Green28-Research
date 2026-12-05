import Case05x06K16Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h2915 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p129 G) → (p260 G) → (¬p261 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2916 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p261 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2917 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p291 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2918 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p129 G) → (p261 G) → (¬p262 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2919 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p262 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2920 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p292 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2921 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p129 G) → (p262 G) → (¬p263 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2922 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p263 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2923 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p293 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2924 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p129 G) → (p263 G) → (p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2930 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p265 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2933 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p266 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2935 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p130 G) → (p266 G) → (¬p267 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2936 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p267 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2938 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p130 G) → (p267 G) → (¬p268 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2939 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p268 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2940 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p293 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2941 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p130 G) → (p268 G) → (¬p269 G) → (p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2942 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p130 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2948 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p295 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2950 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p266 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2951 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p296 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2952 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p131 G) → (p266 G) → (¬p267 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2953 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p267 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2954 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p297 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2955 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p131 G) → (p267 G) → (¬p268 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2956 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p268 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2957 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p298 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2958 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p131 G) → (p268 G) → (¬p269 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2959 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p269 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2960 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p131 G) → (p299 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2961 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p131 G) → (p269 G) → (p299 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2963 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p132 G) → (p240 G) → (¬p241 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2966 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p132 G) → (p241 G) → (¬p242 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p132 G) → (p242 G) → (¬p243 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2972 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p132 G) → (p243 G) → (¬p244 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2975 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p132 G) → (p244 G) → (¬p245 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2980 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (¬p246 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2983 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p246 G) → (¬p247 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2986 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p247 G) → (¬p248 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2989 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p248 G) → (¬p249 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2992 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p249 G) → (¬p250 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2995 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p250 G) → (¬p251 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2998 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p133 G) → (p251 G) → (p311 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3003 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p134 G) → (p252 G) → (¬p253 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3006 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p134 G) → (p253 G) → (¬p254 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3009 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p134 G) → (p254 G) → (¬p255 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3012 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p134 G) → (p255 G) → (¬p256 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3015 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p134 G) → (p256 G) → (¬p257 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3025 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p135 G) → (p259 G) → (¬p260 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3028 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p135 G) → (p260 G) → (¬p261 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3031 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p135 G) → (p261 G) → (¬p262 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3043 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p136 G) → (p265 G) → (¬p266 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3046 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p136 G) → (p266 G) → (¬p267 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3051 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p137 G) → (p246 G) → (¬p247 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3053 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p312 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3054 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p137 G) → (p247 G) → (¬p248 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3055 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p248 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p313 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3057 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p137 G) → (p248 G) → (¬p249 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3058 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p249 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3059 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p314 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3060 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p137 G) → (p249 G) → (¬p250 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3061 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p250 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3062 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p315 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3064 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p251 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3065 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p316 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3066 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p137 G) → (p251 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3067 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p137 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3070 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p312 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3072 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p253 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3073 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p313 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3074 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p138 G) → (p253 G) → (¬p254 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3075 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p254 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3076 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p314 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3077 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p138 G) → (p254 G) → (¬p255 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3078 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p255 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3079 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p315 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3080 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p138 G) → (p255 G) → (¬p256 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3081 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p256 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3082 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p316 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3083 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p138 G) → (p256 G) → (¬p257 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3084 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p257 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3085 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p138 G) → (p317 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3086 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p138 G) → (p257 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3090 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p313 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3092 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p259 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p314 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3094 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p139 G) → (p259 G) → (¬p260 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p260 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p315 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3097 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p139 G) → (p260 G) → (¬p261 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p261 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p316 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p139 G) → (p261 G) → (¬p262 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3101 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p262 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3102 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p317 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3103 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p139 G) → (p262 G) → (¬p263 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3104 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p139 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3111 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p265 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p315 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3114 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p266 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3115 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p316 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3117 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p267 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3118 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p317 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3119 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p140 G) → (p267 G) → (¬p268 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3120 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3121 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p140 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3122 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (¬p252 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3125 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p318 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3128 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p319 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3129 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p141 G) → (p254 G) → (¬p255 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3130 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p255 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3131 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p320 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3132 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p141 G) → (p255 G) → (¬p256 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3133 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p256 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3134 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p321 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3135 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p141 G) → (p256 G) → (¬p257 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3136 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p257 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3137 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p322 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3138 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p141 G) → (p257 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3139 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p141 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3142 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p318 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3145 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p319 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3147 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p260 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3148 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p320 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3150 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p261 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3151 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p321 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3152 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p142 G) → (p261 G) → (¬p262 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3153 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p262 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3154 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p322 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3155 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p142 G) → (p262 G) → (¬p263 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3156 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p263 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3157 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p142 G) → (p323 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3158 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p142 G) → (p263 G) → (p323 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3164 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p265 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3167 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p266 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3168 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p321 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3170 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p267 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3171 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p322 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3172 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p143 G) → (p267 G) → (¬p268 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3173 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p268 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3174 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p323 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3175 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p143 G) → (p268 G) → (¬p269 G) → (p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3176 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p143 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3180 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p324 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3183 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p325 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3185 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p261 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3186 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p326 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3187 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p144 G) → (p261 G) → (¬p262 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3188 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p262 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3189 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p327 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3190 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p144 G) → (p262 G) → (¬p263 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3191 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p263 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3192 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p328 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p144 G) → (p263 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3194 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p144 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3199 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p265 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3200 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p325 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3202 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p266 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3203 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p326 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3205 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p267 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3206 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p327 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3208 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p268 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3209 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p328 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3210 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p145 G) → (p268 G) → (¬p269 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3211 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p269 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3212 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p145 G) → (p329 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3213 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p145 G) → (p269 G) → (p329 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3217 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p330 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3220 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p331 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3222 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p267 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3223 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p332 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3225 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p268 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3226 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p333 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3228 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p269 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3229 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p334 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3230 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p146 G) → (p269 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3231 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p146 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3232 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (¬p276 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3235 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p276 G) → (¬p277 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3238 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p277 G) → (¬p278 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3241 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p278 G) → (¬p279 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3244 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p279 G) → (¬p280 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3247 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p280 G) → (¬p281 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3250 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p147 G) → (p281 G) → (p311 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3252 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (¬p282 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3255 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (p282 G) → (¬p283 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3258 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (p283 G) → (¬p284 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3261 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (p284 G) → (¬p285 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3264 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (p285 G) → (¬p286 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3267 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p148 G) → (p286 G) → (¬p287 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3274 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p149 G) → (p288 G) → (¬p289 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3277 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p149 G) → (p289 G) → (¬p290 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3280 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p149 G) → (p290 G) → (¬p291 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3283 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p149 G) → (p291 G) → (¬p292 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3295 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p150 G) → (p295 G) → (¬p296 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3319 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p312 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3320 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p282 G) → (¬p283 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3321 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p283 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3322 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p313 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3323 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p283 G) → (¬p284 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3324 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p284 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3325 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p314 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3326 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p284 G) → (¬p285 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3327 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p285 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3328 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p315 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3329 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p285 G) → (¬p286 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3330 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p286 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3331 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p316 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3332 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p286 G) → (¬p287 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3333 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p287 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3334 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p152 G) → (p317 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3335 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p152 G) → (p287 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3341 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p289 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3342 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p314 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3343 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p153 G) → (p289 G) → (¬p290 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3344 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p290 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3345 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p315 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3346 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p153 G) → (p290 G) → (¬p291 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3347 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p291 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3348 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p316 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3349 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p153 G) → (p291 G) → (¬p292 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3350 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p292 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3351 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p317 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3352 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p153 G) → (p292 G) → (¬p293 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3353 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p153 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3355 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3357 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p294 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3360 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p295 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3363 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p296 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3364 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p316 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3365 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p154 G) → (p296 G) → (¬p297 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3366 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p297 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3367 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p317 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3368 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p154 G) → (p297 G) → (¬p298 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3369 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3370 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p154 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3383 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p155 G) → (p302 G) → (¬p303 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3384 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p155 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x06K16

