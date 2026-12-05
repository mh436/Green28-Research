import Case06x07K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h2978 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p412 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2980 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p388 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2983 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p132 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2987 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p133 G) → (¬p411 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2989 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p133 G) → (p394 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2992 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p133 G) → (p395 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2995 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p133 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2996 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p133 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2998 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (¬p374 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2999 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p374 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3000 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p414 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3001 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (p374 G) → (¬p376 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p376 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3003 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p415 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3004 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (p376 G) → (¬p378 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3005 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p378 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3006 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p416 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3007 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (p378 G) → (¬p380 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3008 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p380 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3009 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p417 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3010 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (p380 G) → (¬p382 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3011 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p382 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3012 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p134 G) → (p418 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3013 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p134 G) → (p382 G) → (p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3015 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p135 G) → (¬p384 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3016 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p135 G) → (p384 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3018 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p135 G) → (p384 G) → (¬p386 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3019 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p135 G) → (p386 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3021 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p135 G) → (p386 G) → (¬p388 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3022 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p135 G) → (p388 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3023 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p135 G) → (p417 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3024 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p135 G) → (p388 G) → (¬p390 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3025 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p135 G) → (p390 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3027 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p135 G) → (p390 G) → (¬p392 G) → (p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3030 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p136 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3032 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p136 G) → (p394 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3035 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p136 G) → (p395 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3038 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p136 G) → (p396 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3041 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p136 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3044 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p384 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3046 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p137 G) → (p384 G) → (¬p386 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3047 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p386 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3048 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p420 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3049 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p137 G) → (p386 G) → (¬p388 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3050 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p388 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3051 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p421 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3052 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p137 G) → (p388 G) → (¬p390 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3053 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p390 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3054 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p422 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3055 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p137 G) → (p390 G) → (¬p392 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3056 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p392 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3057 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p137 G) → (p423 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3058 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p137 G) → (p392 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3066 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p138 G) → (p395 G) → (¬p396 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3067 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p138 G) → (p396 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3069 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p138 G) → (p396 G) → (¬p397 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3070 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p138 G) → (p397 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3072 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p138 G) → (p397 G) → (¬p398 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3073 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p138 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3080 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p139 G) → (p395 G) → (¬p396 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3081 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p139 G) → (p396 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3083 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p139 G) → (p396 G) → (¬p397 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3084 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p139 G) → (p397 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3085 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p139 G) → (p427 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3086 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p139 G) → (p397 G) → (¬p398 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3087 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p139 G) → (p398 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3089 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p139 G) → (p398 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3090 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p140 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h3091 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p140 G) → (p344 G) → (¬p346 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3092 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p140 G) → (p346 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p140 G) → (p434 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3096 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p140 G) → (p435 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3105 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p141 G) → (¬p354 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3106 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p141 G) → (p354 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3108 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p141 G) → (p354 G) → (¬p356 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3109 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p141 G) → (p356 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p141 G) → (p358 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3121 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p142 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3122 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p142 G) → (¬p364 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3123 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p142 G) → (p364 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3126 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p142 G) → (p366 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3136 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3138 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p143 G) → (¬p374 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3139 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (p374 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3141 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p143 G) → (p374 G) → (¬p376 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3142 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (p376 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3144 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p143 G) → (p376 G) → (¬p378 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3145 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (p378 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3148 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p143 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3150 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3152 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (¬p436 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3154 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (p384 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3157 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (p386 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3160 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p144 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p145 G) → (¬p436 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3166 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p145 G) → (¬p437 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3173 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p145 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3175 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3176 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p146 G) → (p354 G) → (¬p356 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3177 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (p356 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3178 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (p439 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3179 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p146 G) → (p356 G) → (¬p358 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3180 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (p358 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3181 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (p440 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p146 G) → (p358 G) → (¬p360 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3187 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p146 G) → (p442 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3188 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p146 G) → (p362 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3190 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p147 G) → (¬p364 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3191 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p364 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3192 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p439 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p147 G) → (p364 G) → (¬p366 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3194 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p366 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3195 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p440 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3196 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p147 G) → (p366 G) → (¬p368 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3198 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p441 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3199 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p147 G) → (p368 G) → (¬p370 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3200 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p147 G) → (p370 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3202 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p147 G) → (p370 G) → (¬p372 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3206 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (¬p439 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3207 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p148 G) → (¬p374 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3208 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p374 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3209 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p440 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3210 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p148 G) → (p374 G) → (¬p376 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3211 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p376 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3212 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p441 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3213 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p148 G) → (p376 G) → (¬p378 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3214 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p378 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3215 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p442 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3216 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p148 G) → (p378 G) → (¬p380 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3217 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p148 G) → (p380 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3222 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (¬p440 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3223 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p149 G) → (¬p384 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3224 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (p384 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3226 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p149 G) → (p384 G) → (¬p386 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3227 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (p386 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3228 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (p442 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3229 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p149 G) → (p386 G) → (¬p388 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3230 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (p388 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3232 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p149 G) → (p388 G) → (¬p390 G) → (p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3233 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p149 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3236 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (¬p440 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3237 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (¬p441 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3239 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (p394 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3242 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (p395 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3245 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3246 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p150 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3248 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (¬p364 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3249 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p151 G) → (p364 G) → (¬p366 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3251 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p444 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3252 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p151 G) → (p366 G) → (¬p368 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3253 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p368 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3254 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p445 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3255 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p151 G) → (p368 G) → (¬p370 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3257 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p446 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3258 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p151 G) → (p370 G) → (¬p372 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3260 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p447 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3261 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p151 G) → (p372 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3262 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p151 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3263 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (¬p374 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3264 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p374 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3265 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p444 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3266 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (p374 G) → (¬p376 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3267 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p376 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3268 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p445 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3269 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (p376 G) → (¬p378 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3270 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p378 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3271 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p446 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3272 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (p378 G) → (¬p380 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3273 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p380 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3274 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p447 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3275 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (p380 G) → (¬p382 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3276 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p382 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3277 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p152 G) → (p448 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3278 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p152 G) → (p382 G) → (p448 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3281 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p384 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3283 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p153 G) → (p384 G) → (¬p386 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3284 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p386 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3285 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p446 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3286 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p153 G) → (p386 G) → (¬p388 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3287 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p388 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3288 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p447 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3289 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p153 G) → (p388 G) → (¬p390 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3290 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p390 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3291 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p448 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3292 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p153 G) → (p390 G) → (¬p392 G) → (p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3293 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p153 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3297 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p154 G) → (p394 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3300 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p154 G) → (p395 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3303 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p154 G) → (p396 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3306 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p154 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3307 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p154 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3308 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3309 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p155 G) → (p374 G) → (¬p376 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3310 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p376 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3311 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p449 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3312 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p155 G) → (p376 G) → (¬p378 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3314 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p450 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3315 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p155 G) → (p378 G) → (¬p380 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3316 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p380 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3317 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p451 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p155 G) → (p380 G) → (¬p382 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3319 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p382 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3320 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p452 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3321 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p155 G) → (p382 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3322 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p155 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3324 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p384 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3326 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p156 G) → (p384 G) → (¬p386 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3327 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p386 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3328 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p450 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3329 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p156 G) → (p386 G) → (¬p388 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3330 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p388 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3331 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p451 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3332 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p156 G) → (p388 G) → (¬p390 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3333 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p390 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3334 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p452 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3335 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p156 G) → (p390 G) → (¬p392 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3336 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p392 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3337 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p156 G) → (p453 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3338 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p156 G) → (p392 G) → (p453 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3341 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p157 G) → (p394 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p157 G) → (p395 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3347 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p157 G) → (p396 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p157 G) → (p397 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3352 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p157 G) → (p397 G) → (¬p398 G) → (p453 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3353 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p157 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3357 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p454 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3358 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p158 G) → (p386 G) → (¬p388 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3360 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p455 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3361 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p158 G) → (p388 G) → (¬p390 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3362 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p390 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3363 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p456 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3364 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p158 G) → (p390 G) → (¬p392 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3365 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p392 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3366 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p457 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3367 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p158 G) → (p392 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3368 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p158 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3375 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p159 G) → (p395 G) → (¬p396 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3378 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p159 G) → (p396 G) → (¬p397 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x07K17

