import Case06x06K16Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h2981 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p149 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2982 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p149 G) → (¬p308 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2983 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p149 G) → (p308 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2984 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p149 G) → (p329 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2985 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p149 G) → (p308 G) → (¬p309 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2986 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p149 G) → (p309 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2988 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p149 G) → (p309 G) → (¬p310 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2989 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p149 G) → (p310 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2996 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2997 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2998 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p150 G) → (¬p313 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2999 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (p313 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3001 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p150 G) → (p313 G) → (¬p314 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (p314 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3004 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p150 G) → (p314 G) → (¬p315 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3005 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (p315 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3008 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p150 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3010 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3011 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3012 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3014 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (p318 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3016 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p151 G) → (p318 G) → (¬p319 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3017 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (p319 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3020 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3021 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3022 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p151 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3025 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3026 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3028 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (p323 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3031 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3032 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3033 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3034 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p152 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3035 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p153 G) → (¬p308 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3036 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p308 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3037 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p333 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p153 G) → (p308 G) → (¬p309 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3039 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p309 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3040 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p334 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3041 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p153 G) → (p309 G) → (¬p310 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3042 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p310 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3043 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p335 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3044 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p153 G) → (p310 G) → (¬p311 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3045 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p311 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3046 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p336 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3047 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p153 G) → (p311 G) → (¬p312 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3049 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p153 G) → (p337 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3051 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3053 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p313 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3055 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p154 G) → (p313 G) → (¬p314 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3056 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p314 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3057 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p335 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3058 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p154 G) → (p314 G) → (¬p315 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3059 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p315 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3060 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p336 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3061 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p154 G) → (p315 G) → (¬p316 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3062 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p316 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3063 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p337 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3064 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p154 G) → (p316 G) → (¬p317 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3065 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p154 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3066 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3067 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3069 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (p318 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3072 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (p319 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3075 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (p320 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3078 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3079 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p155 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3084 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p156 G) → (p323 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3087 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p156 G) → (p324 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3090 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p156 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3091 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p156 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3092 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p156 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3094 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p313 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3095 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p338 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3096 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p157 G) → (p313 G) → (¬p314 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3097 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p314 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3098 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p339 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3099 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p157 G) → (p314 G) → (¬p315 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3100 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p315 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3101 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p340 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3102 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p157 G) → (p315 G) → (¬p316 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3103 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p316 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3104 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p341 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3105 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p157 G) → (p316 G) → (¬p317 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3106 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p317 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3107 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p157 G) → (p342 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3108 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p157 G) → (p317 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3109 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3110 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p158 G) → (¬p318 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3111 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p318 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p339 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3113 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p158 G) → (p318 G) → (¬p319 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3114 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p319 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3116 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p158 G) → (p319 G) → (¬p320 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3117 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p320 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p158 G) → (p320 G) → (¬p321 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3120 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p321 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3121 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p342 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3122 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p158 G) → (p321 G) → (¬p322 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3123 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p158 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3127 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p159 G) → (p323 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3130 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p159 G) → (p324 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3133 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p159 G) → (p325 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3136 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p159 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3137 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p159 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3139 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p318 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3140 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p343 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3141 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p160 G) → (p318 G) → (¬p319 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3142 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p319 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3143 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p344 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3144 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p160 G) → (p319 G) → (¬p320 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3145 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p320 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3146 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p345 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3147 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p160 G) → (p320 G) → (¬p321 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3148 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p321 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3149 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p346 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3150 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p160 G) → (p321 G) → (¬p322 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3151 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p322 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3152 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p160 G) → (p347 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3153 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p160 G) → (p322 G) → (p347 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3159 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p161 G) → (p324 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3161 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p161 G) → (p324 G) → (¬p325 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3162 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p161 G) → (p325 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3164 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p161 G) → (p325 G) → (¬p326 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3165 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p161 G) → (p326 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3167 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p161 G) → (p326 G) → (¬p327 G) → (p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3168 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p161 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3171 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p348 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3175 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p162 G) → (p324 G) → (¬p325 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3176 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p325 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3178 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p162 G) → (p325 G) → (¬p326 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3179 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p326 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3180 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p351 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3181 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p162 G) → (p326 G) → (¬p327 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3182 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p327 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3183 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p162 G) → (p352 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3184 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p162 G) → (p327 G) → (p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3185 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3186 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p163 G) → (p303 G) → (¬p304 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3187 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p304 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3188 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p358 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3189 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p163 G) → (p304 G) → (¬p305 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3190 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p305 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3191 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p359 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3192 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p163 G) → (p305 G) → (¬p306 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3193 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p306 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3194 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p360 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3197 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p163 G) → (p361 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3200 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p164 G) → (¬p308 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3201 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p308 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3203 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p164 G) → (p308 G) → (¬p309 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3204 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p309 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3205 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p359 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3206 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p164 G) → (p309 G) → (¬p310 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3207 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p310 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3208 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p360 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3209 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p164 G) → (p310 G) → (¬p311 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3210 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p311 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3211 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p164 G) → (p361 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3212 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p164 G) → (p311 G) → (¬p312 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3216 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3217 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p165 G) → (¬p313 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3218 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p313 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3220 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p165 G) → (p313 G) → (¬p314 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3221 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p314 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3222 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p360 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3223 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p165 G) → (p314 G) → (¬p315 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3224 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p315 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3225 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p361 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3226 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p165 G) → (p315 G) → (¬p316 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3227 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p316 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3230 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p165 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3231 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3232 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3233 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p166 G) → (¬p318 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3234 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (p318 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3236 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p166 G) → (p318 G) → (¬p319 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3237 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (p319 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3239 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p166 G) → (p319 G) → (¬p320 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3240 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (p320 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3243 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3244 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p166 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3247 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3249 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (p323 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3252 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (p324 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3255 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3256 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3257 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p167 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3258 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3260 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p309 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3261 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p363 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3263 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p310 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3264 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p364 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3265 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p168 G) → (p310 G) → (¬p311 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3266 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p311 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3267 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p365 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3268 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p168 G) → (p311 G) → (¬p312 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3269 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p312 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3270 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p366 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3271 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p168 G) → (p312 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3272 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p168 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3273 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (¬p313 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3275 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p363 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3276 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (p313 G) → (¬p314 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3277 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p314 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3278 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p364 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3279 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (p314 G) → (¬p315 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3280 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p315 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3281 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p365 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3282 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (p315 G) → (¬p316 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3283 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p316 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3284 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p366 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3285 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (p316 G) → (¬p317 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3286 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p317 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3287 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p169 G) → (p367 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3288 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p169 G) → (p317 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3291 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p318 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3293 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p170 G) → (p318 G) → (¬p319 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3294 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p319 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3295 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p365 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3296 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p170 G) → (p319 G) → (¬p320 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3297 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p320 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3298 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p366 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3299 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p170 G) → (p320 G) → (¬p321 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3300 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p321 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3301 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p367 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3302 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p170 G) → (p321 G) → (¬p322 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3303 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p170 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3310 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p171 G) → (p324 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3311 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p171 G) → (p366 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3312 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p171 G) → (p324 G) → (¬p325 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3313 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p171 G) → (p325 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3316 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p171 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3317 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p171 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3318 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3321 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (p368 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3322 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p172 G) → (p314 G) → (¬p315 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3324 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (p369 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3325 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p172 G) → (p315 G) → (¬p316 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3327 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (p370 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case06x06K16

