import Case05x07K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h3213 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p375 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3214 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p136 G) → (p295 G) → (¬p297 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3215 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p297 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3216 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p376 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3217 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p136 G) → (p297 G) → (¬p299 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p299 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3219 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p377 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3220 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p136 G) → (p299 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3221 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p136 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3226 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p302 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3229 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p303 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3230 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p375 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3231 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p137 G) → (p303 G) → (¬p304 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3232 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p304 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3233 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p376 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3234 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p137 G) → (p304 G) → (¬p305 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3235 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p305 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3236 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p377 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3237 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p137 G) → (p305 G) → (¬p306 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3238 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p306 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3239 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p137 G) → (p378 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3240 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p137 G) → (p306 G) → (p378 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3243 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p302 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3244 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p379 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3246 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p303 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3247 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p380 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3248 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p138 G) → (p303 G) → (¬p304 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3249 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p304 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3250 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p381 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3251 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p138 G) → (p304 G) → (¬p305 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3252 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p305 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3253 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p382 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3254 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p138 G) → (p305 G) → (¬p306 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3255 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p306 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3256 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p383 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3257 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p138 G) → (p306 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3258 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p138 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3261 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p139 G) → (p243 G) → (¬p245 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3264 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p139 G) → (p245 G) → (¬p247 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3267 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p139 G) → (p247 G) → (¬p249 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3277 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p140 G) → (p253 G) → (¬p255 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3280 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p140 G) → (p255 G) → (¬p257 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3283 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p140 G) → (p257 G) → (¬p259 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3286 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p140 G) → (p259 G) → (¬p261 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3292 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p140 G) → (p263 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3294 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (¬p265 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3297 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p265 G) → (¬p267 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3300 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p267 G) → (¬p269 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3303 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p269 G) → (¬p271 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3306 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p271 G) → (¬p273 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3309 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p273 G) → (¬p275 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3312 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p141 G) → (p275 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3314 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (¬p277 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3317 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (p277 G) → (¬p279 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3320 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (p279 G) → (¬p281 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3323 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (p281 G) → (¬p283 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3326 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (p283 G) → (¬p285 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3329 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p142 G) → (p285 G) → (¬p287 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3333 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p143 G) → (¬p289 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3336 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p143 G) → (p289 G) → (¬p291 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3339 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p143 G) → (p291 G) → (¬p293 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3342 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p143 G) → (p293 G) → (¬p295 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3345 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p143 G) → (p295 G) → (¬p297 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3354 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p144 G) → (p301 G) → (¬p302 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3357 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p144 G) → (p302 G) → (¬p303 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3360 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p144 G) → (p303 G) → (¬p304 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3364 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3365 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3368 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p397 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3369 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p145 G) → (p257 G) → (¬p259 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3371 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p398 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3372 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p145 G) → (p259 G) → (¬p261 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3373 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p261 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3374 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p399 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3376 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p263 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3377 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p400 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3379 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3380 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p145 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3381 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3382 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p265 G) → (¬p267 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3383 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p267 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3384 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p397 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3385 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p267 G) → (¬p269 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3386 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p269 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3387 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p398 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3388 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p269 G) → (¬p271 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3389 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p271 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3390 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p399 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3391 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p271 G) → (¬p273 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3392 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p273 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3393 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p400 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3394 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p273 G) → (¬p275 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3396 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p401 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3397 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p146 G) → (p275 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3398 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p146 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3400 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p277 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3401 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p397 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3402 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p277 G) → (¬p279 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3403 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p279 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3404 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p398 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3405 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p279 G) → (¬p281 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3406 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p281 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3407 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p399 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3408 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p281 G) → (¬p283 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3409 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p283 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3410 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p400 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3411 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p283 G) → (¬p285 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3412 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p285 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3413 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p401 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3414 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p285 G) → (¬p287 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3415 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p287 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3416 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p147 G) → (p402 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3417 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p147 G) → (p287 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3420 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p289 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3421 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p398 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3422 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p148 G) → (p289 G) → (¬p291 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3423 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p291 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3424 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p399 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3425 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p148 G) → (p291 G) → (¬p293 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3426 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p293 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3427 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p400 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3428 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p148 G) → (p293 G) → (¬p295 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3429 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p295 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3430 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p401 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3431 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p148 G) → (p295 G) → (¬p297 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3432 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p297 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3433 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p402 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3434 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p148 G) → (p297 G) → (¬p299 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3435 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p148 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3437 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3439 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p301 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3440 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p399 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3442 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p302 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3443 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p400 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3444 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p149 G) → (p302 G) → (¬p303 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3445 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p303 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3446 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p401 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3447 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p149 G) → (p303 G) → (¬p304 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3448 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p304 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3449 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p402 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3450 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p149 G) → (p304 G) → (¬p305 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3451 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3452 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p149 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3453 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3454 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3457 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p403 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3460 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p404 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3461 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p150 G) → (p271 G) → (¬p273 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3462 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p273 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3463 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p405 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3464 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p150 G) → (p273 G) → (¬p275 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3466 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p406 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3467 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p150 G) → (p275 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3468 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3469 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p150 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3473 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p403 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3475 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p281 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3476 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p404 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3477 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p151 G) → (p281 G) → (¬p283 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3478 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p283 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3479 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p405 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3480 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p151 G) → (p283 G) → (¬p285 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3481 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p285 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3482 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p406 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3483 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p151 G) → (p285 G) → (¬p287 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3484 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p287 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3485 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p407 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3486 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p151 G) → (p287 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3487 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p151 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3493 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p404 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3494 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p152 G) → (p291 G) → (¬p293 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3495 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p293 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3496 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p405 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3497 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p152 G) → (p293 G) → (¬p295 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3498 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p295 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3499 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p406 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3500 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p152 G) → (p295 G) → (¬p297 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3501 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p297 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3502 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p407 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3503 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p152 G) → (p297 G) → (¬p299 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3504 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p299 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3505 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p152 G) → (p408 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3506 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p152 G) → (p299 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3509 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p301 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3512 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p302 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3513 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p405 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3515 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p303 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3516 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p406 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3517 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p153 G) → (p303 G) → (¬p304 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3518 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p304 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3519 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p407 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3520 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p153 G) → (p304 G) → (¬p305 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3521 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p305 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3522 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p408 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3523 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p153 G) → (p305 G) → (¬p306 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3524 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p153 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3525 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3526 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3529 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p409 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3530 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p154 G) → (p281 G) → (¬p283 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3532 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p410 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3533 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p154 G) → (p283 G) → (¬p285 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3534 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p285 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3535 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p411 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3536 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p154 G) → (p285 G) → (¬p287 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3538 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p412 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3540 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3541 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p154 G) → (p414 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3548 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p410 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3549 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p155 G) → (p293 G) → (¬p295 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3550 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p295 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3551 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p411 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3552 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p155 G) → (p295 G) → (¬p297 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3553 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p297 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3554 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p412 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3555 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p155 G) → (p297 G) → (¬p299 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3556 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p299 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3557 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p413 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3558 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p155 G) → (p299 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3559 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p155 G) → (p414 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3564 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p302 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3567 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p303 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3568 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p411 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3569 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p156 G) → (p303 G) → (¬p304 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3570 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p304 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3571 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p412 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3572 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p156 G) → (p304 G) → (¬p305 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3573 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p305 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3574 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p413 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3575 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p156 G) → (p305 G) → (¬p306 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3576 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p306 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3577 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p156 G) → (p414 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3578 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p156 G) → (p306 G) → (p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3580 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (¬p291 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3583 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p415 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p416 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3589 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p417 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3592 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p418 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3593 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p157 G) → (p299 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3594 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p419 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x07K17

