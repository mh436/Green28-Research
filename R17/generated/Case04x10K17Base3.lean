import Case04x10K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K17

theorem h2884 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p176 G) → (p339 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2893 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p177 G) → (p345 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2904 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p178 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2920 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p180 G) → (p329 G) → (¬p331 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2921 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p180 G) → (p331 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2923 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p180 G) → (p331 G) → (¬p333 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2925 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p180 G) → (p383 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2926 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p180 G) → (p333 G) → (¬p335 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2935 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p181 G) → (p339 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p182 G) → (p347 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2957 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p183 G) → (p353 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2960 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p183 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2968 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p184 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2975 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p185 G) → (p337 G) → (¬p339 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2978 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p185 G) → (p339 G) → (¬p341 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2981 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p185 G) → (p341 G) → (¬p343 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2984 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p185 G) → (p343 G) → (p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2989 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p186 G) → (p345 G) → (¬p347 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2992 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p186 G) → (p347 G) → (¬p349 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2995 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p186 G) → (p349 G) → (¬p351 G) → (p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3003 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p187 G) → (p355 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3006 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p187 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3024 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p189 G) → (p347 G) → (¬p349 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3027 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p189 G) → (p349 G) → (¬p351 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3030 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p189 G) → (p351 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3035 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p190 G) → (p353 G) → (¬p355 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3036 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p190 G) → (p355 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3038 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p190 G) → (p355 G) → (¬p357 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3039 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p190 G) → (p357 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3041 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p190 G) → (p357 G) → (¬p359 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3042 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p190 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3058 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p192 G) → (p355 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3060 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p192 G) → (p355 G) → (¬p357 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3061 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p192 G) → (p357 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3062 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p192 G) → (p395 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3063 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p192 G) → (p357 G) → (¬p359 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3064 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p192 G) → (p359 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3065 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p192 G) → (p396 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3066 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p192 G) → (p359 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3072 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p193 G) → (p362 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3075 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p193 G) → (p363 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3077 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p193 G) → (p363 G) → (¬p364 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3086 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p194 G) → (p363 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3087 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p194 G) → (p399 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3089 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p194 G) → (p364 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3090 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p194 G) → (p400 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3091 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p194 G) → (p364 G) → (p400 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3093 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p195 G) → (p297 G) → (¬p299 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3096 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p195 G) → (p299 G) → (¬p301 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3104 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p196 G) → (¬p305 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3107 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p196 G) → (p305 G) → (¬p307 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3110 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p196 G) → (p307 G) → (¬p309 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3113 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p196 G) → (p309 G) → (¬p311 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3118 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p197 G) → (¬p313 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3121 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p197 G) → (p313 G) → (¬p315 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p197 G) → (p315 G) → (¬p317 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3131 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p198 G) → (¬p321 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3134 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p198 G) → (p321 G) → (¬p323 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3143 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p199 G) → (¬p329 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3189 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p204 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3192 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p204 G) → (p409 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p204 G) → (p307 G) → (¬p309 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3195 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p204 G) → (p410 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3196 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p204 G) → (p309 G) → (¬p311 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3198 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p204 G) → (p411 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3203 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p205 G) → (p409 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3204 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p205 G) → (p313 G) → (¬p315 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3206 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p205 G) → (p410 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3207 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p205 G) → (p315 G) → (¬p317 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3210 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p205 G) → (p317 G) → (¬p319 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p206 G) → (p321 G) → (¬p323 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3219 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p206 G) → (p323 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3220 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p206 G) → (p411 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3221 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p206 G) → (p323 G) → (¬p325 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3229 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p207 G) → (p329 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3230 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p207 G) → (p411 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3231 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p207 G) → (p329 G) → (¬p331 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3232 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p207 G) → (p331 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3241 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p208 G) → (p337 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3252 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p209 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3275 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p212 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3279 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p212 G) → (p315 G) → (¬p317 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3281 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p212 G) → (p414 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3284 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p212 G) → (p415 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3293 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p213 G) → (p323 G) → (¬p325 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3295 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p213 G) → (p415 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3296 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p213 G) → (p325 G) → (¬p327 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3306 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p214 G) → (p415 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3307 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p214 G) → (p331 G) → (¬p333 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3338 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p217 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3360 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p219 G) → (p419 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3369 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p220 G) → (p331 G) → (¬p333 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3371 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p220 G) → (p419 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3372 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p220 G) → (p333 G) → (¬p335 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3373 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p220 G) → (p335 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3403 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p223 G) → (p353 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3427 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p225 G) → (p423 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3458 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p228 G) → (p353 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3461 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p228 G) → (p355 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3464 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p228 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3482 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p230 G) → (p426 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3485 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p230 G) → (p427 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3494 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p231 G) → (p347 G) → (¬p349 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3496 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p231 G) → (p427 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3497 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p231 G) → (p349 G) → (¬p351 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3500 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p231 G) → (p351 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3508 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p232 G) → (p355 G) → (¬p357 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p232 G) → (p357 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p232 G) → (p428 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p232 G) → (p357 G) → (¬p359 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3512 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p232 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3519 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p233 G) → (p362 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3522 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p233 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3533 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p234 G) → (p431 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3535 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p234 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3543 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p235 G) → (p357 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3544 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p235 G) → (p431 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3545 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p235 G) → (p357 G) → (¬p359 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3546 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p235 G) → (p359 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3547 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p235 G) → (p432 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3548 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p235 G) → (p359 G) → (p432 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3557 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p236 G) → (p363 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3559 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p236 G) → (p363 G) → (¬p364 G) → (p432 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=9) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3560 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p236 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3567 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p237 G) → (p434 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3570 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p237 G) → (p435 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3572 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p237 G) → (p436 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3580 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p238 G) → (p363 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3581 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p238 G) → (p435 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3583 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p238 G) → (p364 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3584 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p238 G) → (p436 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3585 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p238 G) → (p364 G) → (p436 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=3) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3595 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p239 G) → (p439 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3597 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p239 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3598 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p240 G) → (¬p369 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3601 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p240 G) → (p369 G) → (¬p370 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3604 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p240 G) → (p370 G) → (¬p371 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3607 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p240 G) → (p371 G) → (¬p372 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3612 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p241 G) → (¬p373 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3615 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p241 G) → (p373 G) → (¬p374 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3618 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p241 G) → (p374 G) → (¬p375 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3625 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p242 G) → (¬p377 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3628 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p242 G) → (p377 G) → (¬p378 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3637 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p243 G) → (¬p381 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3700 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p249 G) → (p410 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3701 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p249 G) → (p374 G) → (¬p375 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3704 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p249 G) → (p375 G) → (¬p376 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3711 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p250 G) → (p410 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3712 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p250 G) → (p377 G) → (¬p378 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3713 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p250 G) → (p378 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3714 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p250 G) → (p411 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3715 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p250 G) → (p378 G) → (¬p379 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3716 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p250 G) → (p379 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3722 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p251 G) → (¬p381 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3725 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p251 G) → (p381 G) → (¬p382 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3726 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p251 G) → (p382 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3733 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p252 G) → (¬p411 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3735 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p252 G) → (p385 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3744 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p253 G) → (¬p412 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3786 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p257 G) → (p378 G) → (¬p379 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3788 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p257 G) → (p415 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3789 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p257 G) → (p379 G) → (¬p380 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3799 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p258 G) → (p415 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3800 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p258 G) → (p382 G) → (¬p383 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3831 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p261 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3860 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p264 G) → (p382 G) → (¬p383 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3862 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p264 G) → (p419 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3863 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p264 G) → (p383 G) → (¬p384 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3874 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p265 G) → (p386 G) → (¬p387 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3894 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p267 G) → (p393 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3905 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p268 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3938 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p271 G) → (p390 G) → (¬p391 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3946 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p272 G) → (p393 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3949 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p272 G) → (p394 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3958 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p273 G) → (p397 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3969 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p274 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3981 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p275 G) → (p427 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3991 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p276 G) → (p394 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3993 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p276 G) → (p394 G) → (¬p395 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3994 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p276 G) → (p395 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3996 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p276 G) → (p395 G) → (¬p396 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4004 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p277 G) → (p398 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4007 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p277 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4008 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p277 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4016 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p278 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4027 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p279 G) → (p431 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4030 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p279 G) → (p432 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4037 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p280 G) → (p398 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4040 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p280 G) → (p399 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4042 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p280 G) → (p399 G) → (¬p400 G) → (p432 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4043 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p280 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4053 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p281 G) → (p403 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4054 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p281 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4063 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p282 G) → (p435 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4064 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p282 G) → (p399 G) → (¬p400 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4065 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p282 G) → (p400 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4066 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p282 G) → (p436 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4067 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p282 G) → (p400 G) → (p436 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4073 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p283 G) → (p402 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4076 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p283 G) → (p403 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4079 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p283 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4088 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p284 G) → (p439 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4091 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p284 G) → (p440 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h4092 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p284 G) → (p404 G) → (p440 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=9) (k:=3) (l:=8) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=9) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=8) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h4093 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (¬ (G.x 0 + G.y 9 = G.x 2 + G.y 6)) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4094 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 3 + G.y 6) → (G.x 0 + G.y 8 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h4095 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_8 := G.yStrict (i:=4) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4096 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4097 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (¬ (G.x 0 + G.y 9 = G.x 2 + G.y 8)) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_8 := G.yStrict (i:=5) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4098 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 9 = G.x 1 + G.y 8)) → (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_8 := G.yStrict (i:=5) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4099 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4100 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 9 = G.x 1 + G.y 8)) → (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_8 := G.yStrict (i:=4) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4101 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4102 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4103 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4104 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4105 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 9 = G.x 1 + G.y 8)) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4109 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 8 = G.x 2 + G.y 4) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4110 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4111 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 4) → (G.x 1 + G.y 8 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h4112 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4113 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 4) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4115 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4116 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h4117 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 7) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4118 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 8 = G.x 2 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h4120 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 6) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4122 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 8 = G.x 3 + G.y 6) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h4123 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 1 + G.y 8 = G.x 3 + G.y 5) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_8 := G.yStrict (i:=5) (j:=8) (by decide) (by decide)
  omega

theorem h4125 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 2 + G.y 9 = G.x 3 + G.y 8) → (G.x 1 + G.y 9 = G.x 3 + G.y 7) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_7 := G.yStrict (i:=3) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4127 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 8 = G.x 2 + G.y 4) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4128 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4130 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 8 = G.x 2 + G.y 4) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 7 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4131 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4132 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4133 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4137 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4138 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h4139 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 9 = G.x 1 + G.y 6)) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 8 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h4140 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 1 + G.y 6) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 8 = G.x 3 + G.y 6) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

end Green28R16.Case04x10K17

