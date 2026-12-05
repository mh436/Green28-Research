import Case06x07K17Base10

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h5296 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p291 G) → (p459 G) → (¬p460 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5299 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p291 G) → (p460 G) → (¬p461 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5315 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (¬p444 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h5318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (p509 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h5319 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p293 G) → (p445 G) → (¬p446 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5321 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (p510 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5322 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p293 G) → (p446 G) → (¬p447 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5324 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (p511 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5325 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p293 G) → (p447 G) → (¬p448 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5327 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (p512 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5328 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p293 G) → (p448 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5329 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p293 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5332 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p509 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h5333 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p294 G) → (p449 G) → (¬p450 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5334 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p450 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5335 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p510 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5336 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p294 G) → (p450 G) → (¬p451 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5337 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p451 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5338 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p511 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5339 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p294 G) → (p451 G) → (¬p452 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5340 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p452 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5341 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p512 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5342 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p294 G) → (p452 G) → (¬p453 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5343 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p453 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p294 G) → (p513 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5345 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p294 G) → (p453 G) → (p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5348 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p454 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p295 G) → (p454 G) → (¬p455 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5351 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p455 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5353 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p295 G) → (p455 G) → (¬p456 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5354 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p456 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5355 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p512 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5356 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p295 G) → (p456 G) → (¬p457 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5357 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p457 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5358 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p513 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5359 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p295 G) → (p457 G) → (¬p458 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5360 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p295 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5367 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p296 G) → (p460 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5369 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p296 G) → (p460 G) → (¬p461 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5370 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p296 G) → (p461 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5372 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p296 G) → (p461 G) → (¬p462 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5373 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p296 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5374 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p296 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5379 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p297 G) → (p464 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5382 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p297 G) → (p465 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5385 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p297 G) → (p466 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5386 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p297 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5387 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p297 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5394 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p298 G) → (p515 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5397 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p298 G) → (p516 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5398 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p298 G) → (p452 G) → (¬p453 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5400 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p298 G) → (p517 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5402 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p298 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5409 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p299 G) → (p455 G) → (¬p456 G) → (p515 G) → (¬p516 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5410 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p299 G) → (p456 G) → (¬p516 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5412 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p299 G) → (p456 G) → (¬p457 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5414 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p299 G) → (p517 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5415 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p299 G) → (p457 G) → (¬p458 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5417 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p299 G) → (p518 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5418 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p299 G) → (p458 G) → (p518 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5429 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p300 G) → (p461 G) → (¬p462 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5432 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p300 G) → (p462 G) → (¬p463 G) → (p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5433 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p300 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5443 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p301 G) → (p466 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5445 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p301 G) → (p466 G) → (¬p467 G) → (p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5446 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p301 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5457 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p302 G) → (p521 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5458 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p302 G) → (p457 G) → (¬p458 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5460 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p302 G) → (p522 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5461 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p302 G) → (p458 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5462 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p302 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5475 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p303 G) → (p462 G) → (¬p463 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5478 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p303 G) → (p463 G) → (p523 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5489 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p304 G) → (p466 G) → (¬p467 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5490 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p304 G) → (p467 G) → (¬p523 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5492 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p304 G) → (p467 G) → (¬p468 G) → (p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5493 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p304 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5506 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p305 G) → (p527 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5507 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p305 G) → (p463 G) → (p527 G) → (¬p528 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5508 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p305 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5520 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p306 G) → (p527 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5522 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p306 G) → (p468 G) → (¬p528 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5523 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p306 G) → (p528 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5524 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p306 G) → (p468 G) → (p528 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5537 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p307 G) → (p532 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5538 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p307 G) → (p468 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5539 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p307 G) → (p533 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5540 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (¬p474 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h5543 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (p474 G) → (¬p475 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5546 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (p475 G) → (¬p476 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5549 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (p476 G) → (¬p477 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5552 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (p477 G) → (¬p478 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5555 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p308 G) → (p478 G) → (p508 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5557 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p309 G) → (¬p479 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5560 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p309 G) → (p479 G) → (¬p480 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5563 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p309 G) → (p480 G) → (¬p481 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5566 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p309 G) → (p481 G) → (¬p482 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5569 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p309 G) → (p482 G) → (¬p483 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5573 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p310 G) → (¬p484 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5576 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p310 G) → (p484 G) → (¬p485 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5579 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p310 G) → (p485 G) → (¬p486 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5582 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p310 G) → (p486 G) → (¬p487 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5594 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p311 G) → (p490 G) → (¬p491 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5623 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p509 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h5624 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p314 G) → (p479 G) → (¬p480 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5625 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p480 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5626 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p510 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5627 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p314 G) → (p480 G) → (¬p481 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5628 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p481 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5629 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p511 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5630 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p314 G) → (p481 G) → (¬p482 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5631 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p482 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5632 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p512 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5633 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p314 G) → (p482 G) → (¬p483 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5634 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p483 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5635 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p314 G) → (p513 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5636 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p314 G) → (p483 G) → (p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5639 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p484 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5641 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p315 G) → (p484 G) → (¬p485 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5642 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p485 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5644 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p315 G) → (p485 G) → (¬p486 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5645 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p486 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5647 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p315 G) → (p486 G) → (¬p487 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5648 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p487 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5649 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p513 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5650 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p315 G) → (p487 G) → (¬p488 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5651 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p315 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5658 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p316 G) → (p490 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5661 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p316 G) → (p491 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5664 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p316 G) → (p492 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5665 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p316 G) → (p493 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5670 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p317 G) → (p494 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5673 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p317 G) → (p495 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5676 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p317 G) → (p496 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5677 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p317 G) → (p497 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5678 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p317 G) → (p498 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5682 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p318 G) → (¬p512 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 (level_lo (i:=4) (j:=6) (n:=10) G (by decide) (by decide) (by decide)) v1

theorem h5684 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p318 G) → (p499 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5687 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p318 G) → (p500 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5688 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p318 G) → (p501 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5689 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p318 G) → (p502 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5696 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p515 G) → (¬p485 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5698 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p486 G) → (¬p516 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5699 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p516 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5700 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p319 G) → (p486 G) → (¬p487 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5702 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p517 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5703 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p319 G) → (p487 G) → (¬p488 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5704 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p488 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5705 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p319 G) → (p518 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5706 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p319 G) → (p488 G) → (p518 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5720 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p320 G) → (p492 G) → (¬p493 G) → (p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5731 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p321 G) → (p496 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5734 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p321 G) → (p497 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5743 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p322 G) → (p500 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5746 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p322 G) → (p501 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5747 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p322 G) → (p502 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5748 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p322 G) → (p503 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=5) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5761 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p323 G) → (p492 G) → (¬p493 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5764 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p323 G) → (p493 G) → (p523 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5776 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p324 G) → (p497 G) → (¬p523 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5778 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p324 G) → (p497 G) → (¬p498 G) → (p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5779 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p324 G) → (p498 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5789 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p325 G) → (p501 G) → (¬p523 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5792 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p325 G) → (p502 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5793 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p325 G) → (p503 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=5) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5805 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p326 G) → (p527 G) → (¬p497 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5806 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p326 G) → (p497 G) → (¬p498 G) → (p527 G) → (¬p528 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5807 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p326 G) → (p498 G) → (¬p528 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5808 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p326 G) → (p528 G) → (¬p498 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5809 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p326 G) → (p498 G) → (p528 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5821 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p327 G) → (p502 G) → (¬p528 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5824 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p327 G) → (p503 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=5) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5835 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p328 G) → (p502 G) → (¬p532 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5836 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p328 G) → (p532 G) → (¬p502 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5838 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p328 G) → (p503 G) → (¬p533 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h5839 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p328 G) → (p533 G) → (¬p503 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h5840 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p328 G) → (p503 G) → (p533 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=6) (k:=5) (l:=5) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=6) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=5) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h5841 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5842 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5843 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5844 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5845 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5846 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5847 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5848 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5849 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5850 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5851 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5852 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5853 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5854 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5855 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 4 + G.y 2 = G.x 5 + G.y 1) → (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5856 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5857 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5858 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5859 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5860 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5861 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 4)) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5862 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_5 := G.xStrict (i:=1) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5865 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5866 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5867 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5868 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5869 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 4 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5870 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5871 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5872 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5873 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5874 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5875 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (¬ (G.x 1 + G.y 6 = G.x 5 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5876 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5877 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5878 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5880 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5882 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 4 + G.y 2) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5883 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 1 + G.y 5 = G.x 3 + G.y 3)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5884 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5885 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5886 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h5887 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 4 + G.y 1)) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5888 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5889 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (¬ (G.x 1 + G.y 6 = G.x 5 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5890 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h5891 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5892 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5894 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5896 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 4 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5897 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5898 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 4)) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5899 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5901 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 3) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5902 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (¬ (G.x 0 + G.y 6 = G.x 5 + G.y 1)) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5904 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5905 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 5 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 5)) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5906 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 5 + G.y 2) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5908 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5909 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5910 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5911 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5912 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case06x07K17

