import Case05x07K17Base11

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h4300 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p344 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4303 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p345 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4305 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p198 G) → (p345 G) → (¬p346 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4306 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p346 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4307 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p413 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4308 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p198 G) → (p346 G) → (¬p347 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4309 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p347 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4310 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p414 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4311 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p198 G) → (p347 G) → (¬p348 G) → (p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4312 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4316 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p415 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4319 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p416 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4321 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p340 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4322 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p417 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4325 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p418 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4326 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p199 G) → (p341 G) → (¬p342 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4327 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p342 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4328 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p419 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4329 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p199 G) → (p342 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4330 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p199 G) → (p420 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4335 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p344 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4338 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p345 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4339 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p417 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4340 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p200 G) → (p345 G) → (¬p346 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4341 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p346 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4342 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p418 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4343 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p200 G) → (p346 G) → (¬p347 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4344 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p347 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4345 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p419 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4346 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p200 G) → (p347 G) → (¬p348 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4347 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p348 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4348 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p200 G) → (p420 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4349 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p200 G) → (p348 G) → (p420 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4359 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p423 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4361 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p347 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4362 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p424 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4363 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p201 G) → (p347 G) → (¬p348 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4364 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p348 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4365 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p425 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4366 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p201 G) → (p348 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4367 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p201 G) → (p426 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4368 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (¬p355 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4371 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p355 G) → (¬p356 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4374 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p356 G) → (¬p357 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4377 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p357 G) → (¬p358 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4380 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p358 G) → (¬p359 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4383 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p359 G) → (¬p360 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4386 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p202 G) → (p360 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4388 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (¬p361 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4391 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (p361 G) → (¬p362 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4394 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (p362 G) → (¬p363 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4397 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (p363 G) → (¬p364 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4400 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (p364 G) → (¬p365 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4403 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p203 G) → (p365 G) → (¬p366 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4407 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p204 G) → (¬p367 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4410 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p204 G) → (p367 G) → (¬p368 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4413 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p204 G) → (p368 G) → (¬p369 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4416 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p204 G) → (p369 G) → (¬p370 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4419 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p204 G) → (p370 G) → (¬p371 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4428 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p205 G) → (p373 G) → (¬p374 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4431 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p205 G) → (p374 G) → (¬p375 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4434 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p205 G) → (p375 G) → (¬p376 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4445 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p206 G) → (p379 G) → (¬p380 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4469 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p397 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4470 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p361 G) → (¬p362 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4471 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p362 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4472 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p398 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4473 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p362 G) → (¬p363 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4474 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p363 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4475 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p399 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4476 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p363 G) → (¬p364 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4477 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p364 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4478 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p400 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4479 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p364 G) → (¬p365 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4480 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p365 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4481 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p401 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4482 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p365 G) → (¬p366 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4483 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p366 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4484 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p208 G) → (p402 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4485 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p208 G) → (p366 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4488 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p367 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4489 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p398 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4490 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p209 G) → (p367 G) → (¬p368 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4491 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p368 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4492 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p399 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4493 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p209 G) → (p368 G) → (¬p369 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4494 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p369 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4495 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p400 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4496 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p209 G) → (p369 G) → (¬p370 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4497 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p370 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4498 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p401 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4499 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p209 G) → (p370 G) → (¬p371 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4500 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p371 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4501 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p402 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4502 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p209 G) → (p371 G) → (¬p372 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4503 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p209 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4505 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4507 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p373 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4508 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p399 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4510 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p374 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4511 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p400 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4513 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p375 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4514 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p401 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4515 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p210 G) → (p375 G) → (¬p376 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4516 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p376 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4517 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p402 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4518 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p210 G) → (p376 G) → (¬p377 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4519 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4520 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p210 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4522 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4523 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4525 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p379 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4528 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p380 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4531 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p381 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4533 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p211 G) → (p381 G) → (¬p382 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4534 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4535 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p383 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4536 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p211 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4539 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4540 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4542 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p385 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4545 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p386 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4548 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4549 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4550 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4551 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p212 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4555 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p367 G) → (¬p368 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4557 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p404 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4558 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p368 G) → (¬p369 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4559 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p369 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4560 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p405 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4561 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p369 G) → (¬p370 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4562 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p370 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4563 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p406 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4564 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p370 G) → (¬p371 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4565 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p371 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4566 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p407 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4567 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p371 G) → (¬p372 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4568 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p372 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4569 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p213 G) → (p408 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4570 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p213 G) → (p372 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4576 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p374 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4577 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p405 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4579 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p375 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4580 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p406 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4581 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p214 G) → (p375 G) → (¬p376 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4582 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p376 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4583 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p407 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4584 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p214 G) → (p376 G) → (¬p377 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4585 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p377 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4586 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p408 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4587 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p214 G) → (p377 G) → (¬p378 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4588 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p214 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4590 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4592 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p379 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4595 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p380 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4598 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p381 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4599 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p407 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4600 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p215 G) → (p381 G) → (¬p382 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4601 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p382 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4602 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p408 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4603 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p215 G) → (p382 G) → (¬p383 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4604 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p383 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4605 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p215 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4613 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p216 G) → (p386 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4616 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p216 G) → (p387 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4619 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p216 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4620 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p216 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4621 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p216 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4626 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p374 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4627 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p410 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4628 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p217 G) → (p374 G) → (¬p375 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4629 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p375 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4630 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p411 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4631 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p217 G) → (p375 G) → (¬p376 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4632 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p376 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4633 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p412 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4634 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p217 G) → (p376 G) → (¬p377 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4635 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p377 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4636 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p413 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4637 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p217 G) → (p377 G) → (¬p378 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4638 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p378 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4639 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p217 G) → (p414 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4640 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p217 G) → (p378 G) → (p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4644 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p410 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4646 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p380 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4647 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p411 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4649 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p381 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4650 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p412 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4651 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p218 G) → (p381 G) → (¬p382 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4652 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p382 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4653 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p413 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4654 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p218 G) → (p382 G) → (¬p383 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4655 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p383 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4656 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p414 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4657 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p218 G) → (p383 G) → (¬p384 G) → (p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4658 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p218 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4668 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p219 G) → (p387 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4671 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p219 G) → (p388 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4673 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p219 G) → (p388 G) → (¬p389 G) → (p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4674 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p219 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4675 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p219 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4681 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p416 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4683 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p381 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4684 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p417 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4686 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p382 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4687 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p418 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4688 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p220 G) → (p382 G) → (¬p383 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4689 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p383 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4690 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p419 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4691 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p220 G) → (p383 G) → (¬p384 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4692 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p384 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4693 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p220 G) → (p420 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4694 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p220 G) → (p384 G) → (p420 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4697 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p385 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4700 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p386 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4703 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p387 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4706 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p388 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4709 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p389 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4710 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p420 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4711 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p221 G) → (p389 G) → (¬p390 G) → (p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4712 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p221 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4717 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p386 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4718 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p422 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4720 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p387 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4721 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p423 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4723 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p388 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4724 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p424 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4726 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p389 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4727 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p425 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4729 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p390 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h4730 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p222 G) → (p426 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h4731 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p222 G) → (p390 G) → (p426 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h4732 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4733 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4734 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4735 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4736 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4737 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4738 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case05x07K17

