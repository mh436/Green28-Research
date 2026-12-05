import Case06x06K17Base11

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h4400 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p392 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4401 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p200 G) → (p372 G) → (¬p373 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4402 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p373 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4403 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p393 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4404 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p200 G) → (p373 G) → (¬p374 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4405 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p374 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4406 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4409 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4411 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p376 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4414 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p377 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4417 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p378 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4420 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4421 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4422 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p201 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4425 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p394 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4426 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p364 G) → (¬p365 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4427 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p365 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4428 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p395 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4429 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p365 G) → (¬p366 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4430 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p366 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4431 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p396 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4432 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p366 G) → (¬p367 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4433 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p367 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4434 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p397 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4435 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p367 G) → (¬p368 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4436 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p368 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4437 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p398 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4438 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p368 G) → (¬p369 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4439 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p369 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4440 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p202 G) → (p399 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4441 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p202 G) → (p369 G) → (p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4448 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p396 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4449 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p203 G) → (p371 G) → (¬p372 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4450 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p372 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4451 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p397 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4452 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p203 G) → (p372 G) → (¬p373 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4453 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p373 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4454 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p398 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4455 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p203 G) → (p373 G) → (¬p374 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4456 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p374 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4457 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p399 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4458 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p203 G) → (p374 G) → (¬p375 G) → (p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4459 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p203 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4461 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4463 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p376 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4466 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p377 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4469 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p378 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4472 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p379 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4473 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p399 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4474 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p204 G) → (p379 G) → (¬p380 G) → (p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4475 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4476 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p204 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4481 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p371 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4482 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p401 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4484 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p372 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4485 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p402 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4486 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p205 G) → (p372 G) → (¬p373 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4487 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p373 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4488 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p403 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4489 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p205 G) → (p373 G) → (¬p374 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4490 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p374 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4491 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p404 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4492 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p205 G) → (p374 G) → (¬p375 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4493 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p375 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4494 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p205 G) → (p405 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4495 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p205 G) → (p375 G) → (p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4501 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p377 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4504 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p378 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4506 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p206 G) → (p378 G) → (¬p379 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4507 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p379 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4509 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p206 G) → (p379 G) → (¬p380 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4510 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p380 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4511 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p405 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4512 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p206 G) → (p380 G) → (¬p381 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4513 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p206 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4521 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p378 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4524 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p379 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4525 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p409 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4526 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p207 G) → (p379 G) → (¬p380 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4527 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p380 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4528 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p410 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4529 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p207 G) → (p380 G) → (¬p381 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4530 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p381 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4531 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p207 G) → (p411 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4532 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p207 G) → (p381 G) → (p411 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4534 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p352 G) → (¬p353 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4537 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p353 G) → (¬p354 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4540 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p354 G) → (¬p355 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4543 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p355 G) → (¬p356 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4546 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p356 G) → (¬p357 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4549 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p208 G) → (p357 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4551 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (¬p358 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4554 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p358 G) → (¬p359 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4557 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p359 G) → (¬p360 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4560 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p360 G) → (¬p361 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4563 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p361 G) → (¬p362 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4566 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p362 G) → (¬p363 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4569 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p209 G) → (p363 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4574 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p210 G) → (p364 G) → (¬p365 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4577 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p210 G) → (p365 G) → (¬p366 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4580 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p210 G) → (p366 G) → (¬p367 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4583 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p210 G) → (p367 G) → (¬p368 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4586 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p210 G) → (p368 G) → (¬p369 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4593 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p211 G) → (p370 G) → (¬p371 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4596 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p211 G) → (p371 G) → (¬p372 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4599 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p211 G) → (p372 G) → (¬p373 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4602 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p211 G) → (p373 G) → (¬p374 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4614 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p212 G) → (p377 G) → (¬p378 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4617 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p212 G) → (p378 G) → (¬p379 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4624 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p424 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4625 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p213 G) → (p359 G) → (¬p360 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4626 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p360 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4627 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p425 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4628 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p213 G) → (p360 G) → (¬p361 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4630 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p426 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4631 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p213 G) → (p361 G) → (¬p362 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4633 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p427 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4634 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p213 G) → (p362 G) → (¬p363 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4635 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p363 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4636 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p428 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4637 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p213 G) → (p363 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4638 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p213 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4643 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p365 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4644 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p425 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4645 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p214 G) → (p365 G) → (¬p366 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4646 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p366 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4647 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p426 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4648 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p214 G) → (p366 G) → (¬p367 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4649 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p367 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4650 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p427 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4651 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p214 G) → (p367 G) → (¬p368 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4652 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p368 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4653 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p428 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4654 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p214 G) → (p368 G) → (¬p369 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4655 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p369 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4656 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p214 G) → (p429 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4657 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p214 G) → (p369 G) → (p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4660 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p370 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4665 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p215 G) → (p371 G) → (¬p372 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4666 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p372 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4667 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p427 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4668 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p215 G) → (p372 G) → (¬p373 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4669 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p373 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4670 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p428 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4671 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p215 G) → (p373 G) → (¬p374 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4672 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p374 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4673 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p429 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4674 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p215 G) → (p374 G) → (¬p375 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4675 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p215 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4682 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p377 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4685 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p378 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4688 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p379 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4689 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p429 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4690 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p216 G) → (p379 G) → (¬p380 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4691 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4692 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p216 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4696 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p430 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4699 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p431 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4702 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p432 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4703 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p217 G) → (p367 G) → (¬p368 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4705 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p433 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4706 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p217 G) → (p368 G) → (¬p369 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4708 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p434 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4709 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p217 G) → (p369 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4710 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p217 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4713 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p430 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4719 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p432 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4720 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p218 G) → (p372 G) → (¬p373 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4721 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p373 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4722 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p433 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4723 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p218 G) → (p373 G) → (¬p374 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4724 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p374 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4725 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p434 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4726 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p218 G) → (p374 G) → (¬p375 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4727 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p375 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4728 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p218 G) → (p435 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4729 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p218 G) → (p375 G) → (p435 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4732 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p376 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4738 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p378 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4741 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p379 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4742 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p434 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4743 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p219 G) → (p379 G) → (¬p380 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4744 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p380 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4745 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p435 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4746 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p219 G) → (p380 G) → (¬p381 G) → (p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4747 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p219 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4754 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p437 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4757 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p438 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4758 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p220 G) → (p373 G) → (¬p374 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4759 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p374 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4760 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p439 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4761 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p220 G) → (p374 G) → (¬p375 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4762 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p375 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4763 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p440 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4764 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p220 G) → (p375 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4765 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p220 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4770 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p377 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4773 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p378 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4774 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p438 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4775 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p221 G) → (p378 G) → (¬p379 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4776 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p379 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4777 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p439 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4778 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p221 G) → (p379 G) → (¬p380 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4779 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p380 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4780 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p440 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4781 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p221 G) → (p380 G) → (¬p381 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4782 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p381 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4783 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p221 G) → (p441 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4784 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p221 G) → (p381 G) → (p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4788 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p442 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4794 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p444 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4796 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p380 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4797 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p445 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4798 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p222 G) → (p380 G) → (¬p381 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4799 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p381 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4800 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p446 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4801 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p222 G) → (p381 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4802 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p222 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4803 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (¬p388 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4806 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p388 G) → (¬p389 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4809 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p389 G) → (¬p390 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4812 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p390 G) → (¬p391 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4815 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p391 G) → (¬p392 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4818 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p392 G) → (¬p393 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4821 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p223 G) → (p393 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4826 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p224 G) → (p394 G) → (¬p395 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4829 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p224 G) → (p395 G) → (¬p396 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4832 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p224 G) → (p396 G) → (¬p397 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4835 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p224 G) → (p397 G) → (¬p398 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4838 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p224 G) → (p398 G) → (¬p399 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4845 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p225 G) → (p400 G) → (¬p401 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4848 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p225 G) → (p401 G) → (¬p402 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4851 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p225 G) → (p402 G) → (¬p403 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4854 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p225 G) → (p403 G) → (¬p404 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4869 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p226 G) → (p408 G) → (¬p409 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4892 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p228 G) → (p395 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4893 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p228 G) → (p425 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4894 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p228 G) → (p395 G) → (¬p396 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4895 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p228 G) → (p396 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4896 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p228 G) → (p426 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case06x06K17

