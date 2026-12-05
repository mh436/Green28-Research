import Case05x07K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h2936 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p120 G) → (p271 G) → (¬p273 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2937 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p273 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2940 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p120 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2941 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2942 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2943 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p121 G) → (¬p277 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2944 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p277 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2945 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p351 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2946 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p121 G) → (p277 G) → (¬p279 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2947 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p279 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p352 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2949 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p121 G) → (p279 G) → (¬p281 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2950 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p281 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2951 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p353 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2952 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p121 G) → (p281 G) → (¬p283 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2953 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p283 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2956 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p121 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2958 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2959 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2960 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2961 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p122 G) → (¬p289 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2962 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (p289 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2964 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p122 G) → (p289 G) → (¬p291 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2965 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (p291 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2967 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p122 G) → (p291 G) → (¬p293 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2968 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (p293 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2971 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p122 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2975 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2976 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2977 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2979 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (p301 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2981 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p123 G) → (p301 G) → (¬p302 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2982 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (p302 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2985 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2986 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (p304 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2987 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p123 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2989 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2990 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p124 G) → (p253 G) → (¬p255 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2991 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p255 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2992 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p355 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2993 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p124 G) → (p255 G) → (¬p257 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2994 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p257 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2995 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p356 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2996 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p124 G) → (p257 G) → (¬p259 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2997 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p259 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2998 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p357 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2999 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p124 G) → (p259 G) → (¬p261 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3000 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p261 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3001 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p358 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3004 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p359 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3006 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p124 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3007 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (¬p265 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3008 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p265 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3009 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p355 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3010 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p265 G) → (¬p267 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3011 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p267 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3012 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p356 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3013 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p267 G) → (¬p269 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3014 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p269 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3015 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p357 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3016 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p269 G) → (¬p271 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3017 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p271 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3018 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p358 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3019 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p271 G) → (¬p273 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3020 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p273 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3021 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p359 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3022 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p273 G) → (¬p275 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3023 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p275 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3024 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p125 G) → (p360 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3025 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p125 G) → (p275 G) → (p360 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3026 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3027 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (¬p277 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3028 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p277 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3029 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p356 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3030 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (p277 G) → (¬p279 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3031 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p279 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3032 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p357 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3033 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (p279 G) → (¬p281 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3034 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p281 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3035 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p358 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3036 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (p281 G) → (¬p283 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3037 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p283 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3038 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p359 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3039 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (p283 G) → (¬p285 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3040 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p285 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3041 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p360 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3042 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p126 G) → (p285 G) → (¬p287 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3043 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p126 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3044 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3045 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3046 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p127 G) → (¬p289 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3047 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p289 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3048 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p357 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3049 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p127 G) → (p289 G) → (¬p291 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3050 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p291 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3051 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p358 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3052 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p127 G) → (p291 G) → (¬p293 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3053 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p293 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3054 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p359 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3055 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p127 G) → (p293 G) → (¬p295 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3056 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p295 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3057 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p360 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3058 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p127 G) → (p295 G) → (¬p297 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3059 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3060 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p127 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3062 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3063 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3065 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p301 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3067 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p128 G) → (p301 G) → (¬p302 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3068 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p302 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3069 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p359 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3070 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p128 G) → (p302 G) → (¬p303 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3071 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p303 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3072 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p360 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3073 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p128 G) → (p303 G) → (¬p304 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3074 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p304 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3075 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3076 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p128 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3077 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3078 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p265 G) → (¬p267 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3079 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p267 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3080 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p361 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3081 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p267 G) → (¬p269 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3082 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p269 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3083 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p362 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3084 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p269 G) → (¬p271 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3085 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p271 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3086 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p363 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3087 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p271 G) → (¬p273 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3088 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p273 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3089 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p364 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3090 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p273 G) → (¬p275 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3092 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p365 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3093 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p129 G) → (p275 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3094 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p129 G) → (p366 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3095 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (¬p277 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3096 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p277 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3097 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p361 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3098 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p277 G) → (¬p279 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3099 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p279 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3100 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p362 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3101 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p279 G) → (¬p281 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3102 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p281 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3103 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p363 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3104 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p281 G) → (¬p283 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3105 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p283 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3106 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p364 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3107 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p283 G) → (¬p285 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3108 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p285 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3109 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p365 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3110 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p285 G) → (¬p287 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3111 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p287 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3112 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p130 G) → (p366 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3113 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p130 G) → (p287 G) → (p366 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3114 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (¬p361 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3115 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (¬p289 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3116 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p289 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3117 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p362 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3118 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (p289 G) → (¬p291 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3119 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p291 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3120 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p363 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3121 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (p291 G) → (¬p293 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3122 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p293 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3123 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p364 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3124 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (p293 G) → (¬p295 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3125 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p295 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3126 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p365 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3127 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (p295 G) → (¬p297 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3128 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p297 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3129 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p366 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3130 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p131 G) → (p297 G) → (¬p299 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3131 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p131 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3132 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (¬p361 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3135 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p301 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3137 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p132 G) → (p301 G) → (¬p302 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3138 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p302 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3139 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p364 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3140 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p132 G) → (p302 G) → (¬p303 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3141 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p303 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3142 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p365 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3143 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p132 G) → (p303 G) → (¬p304 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3144 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p304 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3145 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p366 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3146 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p132 G) → (p304 G) → (¬p305 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3147 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3148 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p132 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3149 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3151 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p279 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3152 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p367 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3153 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p133 G) → (p279 G) → (¬p281 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3154 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p281 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3155 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p368 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3156 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p133 G) → (p281 G) → (¬p283 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3157 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p283 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3158 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p369 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3159 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p133 G) → (p283 G) → (¬p285 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3160 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p285 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3161 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p370 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3162 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p133 G) → (p285 G) → (¬p287 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3163 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p287 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3164 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p371 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3165 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p133 G) → (p287 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3166 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p133 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3168 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p289 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3169 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p367 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3171 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p291 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3172 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p368 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3173 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p134 G) → (p291 G) → (¬p293 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3174 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p293 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3175 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p369 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3176 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p134 G) → (p293 G) → (¬p295 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3177 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p295 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3178 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p370 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3179 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p134 G) → (p295 G) → (¬p297 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3180 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p297 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3181 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p371 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3182 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p134 G) → (p297 G) → (¬p299 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3183 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p299 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3184 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p134 G) → (p372 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3185 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p134 G) → (p299 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3188 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p301 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3189 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p368 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3191 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p302 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3192 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p369 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p135 G) → (p302 G) → (¬p303 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3194 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p303 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3195 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p370 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3196 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p135 G) → (p303 G) → (¬p304 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3197 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p304 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3198 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p371 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3199 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p135 G) → (p304 G) → (¬p305 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3200 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p305 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3201 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p372 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3202 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p135 G) → (p305 G) → (¬p306 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3203 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p135 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3204 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3207 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p373 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3209 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p293 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3210 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p374 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3212 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p295 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

end Green28R16.Case05x07K17

