import Case06x07K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h4312 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (p405 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4313 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (p469 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4314 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p224 G) → (p405 G) → (¬p406 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4315 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (p406 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4316 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (p470 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4317 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p224 G) → (p406 G) → (¬p407 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (p407 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4325 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p225 G) → (¬p409 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4326 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p225 G) → (p409 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4327 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p225 G) → (p469 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4328 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p225 G) → (p409 G) → (¬p410 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4329 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p225 G) → (p410 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4330 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p225 G) → (p470 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4331 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p225 G) → (p410 G) → (¬p411 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4332 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p225 G) → (p411 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4334 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p225 G) → (p411 G) → (¬p412 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4337 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p225 G) → (p412 G) → (¬p413 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4341 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4342 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p226 G) → (¬p414 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4343 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p414 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p470 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4345 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p226 G) → (p414 G) → (¬p415 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4346 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p415 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4347 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p471 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4348 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p226 G) → (p415 G) → (¬p416 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4349 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p416 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p226 G) → (p472 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4351 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p226 G) → (p416 G) → (¬p417 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4356 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4357 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4358 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p227 G) → (¬p419 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4359 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (p419 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4362 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (p420 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4365 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (p421 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4368 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p227 G) → (p422 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4370 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4371 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4372 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4374 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (p424 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4377 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (p425 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4381 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p228 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4385 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p229 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4386 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p229 G) → (¬p472 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4391 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p229 G) → (p430 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4395 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (¬p409 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4397 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p410 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4398 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p474 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4400 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p411 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4401 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p475 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4402 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p230 G) → (p411 G) → (¬p412 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4403 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p412 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4404 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p476 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4407 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p230 G) → (p477 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4408 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p230 G) → (p413 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4410 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (¬p414 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4411 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p414 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4412 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p474 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4413 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (p414 G) → (¬p415 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4414 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p415 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4415 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p475 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4416 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (p415 G) → (¬p416 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4417 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p416 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4418 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p476 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4419 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (p416 G) → (¬p417 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4420 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p417 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4421 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p477 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4422 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (p417 G) → (¬p418 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4423 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p418 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4424 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p231 G) → (p478 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4425 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p231 G) → (p418 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4426 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4428 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p419 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4430 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p232 G) → (p419 G) → (¬p420 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4431 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p420 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4432 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p476 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4433 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p232 G) → (p420 G) → (¬p421 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4434 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p421 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4436 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p232 G) → (p421 G) → (¬p422 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4437 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p422 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4438 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p232 G) → (p478 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4439 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p232 G) → (p422 G) → (¬p423 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4441 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4444 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (p424 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4447 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (p425 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4449 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p233 G) → (p425 G) → (¬p426 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4450 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (p426 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4452 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p233 G) → (p426 G) → (¬p427 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4453 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4454 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p233 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4462 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p234 G) → (p430 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4465 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p234 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4466 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p234 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4467 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p234 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4469 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p235 G) → (p414 G) → (¬p415 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4470 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p415 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4471 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p479 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4472 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p235 G) → (p415 G) → (¬p416 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4473 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p416 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4474 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p480 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4475 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p235 G) → (p416 G) → (¬p417 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4476 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p417 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4477 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p481 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4478 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p235 G) → (p417 G) → (¬p418 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4479 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p418 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4480 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p482 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4481 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p235 G) → (p418 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4482 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p235 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4485 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p479 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4486 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p236 G) → (p419 G) → (¬p420 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4487 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p420 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4488 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p480 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4489 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p236 G) → (p420 G) → (¬p421 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4490 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p421 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4491 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p481 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4492 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p236 G) → (p421 G) → (¬p422 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4493 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p422 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4494 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p482 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4495 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p236 G) → (p422 G) → (¬p423 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4496 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p423 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4497 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p236 G) → (p483 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4498 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p236 G) → (p423 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4501 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p424 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4503 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p237 G) → (p424 G) → (¬p425 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4504 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p425 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4505 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p481 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4506 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p237 G) → (p425 G) → (¬p426 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4507 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p426 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4509 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p237 G) → (p426 G) → (¬p427 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4510 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p427 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4511 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p483 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4512 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p237 G) → (p427 G) → (¬p428 G) → (p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4513 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p237 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4520 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p238 G) → (p430 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4523 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p238 G) → (p431 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4526 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p238 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4527 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p238 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4530 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p420 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4531 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p484 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4533 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p421 G) → (¬p485 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4534 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p485 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4535 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p239 G) → (p421 G) → (¬p422 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4536 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p422 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4537 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p486 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4538 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p239 G) → (p422 G) → (¬p423 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4540 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p487 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4541 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p239 G) → (p423 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4542 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p239 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4546 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p240 G) → (p424 G) → (¬p425 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4549 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p240 G) → (p425 G) → (¬p426 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4550 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p426 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4551 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p486 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4552 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p240 G) → (p426 G) → (¬p427 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4553 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p427 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4554 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p487 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4555 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p240 G) → (p427 G) → (¬p428 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4556 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p428 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4557 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p240 G) → (p488 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4558 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p240 G) → (p428 G) → (p488 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4569 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p241 G) → (p431 G) → (¬p432 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4570 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p241 G) → (p432 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4571 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p241 G) → (p488 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4572 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p241 G) → (p432 G) → (¬p433 G) → (p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4573 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p241 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4581 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p242 G) → (p426 G) → (¬p427 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4584 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p242 G) → (p427 G) → (¬p428 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4586 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p242 G) → (p492 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4587 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p242 G) → (p428 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4588 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p242 G) → (p493 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4600 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p243 G) → (p492 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4601 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p243 G) → (p432 G) → (¬p433 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4602 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p243 G) → (p433 G) → (¬p493 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4603 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p243 G) → (p493 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4604 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p243 G) → (p433 G) → (p493 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4614 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p244 G) → (p496 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4617 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p244 G) → (p497 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4618 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p244 G) → (p433 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4619 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p244 G) → (p498 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4622 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p245 G) → (p405 G) → (¬p406 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4625 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p245 G) → (p406 G) → (¬p407 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4628 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p245 G) → (p407 G) → (¬p408 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4635 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p246 G) → (p409 G) → (¬p410 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4638 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p246 G) → (p410 G) → (¬p411 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4641 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p246 G) → (p411 G) → (¬p412 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4644 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p246 G) → (p412 G) → (¬p413 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4647 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p246 G) → (p413 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4649 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (¬p414 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4652 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (p414 G) → (¬p415 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4655 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (p415 G) → (¬p416 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4658 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (p416 G) → (¬p417 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4661 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (p417 G) → (¬p418 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4664 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p247 G) → (p418 G) → (p508 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4666 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p248 G) → (¬p419 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4669 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p248 G) → (p419 G) → (¬p420 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4672 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p248 G) → (p420 G) → (¬p421 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4675 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p248 G) → (p421 G) → (¬p422 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4678 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p248 G) → (p422 G) → (¬p423 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4685 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p249 G) → (p424 G) → (¬p425 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4688 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p249 G) → (p425 G) → (¬p426 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4691 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p249 G) → (p426 G) → (¬p427 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4703 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p250 G) → (p430 G) → (¬p431 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4707 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (¬p409 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4708 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (¬p410 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4711 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (p509 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4714 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (p510 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4717 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (p511 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4719 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (p512 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4720 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p251 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4724 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p509 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4725 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p252 G) → (p415 G) → (¬p416 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4726 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p416 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4727 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p510 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4728 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p252 G) → (p416 G) → (¬p417 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4729 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p417 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4730 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p511 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4731 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p252 G) → (p417 G) → (¬p418 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4732 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p418 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4733 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p512 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4734 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p252 G) → (p418 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4735 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p252 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4738 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p509 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4739 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p253 G) → (p419 G) → (¬p420 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4740 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p420 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4741 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p510 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4742 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p253 G) → (p420 G) → (¬p421 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4743 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p421 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4744 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p511 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4745 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p253 G) → (p421 G) → (¬p422 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4746 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p422 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4747 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p512 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4748 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p253 G) → (p422 G) → (¬p423 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4749 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p423 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4750 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p253 G) → (p513 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4751 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p253 G) → (p423 G) → (p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4754 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p424 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4757 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p425 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4759 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p254 G) → (p425 G) → (¬p426 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4760 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p426 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4761 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p512 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4762 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p254 G) → (p426 G) → (¬p427 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4763 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p427 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

end Green28R16.Case06x07K17

