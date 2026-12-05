import Case06x06K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h2965 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p119 G) → (p272 G) → (¬p274 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2966 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p274 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2967 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p384 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2968 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p119 G) → (p274 G) → (¬p276 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p276 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2970 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p385 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2973 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p119 G) → (p386 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2976 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p120 G) → (¬p280 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2977 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p280 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2978 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p382 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2979 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p120 G) → (p280 G) → (¬p282 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2980 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p282 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2981 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p383 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2982 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p120 G) → (p282 G) → (¬p284 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2983 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p284 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2984 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p384 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2985 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p120 G) → (p284 G) → (¬p286 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2986 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p286 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2987 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p385 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2988 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p120 G) → (p286 G) → (¬p288 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2989 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p288 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2990 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p386 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2992 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p120 G) → (p290 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2995 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2996 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p121 G) → (¬p292 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2997 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p292 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2998 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p383 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2999 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p121 G) → (p292 G) → (¬p294 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3000 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p294 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3001 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p384 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3002 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p121 G) → (p294 G) → (¬p296 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3003 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p296 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3004 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p385 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3005 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p121 G) → (p296 G) → (¬p298 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3006 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p298 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3007 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p386 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3008 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p121 G) → (p298 G) → (¬p300 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3009 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p300 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3012 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p121 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3013 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3014 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3016 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p304 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3018 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p122 G) → (p304 G) → (¬p305 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3019 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p305 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3020 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p385 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3021 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p122 G) → (p305 G) → (¬p306 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3022 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p306 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3023 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p386 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3024 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p122 G) → (p306 G) → (¬p307 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3025 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p307 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3028 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p308 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3029 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p122 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3030 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3031 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3032 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p123 G) → (p270 G) → (¬p272 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3034 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p388 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3035 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p123 G) → (p272 G) → (¬p274 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3037 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p389 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p123 G) → (p274 G) → (¬p276 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3040 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p390 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3041 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p123 G) → (p276 G) → (¬p278 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3043 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p391 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3044 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p123 G) → (p278 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3045 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3046 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p123 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3047 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3048 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p280 G) → (¬p282 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3049 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p282 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3050 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p388 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3051 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p282 G) → (¬p284 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3052 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p284 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3053 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p389 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3054 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p284 G) → (¬p286 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3055 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p286 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p390 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3057 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p286 G) → (¬p288 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3058 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p288 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3059 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p391 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3060 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p288 G) → (¬p290 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3061 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p290 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3062 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p392 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3063 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p124 G) → (p290 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3064 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p124 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3065 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (¬p292 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3066 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p292 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3067 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p388 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3068 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p292 G) → (¬p294 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3069 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p294 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3070 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p389 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3071 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p294 G) → (¬p296 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3072 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p296 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3073 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p390 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3074 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p296 G) → (¬p298 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3075 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p298 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3076 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p391 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3077 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p298 G) → (¬p300 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3078 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p300 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3079 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p392 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3080 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p300 G) → (¬p302 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3081 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p302 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3082 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p125 G) → (p393 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3083 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p125 G) → (p302 G) → (p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3084 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3086 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p304 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3088 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p126 G) → (p304 G) → (¬p305 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3089 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p305 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3090 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p390 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3091 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p126 G) → (p305 G) → (¬p306 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3092 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p306 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p391 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3094 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p126 G) → (p306 G) → (¬p307 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p307 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p392 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3097 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p126 G) → (p307 G) → (¬p308 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p308 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p393 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p126 G) → (p308 G) → (¬p309 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3101 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p126 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3102 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3103 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3106 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p394 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3107 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p127 G) → (p284 G) → (¬p286 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3108 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p286 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3109 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p395 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3110 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p127 G) → (p286 G) → (¬p288 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3112 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p396 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3113 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p127 G) → (p288 G) → (¬p290 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3114 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p290 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3115 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p397 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3116 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p127 G) → (p290 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3117 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3118 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p127 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3122 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p394 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3123 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p128 G) → (p294 G) → (¬p296 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3124 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p296 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3125 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p395 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3126 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p128 G) → (p296 G) → (¬p298 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3127 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p298 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3128 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p396 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3129 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p128 G) → (p298 G) → (¬p300 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3130 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p300 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3131 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p397 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3132 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p128 G) → (p300 G) → (¬p302 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3133 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p302 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3134 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p398 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3135 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p128 G) → (p302 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3136 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p128 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3138 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p304 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3141 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p305 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3144 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p306 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3145 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p396 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3146 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p129 G) → (p306 G) → (¬p307 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3147 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p307 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3148 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p397 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3149 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p129 G) → (p307 G) → (¬p308 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3150 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p308 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3151 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p398 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3152 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p129 G) → (p308 G) → (¬p309 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3153 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p309 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3154 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p129 G) → (p399 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3155 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p129 G) → (p309 G) → (p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3157 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3160 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p400 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3163 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p401 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3165 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p300 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3166 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p402 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3167 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p130 G) → (p300 G) → (¬p302 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3168 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p302 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3169 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p403 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3170 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p130 G) → (p302 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3171 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3172 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p130 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3176 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p400 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3178 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p306 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3179 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p401 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3180 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p131 G) → (p306 G) → (¬p307 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3181 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p307 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3182 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p402 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3183 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p131 G) → (p307 G) → (¬p308 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3184 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p308 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3185 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p403 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3186 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p131 G) → (p308 G) → (¬p309 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3187 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p309 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3188 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p404 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3189 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p131 G) → (p309 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3190 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p131 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3192 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3195 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p406 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3198 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p407 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3201 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p408 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3202 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p132 G) → (p308 G) → (¬p309 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3204 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p409 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3205 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p132 G) → (p309 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3206 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p410 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3207 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p132 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3211 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p133 G) → (p260 G) → (¬p262 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3226 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p134 G) → (p270 G) → (¬p272 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3229 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p134 G) → (p272 G) → (¬p274 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3232 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p134 G) → (p274 G) → (¬p276 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3235 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p134 G) → (p276 G) → (¬p278 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3238 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p134 G) → (p278 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3242 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p280 G) → (¬p282 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3245 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p282 G) → (¬p284 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3248 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p284 G) → (¬p286 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3251 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p286 G) → (¬p288 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3254 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p288 G) → (¬p290 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3257 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p135 G) → (p290 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3259 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (¬p292 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3262 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p292 G) → (¬p294 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3265 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p294 G) → (¬p296 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3268 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p296 G) → (¬p298 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3271 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p298 G) → (¬p300 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3274 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p300 G) → (¬p302 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3277 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p136 G) → (p302 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3282 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p137 G) → (p304 G) → (¬p305 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3285 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p137 G) → (p305 G) → (¬p306 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3288 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p137 G) → (p306 G) → (¬p307 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3291 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p137 G) → (p307 G) → (¬p308 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3294 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p137 G) → (p308 G) → (¬p309 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3296 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3297 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3298 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3301 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p424 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3304 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p425 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3307 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p426 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3309 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3310 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3311 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p138 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3312 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3313 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3315 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p284 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3316 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p424 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3318 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p286 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3319 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p425 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3320 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p139 G) → (p286 G) → (¬p288 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3321 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p288 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3322 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p426 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3323 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p139 G) → (p288 G) → (¬p290 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3324 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p290 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3325 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p427 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case06x06K17

