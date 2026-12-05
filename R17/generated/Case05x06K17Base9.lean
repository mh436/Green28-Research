import Case05x06K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h3080 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p243 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3081 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p360 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3082 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p116 G) → (p243 G) → (¬p244 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3084 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p361 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3087 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p362 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3088 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p116 G) → (p245 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3089 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3090 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p116 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3091 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (¬p253 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3092 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p253 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p288 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3094 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p253 G) → (¬p254 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p254 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p289 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3097 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p254 G) → (¬p255 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p255 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p290 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p255 G) → (¬p256 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3101 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p256 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3102 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p291 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3103 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p256 G) → (¬p257 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3104 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p257 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3105 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p292 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3106 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p257 G) → (¬p258 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3107 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p258 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3108 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p293 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3109 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p117 G) → (p258 G) → (¬p259 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3111 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p117 G) → (p294 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3113 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3114 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p118 G) → (¬p260 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3115 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p260 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3116 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p289 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3117 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p118 G) → (p260 G) → (¬p261 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3118 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p261 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p290 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3120 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p118 G) → (p261 G) → (¬p262 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3121 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p262 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3122 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p291 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3123 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p118 G) → (p262 G) → (¬p263 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p263 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3125 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p292 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3126 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p118 G) → (p263 G) → (¬p264 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3127 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p264 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3128 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p293 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3130 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p265 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3131 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p294 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3133 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p118 G) → (p266 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3134 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3135 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3137 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p267 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3138 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p290 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3139 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p119 G) → (p267 G) → (¬p268 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3140 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p268 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3141 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p291 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3142 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p119 G) → (p268 G) → (¬p269 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3143 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p269 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3144 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p292 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3145 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p119 G) → (p269 G) → (¬p270 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3146 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p270 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3147 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p293 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3148 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p119 G) → (p270 G) → (¬p271 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3149 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p271 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3152 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3153 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p119 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3154 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (¬p288 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3155 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3156 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3158 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p274 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3161 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p275 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3162 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p292 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3163 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p120 G) → (p275 G) → (¬p276 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3164 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p276 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3165 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p293 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3167 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p277 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3170 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p278 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3171 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3172 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p120 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3174 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3175 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3176 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (¬p291 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3178 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p281 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3181 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p282 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3184 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p283 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3187 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3188 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3189 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3190 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p121 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=0) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3191 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (¬p260 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3192 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p260 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3193 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p295 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3194 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p260 G) → (¬p261 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3195 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p261 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3196 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p296 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3197 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p261 G) → (¬p262 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3198 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p262 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3199 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p297 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3200 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p262 G) → (¬p263 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3201 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p263 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3202 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p298 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3203 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p263 G) → (¬p264 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3204 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p264 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3205 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p299 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3206 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p264 G) → (¬p265 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3207 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p265 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3208 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p300 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3209 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p265 G) → (¬p266 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3210 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p266 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3211 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p122 G) → (p301 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3212 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p122 G) → (p266 G) → (p301 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3213 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3214 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (¬p267 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3215 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p267 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3216 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p296 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3217 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p267 G) → (¬p268 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p268 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3219 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p297 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3220 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p268 G) → (¬p269 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3221 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p269 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3222 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p298 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3223 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p269 G) → (¬p270 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3224 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p270 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3225 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p299 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3226 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p270 G) → (¬p271 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3227 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p271 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3228 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p300 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3229 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p271 G) → (¬p272 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3230 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p272 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3231 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p301 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3232 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p123 G) → (p272 G) → (¬p273 G) → (p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3233 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p123 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3234 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3235 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3237 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p274 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3238 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p297 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3239 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p124 G) → (p274 G) → (¬p275 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3240 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p275 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3241 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p298 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3242 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p124 G) → (p275 G) → (¬p276 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3243 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p276 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3244 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p299 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3245 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p124 G) → (p276 G) → (¬p277 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3246 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p277 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3247 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p300 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3248 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p124 G) → (p277 G) → (¬p278 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3249 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p278 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3250 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p301 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3252 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3253 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p124 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3255 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3256 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3258 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p281 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3261 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p282 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3264 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p283 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3265 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p300 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3266 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p125 G) → (p283 G) → (¬p284 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3267 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p284 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3270 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3271 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3272 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p125 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3274 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p267 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3275 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p302 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3277 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p268 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3278 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p303 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3279 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p268 G) → (¬p269 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3280 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p269 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3281 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p304 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3282 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p269 G) → (¬p270 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3283 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p270 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3284 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p305 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3285 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p270 G) → (¬p271 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3286 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p271 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3287 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p306 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3288 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p271 G) → (¬p272 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3289 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p272 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3290 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p307 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3291 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p272 G) → (¬p273 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3292 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p273 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3293 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p126 G) → (p308 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3294 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p126 G) → (p273 G) → (p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3295 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3297 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p274 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3299 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p274 G) → (¬p275 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3300 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p275 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3301 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p304 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3302 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p275 G) → (¬p276 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3303 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p276 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3304 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p305 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3305 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p276 G) → (¬p277 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3306 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p277 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3307 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p306 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3308 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p277 G) → (¬p278 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3309 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p278 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3310 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p307 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3311 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p278 G) → (¬p279 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3312 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p279 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3313 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p308 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3314 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p127 G) → (p279 G) → (¬p280 G) → (p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3315 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p127 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3316 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3317 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3319 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p281 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3322 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p282 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3323 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p305 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3325 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p283 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3326 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p306 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3327 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p128 G) → (p283 G) → (¬p284 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3328 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p284 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3329 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p307 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3330 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p128 G) → (p284 G) → (¬p285 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3331 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p285 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3332 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p308 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3333 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p128 G) → (p285 G) → (¬p286 G) → (p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3334 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3335 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p128 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3338 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p309 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3340 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p275 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3341 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p310 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3342 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p275 G) → (¬p276 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3343 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p276 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3344 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p311 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3345 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p276 G) → (¬p277 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3346 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p277 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3347 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p312 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3348 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p277 G) → (¬p278 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3349 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p278 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3350 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p313 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3351 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p278 G) → (¬p279 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3352 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p279 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3353 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p314 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3354 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p279 G) → (¬p280 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3355 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p280 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3356 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p129 G) → (p315 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3357 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p129 G) → (p280 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3358 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3360 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p281 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3363 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p282 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3364 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p311 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3366 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p283 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3367 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p312 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3368 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p130 G) → (p283 G) → (¬p284 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x06K17

