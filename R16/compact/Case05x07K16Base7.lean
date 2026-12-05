import Case05x07K16Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h3066 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p157 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3067 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p157 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3074 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p384 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3076 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p291 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3077 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p385 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3078 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p158 G) → (p291 G) → (¬p292 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3079 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p292 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3080 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p386 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3081 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p158 G) → (p292 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3082 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p158 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3090 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p159 G) → (p389 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3093 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p159 G) → (p390 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3095 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p159 G) → (p391 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3096 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p159 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3097 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p160 G) → (¬p298 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3098 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p298 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p328 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p160 G) → (p298 G) → (¬p299 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3101 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p299 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3102 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p329 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3103 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p160 G) → (p299 G) → (¬p300 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3104 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p300 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3105 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p330 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3106 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p160 G) → (p300 G) → (¬p301 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3108 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p160 G) → (p331 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3109 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p160 G) → (p301 G) → (¬p302 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3113 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p161 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3114 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p161 G) → (¬p303 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3115 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p161 G) → (p303 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3117 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p161 G) → (p303 G) → (¬p304 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3118 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p161 G) → (p304 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p161 G) → (p330 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3120 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p161 G) → (p304 G) → (¬p305 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3123 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p161 G) → (p305 G) → (¬p306 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p161 G) → (p306 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3129 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3131 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (p308 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3133 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p162 G) → (p308 G) → (¬p309 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3134 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (p309 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3137 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (p310 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3140 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3141 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p162 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3143 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3144 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3146 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (p313 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3149 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (p314 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3152 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3153 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3154 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p163 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3156 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3157 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3158 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3160 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (p318 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3163 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3164 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3165 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p164 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3169 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p165 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3171 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p165 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3174 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p165 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3178 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (¬p303 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3179 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p303 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3180 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p333 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3181 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (p303 G) → (¬p304 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3182 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p304 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3183 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p334 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3184 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (p304 G) → (¬p305 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3185 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p305 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3186 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p335 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3187 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (p305 G) → (¬p306 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3188 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p306 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3189 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p336 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3190 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (p306 G) → (¬p307 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3191 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p307 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3192 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p166 G) → (p337 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p166 G) → (p307 G) → (p337 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3194 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3195 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p167 G) → (¬p308 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3196 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p308 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3197 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p334 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3198 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p167 G) → (p308 G) → (¬p309 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3199 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p309 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3200 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p335 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3201 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p167 G) → (p309 G) → (¬p310 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3202 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p310 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3203 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p336 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3204 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p167 G) → (p310 G) → (¬p311 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3205 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p311 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3206 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p337 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3208 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p167 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3210 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p168 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3212 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p168 G) → (p313 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3215 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p168 G) → (p314 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3217 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p168 G) → (p314 G) → (¬p315 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p168 G) → (p315 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3220 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p168 G) → (p315 G) → (¬p316 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3221 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p168 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3224 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3225 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3227 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (p318 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3230 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (p319 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3233 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3234 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p169 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3238 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3239 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (¬p336 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3241 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (p323 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3244 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3245 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3246 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p170 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3248 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p171 G) → (¬p308 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3249 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p308 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3250 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p338 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3251 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p171 G) → (p308 G) → (¬p309 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3252 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p309 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3253 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p339 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3254 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p171 G) → (p309 G) → (¬p310 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3255 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p310 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3256 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p340 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3257 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p171 G) → (p310 G) → (¬p311 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3258 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p311 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3259 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p341 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3260 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p171 G) → (p311 G) → (¬p312 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3261 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p312 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3262 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p171 G) → (p342 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3266 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p313 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3268 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p172 G) → (p313 G) → (¬p314 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3269 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p314 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3271 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p172 G) → (p314 G) → (¬p315 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3272 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p315 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3273 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p341 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3274 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p172 G) → (p315 G) → (¬p316 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3275 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p316 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3276 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p342 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3277 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p172 G) → (p316 G) → (¬p317 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3278 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p172 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3280 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3282 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (p318 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3285 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (p319 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3288 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (p320 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3290 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p173 G) → (p320 G) → (¬p321 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3291 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3292 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p173 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3295 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3297 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (p323 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3300 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (p324 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3303 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3304 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3305 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p174 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3309 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p175 G) → (p313 G) → (¬p314 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3310 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p314 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3311 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p344 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3312 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p175 G) → (p314 G) → (¬p315 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3313 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p315 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3314 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p345 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3315 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p175 G) → (p315 G) → (¬p316 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3316 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p316 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3317 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p346 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3318 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p175 G) → (p316 G) → (¬p317 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3319 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p317 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3320 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p175 G) → (p347 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3321 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p175 G) → (p317 G) → (p347 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3324 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p318 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3326 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p176 G) → (p318 G) → (¬p319 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3327 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p319 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3329 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p176 G) → (p319 G) → (¬p320 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3330 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p320 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3332 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p176 G) → (p320 G) → (¬p321 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3333 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p321 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3334 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p347 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3335 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p176 G) → (p321 G) → (¬p322 G) → (p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3336 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p176 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3340 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p177 G) → (p323 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3343 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p177 G) → (p324 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3346 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p177 G) → (p325 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3348 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p177 G) → (p325 G) → (¬p326 G) → (p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3349 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p177 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3350 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p177 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3357 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p178 G) → (p319 G) → (¬p320 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3358 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p320 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3359 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p350 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3360 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p178 G) → (p320 G) → (¬p321 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3361 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p321 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3362 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p351 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3363 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p178 G) → (p321 G) → (¬p322 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3364 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p322 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3365 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p178 G) → (p352 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3366 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p178 G) → (p322 G) → (p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3372 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p179 G) → (p324 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3375 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p179 G) → (p325 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3377 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p179 G) → (p325 G) → (¬p326 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3378 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p179 G) → (p326 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3379 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p179 G) → (p352 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3380 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p179 G) → (p326 G) → (¬p327 G) → (p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3381 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p179 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3389 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p180 G) → (p325 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3391 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p180 G) → (p325 G) → (¬p326 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3392 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p180 G) → (p326 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3393 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p180 G) → (p356 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3394 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p180 G) → (p326 G) → (¬p327 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3395 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p180 G) → (p327 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3396 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p180 G) → (p357 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3397 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p180 G) → (p327 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3399 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p181 G) → (p298 G) → (¬p299 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3402 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p181 G) → (p299 G) → (¬p300 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3405 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p181 G) → (p300 G) → (¬p301 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3408 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p181 G) → (p301 G) → (¬p302 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3413 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (¬p303 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3416 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (p303 G) → (¬p304 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3419 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (p304 G) → (¬p305 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3422 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (p305 G) → (¬p306 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3425 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (p306 G) → (¬p307 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3428 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p182 G) → (p307 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3430 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p183 G) → (¬p308 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3433 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p183 G) → (p308 G) → (¬p309 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3436 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p183 G) → (p309 G) → (¬p310 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3439 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p183 G) → (p310 G) → (¬p311 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3442 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p183 G) → (p311 G) → (¬p312 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3446 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p184 G) → (¬p313 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3449 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p184 G) → (p313 G) → (¬p314 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3452 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p184 G) → (p314 G) → (¬p315 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3455 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p184 G) → (p315 G) → (¬p316 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3461 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p185 G) → (¬p318 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3464 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p185 G) → (p318 G) → (¬p319 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3467 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p185 G) → (p319 G) → (¬p320 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3478 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p186 G) → (p323 G) → (¬p324 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3486 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p368 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3487 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p187 G) → (p304 G) → (¬p305 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3489 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p369 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3490 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p187 G) → (p305 G) → (¬p306 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3491 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p306 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3492 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p370 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3493 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p187 G) → (p306 G) → (¬p307 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3495 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p371 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3496 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p187 G) → (p307 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3497 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p187 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3500 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p368 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3502 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p309 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3503 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p369 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3504 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p188 G) → (p309 G) → (¬p310 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3505 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p310 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3506 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p370 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

end Green28R16.Case05x07K16

