import Case04x08K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h2988 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p233 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2989 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p133 G) → (p336 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2990 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p133 G) → (p233 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2993 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p235 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2994 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p332 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2995 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p134 G) → (p235 G) → (¬p237 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2996 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p237 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2997 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p333 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2998 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p134 G) → (p237 G) → (¬p239 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2999 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p239 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3000 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p334 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3001 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p134 G) → (p239 G) → (¬p241 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p241 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3003 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p335 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3004 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p134 G) → (p241 G) → (¬p243 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3005 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p243 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3006 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p336 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3007 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p134 G) → (p243 G) → (¬p245 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3008 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p134 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3010 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3012 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p247 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3013 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p333 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3014 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p135 G) → (p247 G) → (¬p249 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3015 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p249 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3016 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p334 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3017 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p135 G) → (p249 G) → (¬p251 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3018 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p251 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3019 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p335 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3020 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p135 G) → (p251 G) → (¬p253 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3021 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p253 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3022 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p336 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3023 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p135 G) → (p253 G) → (¬p255 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3024 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p255 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3025 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p135 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3030 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p259 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3033 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p261 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3035 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p136 G) → (p261 G) → (¬p263 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3036 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p263 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3037 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p336 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p136 G) → (p263 G) → (¬p265 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3039 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p265 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3040 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p136 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3045 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3047 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p271 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3050 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p272 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3052 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p137 G) → (p272 G) → (¬p273 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3053 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3054 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3055 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3056 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p137 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3057 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3060 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p337 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3061 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p138 G) → (p225 G) → (¬p227 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3063 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p338 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3064 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p138 G) → (p227 G) → (¬p229 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3065 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p229 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3066 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p339 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3067 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p138 G) → (p229 G) → (¬p231 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3068 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p231 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3069 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p340 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3070 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p138 G) → (p231 G) → (¬p233 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3072 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p341 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3073 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p138 G) → (p233 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3074 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p138 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3077 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p337 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3080 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p338 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3081 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p139 G) → (p237 G) → (¬p239 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3082 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p239 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3083 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p339 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3084 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p139 G) → (p239 G) → (¬p241 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3085 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p241 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3086 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p340 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3087 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p139 G) → (p241 G) → (¬p243 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3088 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p243 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3089 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p341 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3090 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p139 G) → (p243 G) → (¬p245 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3091 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p245 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3092 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p139 G) → (p342 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3093 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p139 G) → (p245 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3096 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p247 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3097 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p338 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3099 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p249 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3100 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p339 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3101 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p140 G) → (p249 G) → (¬p251 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3102 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p251 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3103 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p340 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3104 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p140 G) → (p251 G) → (¬p253 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3105 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p253 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3106 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p341 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3107 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p140 G) → (p253 G) → (¬p255 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3108 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p255 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3109 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p342 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3110 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p140 G) → (p255 G) → (¬p257 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3111 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p140 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3113 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3115 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p259 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3118 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p261 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p340 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3120 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p141 G) → (p261 G) → (¬p263 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3121 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p263 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3122 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p341 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3123 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p141 G) → (p263 G) → (¬p265 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p265 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3125 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p342 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3126 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p141 G) → (p265 G) → (¬p267 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3127 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3128 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p141 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3133 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p271 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3136 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p272 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3138 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p142 G) → (p272 G) → (¬p273 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3139 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p273 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3140 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p342 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3141 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p142 G) → (p273 G) → (¬p274 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3142 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3143 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3144 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p142 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3145 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3148 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p343 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3151 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p344 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3152 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p143 G) → (p239 G) → (¬p241 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3154 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p345 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3155 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p143 G) → (p241 G) → (¬p243 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3156 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p243 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3157 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p346 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3158 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p143 G) → (p243 G) → (¬p245 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3159 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p245 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3160 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p347 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3161 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p143 G) → (p245 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3162 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p143 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3165 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p343 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3167 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p249 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3168 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p344 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3170 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p251 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3171 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p345 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3172 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p144 G) → (p251 G) → (¬p253 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3173 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p253 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3174 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p346 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3175 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p144 G) → (p253 G) → (¬p255 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3176 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p255 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3177 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p347 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3178 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p144 G) → (p255 G) → (¬p257 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3179 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p257 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3180 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p144 G) → (p348 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3181 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p144 G) → (p257 G) → (p348 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3184 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p259 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3187 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p261 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3188 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p345 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3190 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p263 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3191 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p346 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3192 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p145 G) → (p263 G) → (¬p265 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3193 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p265 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3194 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p347 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3195 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p145 G) → (p265 G) → (¬p267 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3196 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p267 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3197 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p348 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3198 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p145 G) → (p267 G) → (¬p269 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3199 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p145 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3206 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p272 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3209 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p273 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3210 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p347 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3211 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p146 G) → (p273 G) → (¬p274 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3212 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p274 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3213 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p348 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3214 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p146 G) → (p274 G) → (¬p275 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3215 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3216 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p146 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3220 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p349 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3223 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p350 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3225 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p253 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3226 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p351 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3228 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p255 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3229 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p352 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3230 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p147 G) → (p255 G) → (¬p257 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3231 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p257 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3232 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p353 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3233 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p147 G) → (p257 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3234 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p147 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3243 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p351 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3245 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p265 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3246 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p352 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3247 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p148 G) → (p265 G) → (¬p267 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3248 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p267 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3249 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p353 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3250 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p148 G) → (p267 G) → (¬p269 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3251 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p269 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3252 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p148 G) → (p354 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3253 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p148 G) → (p269 G) → (p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3259 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p272 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3260 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p351 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3262 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p273 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3263 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p352 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3265 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p274 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3266 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p353 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3267 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p149 G) → (p274 G) → (¬p275 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3268 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p275 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3269 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p354 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3270 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p149 G) → (p275 G) → (¬p276 G) → (p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3271 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p149 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3272 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3275 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p355 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3278 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p356 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3281 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p357 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3283 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p267 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3284 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p358 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3285 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p150 G) → (p267 G) → (¬p269 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3286 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p269 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3287 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p359 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3288 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p150 G) → (p269 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3289 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p150 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3294 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p272 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3298 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p357 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3300 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p274 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3301 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p358 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3302 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p151 G) → (p274 G) → (¬p275 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3303 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p275 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3304 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p359 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3305 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p151 G) → (p275 G) → (¬p276 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3306 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p276 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3307 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p151 G) → (p360 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3308 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p151 G) → (p276 G) → (p360 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3312 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p361 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3315 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p362 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3318 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p363 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3320 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p275 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3321 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p364 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3324 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p365 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3325 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p152 G) → (p276 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3326 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p152 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3327 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (¬p283 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3330 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p283 G) → (¬p284 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3333 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p284 G) → (¬p285 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3336 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p285 G) → (¬p286 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3339 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p286 G) → (¬p287 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3342 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p287 G) → (¬p288 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3345 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p153 G) → (p288 G) → (p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3347 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (¬p289 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3350 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (p289 G) → (¬p290 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3353 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (p290 G) → (¬p291 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3356 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (p291 G) → (¬p292 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3359 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (p292 G) → (¬p293 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x08K17

