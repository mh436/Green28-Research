import Case07x07K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x07K16

theorem h4159 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p337 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4161 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p338 G) → (¬p544 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4163 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p338 G) → (p531 G) → (¬p545 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4166 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p338 G) → (p532 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4170 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p339 G) → (¬p545 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4172 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p339 G) → (p534 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4173 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p339 G) → (p535 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4185 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p341 G) → (p528 G) → (¬p529 G) → (p546 G) → (¬p547 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4188 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p341 G) → (p529 G) → (¬p530 G) → (p547 G) → (¬p548 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4191 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p341 G) → (p530 G) → (p548 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4196 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p342 G) → (p531 G) → (¬p532 G) → (p547 G) → (¬p548 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4199 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p342 G) → (p532 G) → (¬p533 G) → (p548 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4225 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p345 G) → (p533 G) → (p551 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4233 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p346 G) → (p535 G) → (¬p536 G) → (p551 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4268 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p350 G) → (p538 G) → (¬p539 G) → (p556 G) → (¬p557 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4269 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p350 G) → (p539 G) → (¬p557 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4270 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p350 G) → (p557 G) → (¬p539 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4271 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p350 G) → (p539 G) → (p557 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4323 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p357 G) → (p525 G) → (¬p526 G) → (¬p564 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4326 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p357 G) → (p526 G) → (¬p527 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4329 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p357 G) → (p527 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4334 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p358 G) → (p528 G) → (¬p529 G) → (p564 G) → (¬p565 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4337 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p358 G) → (p529 G) → (¬p530 G) → (p565 G) → (¬p566 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4340 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p358 G) → (p530 G) → (p566 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4444 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p370 G) → (p538 G) → (¬p539 G) → (p574 G) → (¬p575 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4447 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p370 G) → (p539 G) → (p575 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4455 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p371 G) → (p539 G) → (p577 G) → (¬p578 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=5) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4459 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p372 G) → (p523 G) → (¬p524 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4462 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p372 G) → (p524 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4466 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p373 G) → (p525 G) → (¬p526 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4469 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p373 G) → (p526 G) → (¬p527 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4472 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p373 G) → (p527 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4474 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p374 G) → (¬p528 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h4477 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p374 G) → (p528 G) → (¬p529 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4480 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p374 G) → (p529 G) → (¬p530 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4483 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p374 G) → (p530 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4485 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p375 G) → (¬p531 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4488 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p375 G) → (p531 G) → (¬p532 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4491 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p375 G) → (p532 G) → (¬p533 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4495 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p376 G) → (¬p534 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4498 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p376 G) → (p534 G) → (¬p535 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4534 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p380 G) → (p533 G) → (p587 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=6) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4542 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p381 G) → (p535 G) → (¬p536 G) → (p587 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=6) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4578 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p385 G) → (p536 G) → (p590 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=6) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4640 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p393 G) → (¬p543 G) → (¬p561 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4641 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (p393 G) → (p543 G) → (¬p561 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4643 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p393 G) → (p543 G) → (¬p544 G) → (p561 G) → (¬p562 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4646 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p393 G) → (p544 G) → (¬p545 G) → (p562 G) → (¬p563 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4739 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p404 G) → (p551 G) → (p569 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4800 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p411 G) → (p557 G) → (p575 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4819 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p413 G) → (p560 G) → (p578 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=6) (k:=5) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4821 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p414 G) → (p543 G) → (¬p544 G) → (¬p582 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=1) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h4824 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p414 G) → (p544 G) → (¬p545 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4827 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p414 G) → (p545 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=1) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4829 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p415 G) → (¬p546 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h4832 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p415 G) → (p546 G) → (¬p547 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4835 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p415 G) → (p547 G) → (¬p548 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4838 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p415 G) → (p548 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4840 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p416 G) → (¬p549 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4843 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p416 G) → (p549 G) → (¬p550 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4846 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p416 G) → (p550 G) → (¬p551 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4874 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p420 G) → (p547 G) → (¬p548 G) → (p585 G) → (¬p586 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4877 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p420 G) → (p548 G) → (p586 G) → (¬p587 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=6) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5005 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p435 G) → (¬p564 G) → (¬p582 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=5) (j:=1) (k:=6) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=6) (j:=0) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h5008 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p435 G) → (p564 G) → (¬p565 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=5) (j:=1) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5011 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p435 G) → (p565 G) → (¬p566 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=5) (j:=1) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5014 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p435 G) → (p566 G) → (p584 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=5) (j:=1) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=5) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h5016 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p436 G) → (¬p567 G) → (p582 G) → (¬p583 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=5) (j:=2) (k:=6) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5019 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p436 G) → (p567 G) → (¬p568 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=5) (j:=2) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5022 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p436 G) → (p568 G) → (¬p569 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=5) (j:=2) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h5026 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p437 G) → (¬p570 G) → (p583 G) → (¬p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=5) (j:=3) (k:=6) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5029 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p437 G) → (p570 G) → (¬p571 G) → (p584 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=5) (j:=3) (k:=6) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=6) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h5063 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p441 G) → (p569 G) → (p587 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=5) (j:=2) (k:=6) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=5) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5184 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬p455 G) → (p581 G) → (p599 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=5) (j:=6) (k:=6) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=5) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=6) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5185 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5186 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5187 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5188 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5190 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 6 + G.y 1) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have x5_6 := G.xStrict (i:=5) (j:=6) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5191 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5192 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5195 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5197 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5201 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 3) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5202 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5204 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 4 + G.y 1 = G.x 5 + G.y 0) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_3 := G.xStrict (i:=0) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5205 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 4 + G.y 1 = G.x 5 + G.y 0) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5206 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 4 + G.y 1 = G.x 5 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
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
  omega

theorem h5207 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5208 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5209 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 4 + G.y 0) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h5210 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5211 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 5 + G.y 0) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5212 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 4)) → (G.x 4 + G.y 3 = G.x 5 + G.y 2) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 5 + G.y 0) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9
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

theorem h5213 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5214 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 4 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5215 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5216 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 4 + G.y 0) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5218 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 3) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5220 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 6 = G.x 5 + G.y 2) → (G.x 2 + G.y 2 = G.x 4 + G.y 0) → (G.x 1 + G.y 5 = G.x 5 + G.y 0) → (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5221 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 5 + G.y 1) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5222 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 5 + G.y 0) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 3 + G.y 5 = G.x 6 + G.y 1) → (G.x 5 + G.y 6 = G.x 6 + G.y 5) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have x5_6 := G.xStrict (i:=5) (j:=6) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5225 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 4 + G.y 0) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 3 + G.y 6 = G.x 5 + G.y 4) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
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

theorem h5227 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5232 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5234 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 1 + G.y 3 = G.x 4 + G.y 1) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5235 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5237 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5238 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h5239 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 4 + G.y 6 = G.x 5 + G.y 5) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_5 := G.yStrict (i:=1) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5240 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5241 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 6 + G.y 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 6 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have x5_6 := G.xStrict (i:=5) (j:=6) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h5242 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 3 + G.y 2 = G.x 5 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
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

theorem h5243 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 6 + G.y 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 2 = G.x 5 + G.y 1) → (G.x 3 + G.y 5 = G.x 6 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have x5_6 := G.xStrict (i:=5) (j:=6) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5244 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 3 + G.y 2 = G.x 5 + G.y 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5245 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 5)) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 1 + G.y 6 = G.x 5 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h5247 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 3 + G.y 6 = G.x 5 + G.y 5) → (G.x 1 + G.y 6 = G.x 5 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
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

theorem h5248 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 0 + G.y 5 = G.x 5 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_5 := G.xStrict (i:=2) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5249 {s : Nat} (G : Grid 7 7 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 4 = G.x 6 + G.y 0)) → (G.x 1 + G.y 5 = G.x 6 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_6 := G.xStrict (i:=3) (j:=6) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case07x07K16

