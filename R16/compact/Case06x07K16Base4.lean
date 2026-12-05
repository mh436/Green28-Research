import Case06x07K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K16

theorem h3162 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p187 G) → (p381 G) → (¬p382 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3165 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p187 G) → (p382 G) → (¬p383 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3169 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p188 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3173 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p188 G) → (p473 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3179 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p189 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3192 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p190 G) → (p473 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3193 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p190 G) → (p367 G) → (¬p369 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3196 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p190 G) → (p369 G) → (¬p371 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3199 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p190 G) → (p371 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3204 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p191 G) → (p373 G) → (¬p375 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3207 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p191 G) → (p375 G) → (¬p377 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3210 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p191 G) → (p377 G) → (¬p379 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3213 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p191 G) → (p379 G) → (p476 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3216 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p192 G) → (p381 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3219 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p192 G) → (p382 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3221 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p192 G) → (p382 G) → (¬p383 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3222 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p192 G) → (p383 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3223 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p192 G) → (p476 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3224 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p192 G) → (p383 G) → (¬p384 G) → (p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3225 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p192 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3254 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p195 G) → (p377 G) → (¬p379 G) → (p478 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3257 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p195 G) → (p379 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3258 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p195 G) → (p480 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3268 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p196 G) → (p383 G) → (¬p384 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3270 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p196 G) → (p480 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3271 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p196 G) → (p384 G) → (p480 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3292 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p198 G) → (p484 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3303 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p199 G) → (p384 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3310 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p200 G) → (p485 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3314 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p200 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3322 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p201 G) → (p486 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3325 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p201 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3333 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p202 G) → (p490 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3335 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p202 G) → (p492 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3336 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p203 G) → (¬p389 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3337 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p203 G) → (p389 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3338 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p203 G) → (p413 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3351 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p204 G) → (p393 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3362 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p205 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3364 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p205 G) → (p397 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3367 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p205 G) → (p398 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3373 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p206 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3376 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p206 G) → (p401 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3379 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p206 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=3) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h3385 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p207 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3400 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p209 G) → (¬p393 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3403 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p209 G) → (p393 G) → (¬p394 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3406 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p209 G) → (p394 G) → (¬p395 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3455 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p214 G) → (¬p397 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3458 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p214 G) → (p397 G) → (¬p398 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3461 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p214 G) → (p398 G) → (¬p399 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3464 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p214 G) → (p399 G) → (¬p400 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3467 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p214 G) → (p400 G) → (p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3504 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p218 G) → (p401 G) → (¬p402 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3507 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p218 G) → (p402 G) → (¬p403 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3510 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p218 G) → (p403 G) → (¬p404 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3513 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p218 G) → (p404 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3518 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p219 G) → (p405 G) → (¬p406 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3521 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p219 G) → (p406 G) → (¬p407 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3524 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p219 G) → (p407 G) → (¬p408 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3541 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p221 G) → (p406 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3542 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p221 G) → (p430 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3543 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p221 G) → (p406 G) → (¬p407 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3545 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p221 G) → (p431 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3546 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p221 G) → (p407 G) → (¬p408 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3547 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p221 G) → (p408 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3548 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p221 G) → (p432 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3549 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p221 G) → (p408 G) → (p432 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3560 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p222 G) → (p411 G) → (¬p412 G) → (p432 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3571 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p223 G) → (p411 G) → (¬p412 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3574 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p223 G) → (p412 G) → (p436 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3576 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p224 G) → (p389 G) → (¬p390 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3587 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p225 G) → (¬p393 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3590 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p225 G) → (p393 G) → (¬p394 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3601 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p226 G) → (¬p397 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3643 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p230 G) → (p393 G) → (¬p394 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3646 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p230 G) → (p394 G) → (¬p395 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3657 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p231 G) → (p397 G) → (¬p398 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3663 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p231 G) → (p399 G) → (¬p400 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3701 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p235 G) → (p397 G) → (¬p398 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3704 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p235 G) → (p398 G) → (¬p399 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3707 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p235 G) → (p399 G) → (¬p400 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3715 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p236 G) → (p401 G) → (¬p402 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3718 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p236 G) → (p402 G) → (¬p403 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3721 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p236 G) → (p403 G) → (¬p404 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3724 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p236 G) → (p404 G) → (p452 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3732 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p237 G) → (p406 G) → (¬p407 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3735 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p237 G) → (p407 G) → (¬p408 G) → (p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3745 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p238 G) → (p410 G) → (¬p411 G) → (p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3755 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p239 G) → (p403 G) → (¬p404 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3758 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p239 G) → (p404 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3766 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p240 G) → (p406 G) → (¬p407 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3769 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p240 G) → (p407 G) → (¬p408 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3772 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p240 G) → (p408 G) → (p456 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3809 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p243 G) → (p412 G) → (p460 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3824 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p245 G) → (p390 G) → (¬p391 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3827 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p245 G) → (p391 G) → (¬p392 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3830 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p245 G) → (p392 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3834 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p246 G) → (p393 G) → (¬p394 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3837 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p246 G) → (p394 G) → (¬p395 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3840 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p246 G) → (p395 G) → (¬p396 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3843 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p246 G) → (p396 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3845 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p247 G) → (¬p397 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3848 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p247 G) → (p397 G) → (¬p398 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3851 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p247 G) → (p398 G) → (¬p399 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3854 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p247 G) → (p399 G) → (¬p400 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3857 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p247 G) → (p400 G) → (p472 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3859 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p248 G) → (¬p401 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3862 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p248 G) → (p401 G) → (¬p402 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3865 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p248 G) → (p402 G) → (¬p403 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3868 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p248 G) → (p403 G) → (¬p404 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3872 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p249 G) → (¬p405 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3875 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p249 G) → (p405 G) → (¬p406 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3878 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p249 G) → (p406 G) → (¬p407 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3887 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p250 G) → (p409 G) → (¬p410 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3895 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p251 G) → (p473 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3898 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p251 G) → (p474 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3906 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p252 G) → (p398 G) → (¬p399 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3908 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p252 G) → (p474 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3909 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p252 G) → (p399 G) → (¬p400 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3911 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p252 G) → (p475 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3912 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p252 G) → (p400 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3917 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p253 G) → (p401 G) → (¬p402 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3918 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p253 G) → (p402 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3919 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p253 G) → (p474 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3920 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p253 G) → (p402 G) → (¬p403 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3921 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p253 G) → (p403 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3922 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p253 G) → (p475 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3923 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p253 G) → (p403 G) → (¬p404 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3926 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p253 G) → (p404 G) → (p476 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3934 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p254 G) → (p406 G) → (¬p407 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3936 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p254 G) → (p476 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3937 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p254 G) → (p407 G) → (¬p408 G) → (p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3938 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p254 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3945 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p255 G) → (p410 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3947 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p255 G) → (p410 G) → (¬p411 G) → (p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3949 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p255 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3979 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p258 G) → (p406 G) → (¬p407 G) → (p478 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3982 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p258 G) → (p407 G) → (¬p408 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3983 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p258 G) → (p408 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3984 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p258 G) → (p480 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3985 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p258 G) → (p408 G) → (p480 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3993 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p259 G) → (p410 G) → (¬p411 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3996 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p259 G) → (p411 G) → (¬p412 G) → (p480 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4019 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p261 G) → (p408 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4032 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p262 G) → (p484 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4033 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p262 G) → (p412 G) → (p484 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4041 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p263 G) → (p486 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4044 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p263 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4055 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p264 G) → (p412 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4056 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p264 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4066 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p265 G) → (p491 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4067 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p265 G) → (p492 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4068 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p266 G) → (¬p417 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4071 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p266 G) → (p417 G) → (¬p418 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4082 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p267 G) → (¬p421 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4132 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p272 G) → (¬p421 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4135 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p272 G) → (p421 G) → (¬p422 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4138 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p272 G) → (p422 G) → (¬p423 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4141 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p272 G) → (p423 G) → (¬p424 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4146 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p273 G) → (¬p425 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4149 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p273 G) → (p425 G) → (¬p426 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4152 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p273 G) → (p426 G) → (¬p427 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4181 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p276 G) → (¬p448 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4187 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p277 G) → (¬p425 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h4190 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p277 G) → (p425 G) → (¬p426 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4193 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p277 G) → (p426 G) → (¬p427 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4196 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p277 G) → (p427 G) → (¬p428 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4204 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p278 G) → (p429 G) → (¬p430 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4207 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p278 G) → (p430 G) → (¬p431 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4210 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p278 G) → (p431 G) → (¬p432 G) → (p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4220 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p279 G) → (p434 G) → (¬p435 G) → (p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4230 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p280 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4231 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p280 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4239 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p281 G) → (p430 G) → (¬p431 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4242 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p281 G) → (p431 G) → (¬p432 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4245 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p281 G) → (p432 G) → (p456 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4253 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p282 G) → (p434 G) → (¬p435 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4256 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p282 G) → (p435 G) → (¬p436 G) → (p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4267 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p283 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4278 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p284 G) → (p435 G) → (¬p436 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4281 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p284 G) → (p436 G) → (p460 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4293 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p285 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4303 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p286 G) → (p439 G) → (¬p440 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4304 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p286 G) → (p440 G) → (¬p464 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4305 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p286 G) → (p464 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4306 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p286 G) → (p440 G) → (p464 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4308 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p287 G) → (p417 G) → (¬p418 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4311 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p287 G) → (p418 G) → (¬p419 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4314 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p287 G) → (p419 G) → (¬p420 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4317 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p287 G) → (p420 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4319 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p288 G) → (¬p421 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4322 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p288 G) → (p421 G) → (¬p422 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4325 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p288 G) → (p422 G) → (¬p423 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4328 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p288 G) → (p423 G) → (¬p424 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4331 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p288 G) → (p424 G) → (p472 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4333 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p289 G) → (¬p425 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4336 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p289 G) → (p425 G) → (¬p426 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4339 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p289 G) → (p426 G) → (¬p427 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4342 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p289 G) → (p427 G) → (¬p428 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4346 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p290 G) → (¬p429 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4349 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p290 G) → (p429 G) → (¬p430 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4352 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p290 G) → (p430 G) → (¬p431 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4358 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p291 G) → (¬p433 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4361 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p291 G) → (p433 G) → (¬p434 G) → (p472 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4377 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p293 G) → (p473 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4378 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p293 G) → (p422 G) → (¬p423 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4380 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p293 G) → (p474 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4381 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p293 G) → (p423 G) → (¬p424 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4384 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p293 G) → (p424 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4388 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p294 G) → (p473 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4390 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p294 G) → (p426 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4391 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p294 G) → (p474 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4392 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p294 G) → (p426 G) → (¬p427 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4393 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p294 G) → (p427 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4394 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p294 G) → (p475 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4395 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p294 G) → (p427 G) → (¬p428 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4398 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p294 G) → (p428 G) → (p476 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4401 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p295 G) → (p429 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4403 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p295 G) → (p429 G) → (¬p430 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4404 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p295 G) → (p430 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4406 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p295 G) → (p430 G) → (¬p431 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4407 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p295 G) → (p431 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4409 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p295 G) → (p431 G) → (¬p432 G) → (p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4410 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p295 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4417 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p296 G) → (p434 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4419 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p296 G) → (p434 G) → (¬p435 G) → (p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4421 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p296 G) → (p436 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4426 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p297 G) → (p437 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4429 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p297 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=5) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4442 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p298 G) → (p428 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4453 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p299 G) → (p431 G) → (¬p432 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4456 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p299 G) → (p432 G) → (p480 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4464 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p300 G) → (p434 G) → (¬p435 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4467 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p300 G) → (p435 G) → (¬p436 G) → (p480 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4478 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p301 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4501 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p303 G) → (p435 G) → (¬p436 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4504 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p303 G) → (p436 G) → (p484 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4515 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p304 G) → (p439 G) → (¬p440 G) → (p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4516 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p304 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

end Green28R16.Case06x07K16

