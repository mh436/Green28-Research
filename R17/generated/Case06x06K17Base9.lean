import Case06x06K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h3326 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p139 G) → (p290 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3327 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3328 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p139 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3334 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p296 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3335 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p425 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3336 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p140 G) → (p296 G) → (¬p298 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3337 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p298 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3338 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p426 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3339 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p140 G) → (p298 G) → (¬p300 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3340 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p300 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3341 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p427 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3342 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p140 G) → (p300 G) → (¬p302 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3343 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p302 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3344 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p428 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3345 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p140 G) → (p302 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3346 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p140 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3351 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p305 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3352 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p425 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3354 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p306 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3355 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p426 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3356 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p141 G) → (p306 G) → (¬p307 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3357 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p307 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3358 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p427 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3359 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p141 G) → (p307 G) → (¬p308 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3360 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p308 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3361 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p428 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3362 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p141 G) → (p308 G) → (¬p309 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3363 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p309 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3364 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p141 G) → (p429 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3365 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p141 G) → (p309 G) → (p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3366 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3367 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3368 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3371 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p430 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3374 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p431 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3377 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p432 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3379 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3380 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p434 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3381 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p142 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3386 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p430 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3389 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p431 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3390 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p143 G) → (p298 G) → (¬p300 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3391 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p300 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3392 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p432 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3393 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p143 G) → (p300 G) → (¬p302 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3395 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p433 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3396 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p143 G) → (p302 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3397 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p434 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3398 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p143 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3402 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p430 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3408 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p432 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3409 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p144 G) → (p307 G) → (¬p308 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3410 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p308 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3411 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p433 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3412 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p144 G) → (p308 G) → (¬p309 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3413 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p309 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3414 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p434 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3415 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p144 G) → (p309 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3416 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p144 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3418 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3419 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3422 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p436 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3425 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p437 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3426 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p145 G) → (p300 G) → (¬p302 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3428 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p438 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3429 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p145 G) → (p302 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3430 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p439 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3431 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3432 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p145 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3434 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3437 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p436 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3438 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p146 G) → (p306 G) → (¬p307 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3440 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p437 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3443 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p438 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3444 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p146 G) → (p308 G) → (¬p309 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3445 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p309 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3446 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p439 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3447 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p146 G) → (p309 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3448 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3449 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p146 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3451 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3455 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p442 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3458 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p443 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3461 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p444 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3462 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p147 G) → (p309 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3463 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3464 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p446 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3465 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p147 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3466 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p148 G) → (¬p316 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3467 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p316 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3468 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p346 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3469 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p148 G) → (p316 G) → (¬p317 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3470 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p317 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3471 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p347 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3472 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p148 G) → (p317 G) → (¬p318 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3473 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p318 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3474 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p348 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3475 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p148 G) → (p318 G) → (¬p319 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3476 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p319 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3477 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p349 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3478 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p148 G) → (p319 G) → (¬p320 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3480 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p148 G) → (p350 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3485 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3486 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p149 G) → (¬p322 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3487 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p322 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3488 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p347 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3489 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p149 G) → (p322 G) → (¬p323 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3490 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p323 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3491 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p348 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3492 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p149 G) → (p323 G) → (¬p324 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3493 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p324 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3494 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p349 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3495 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p149 G) → (p324 G) → (¬p325 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3496 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p325 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3498 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p149 G) → (p325 G) → (¬p326 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3499 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p149 G) → (p326 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3503 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3504 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3505 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p150 G) → (¬p328 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3506 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p328 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3507 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p348 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3508 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p150 G) → (p328 G) → (¬p329 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p329 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p349 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p150 G) → (p329 G) → (¬p330 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3512 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p330 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3513 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p350 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3515 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p331 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3518 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p150 G) → (p332 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3520 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3521 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3522 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3523 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p151 G) → (¬p334 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3524 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p334 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3525 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p349 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3527 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p335 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3530 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p336 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3533 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p337 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3534 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p338 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3535 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p151 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3537 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3538 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3539 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3541 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p340 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3544 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p341 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3547 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3548 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3549 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3550 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p152 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3551 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (¬p322 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3552 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p322 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3553 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p352 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3554 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p322 G) → (¬p323 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3555 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p323 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3556 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p353 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3557 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p323 G) → (¬p324 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3558 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p324 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3559 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p354 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3560 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p324 G) → (¬p325 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3561 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p325 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3562 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p355 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3563 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p325 G) → (¬p326 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3564 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p326 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3565 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p356 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3566 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p326 G) → (¬p327 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3567 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p153 G) → (p327 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3569 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p153 G) → (p327 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3570 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3571 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (¬p328 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3572 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p328 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3573 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p353 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3574 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (p328 G) → (¬p329 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3575 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p329 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3576 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p354 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3577 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (p329 G) → (¬p330 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3578 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p330 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3579 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p355 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3580 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (p330 G) → (¬p331 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3581 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p331 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3582 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p356 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3583 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (p331 G) → (¬p332 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3584 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p332 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3585 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p357 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p154 G) → (p332 G) → (¬p333 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3587 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p154 G) → (p333 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3588 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3589 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (¬p353 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3591 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p334 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3592 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p354 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3593 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p155 G) → (p334 G) → (¬p335 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3594 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p335 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3595 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p355 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3596 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p155 G) → (p335 G) → (¬p336 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3597 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p336 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3598 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p356 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3599 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p155 G) → (p336 G) → (¬p337 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3600 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p337 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3603 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p338 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3604 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p155 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3606 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (¬p353 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3607 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3609 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p340 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3612 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p341 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3615 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p342 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3618 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3619 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3620 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p156 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3622 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p328 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3623 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p358 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3624 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p328 G) → (¬p329 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3625 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p329 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3626 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p359 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3627 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p329 G) → (¬p330 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3628 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p330 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3629 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p360 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3630 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p330 G) → (¬p331 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3631 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p331 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3632 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p361 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3633 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p331 G) → (¬p332 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3634 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p332 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3635 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p362 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3636 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p332 G) → (¬p333 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3637 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p333 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3638 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p157 G) → (p363 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3639 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p157 G) → (p333 G) → (p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3640 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3642 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p334 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3644 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p158 G) → (p334 G) → (¬p335 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3645 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p335 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3646 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p360 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3647 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p158 G) → (p335 G) → (¬p336 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3648 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p336 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3649 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p361 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3650 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p158 G) → (p336 G) → (¬p337 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3651 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p337 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3652 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p362 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3653 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p158 G) → (p337 G) → (¬p338 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3654 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p338 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3655 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p363 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3656 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p158 G) → (p338 G) → (¬p339 G) → (p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case06x06K17

