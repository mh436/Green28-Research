import Case06x06K16Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h3328 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p172 G) → (p316 G) → (¬p317 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3330 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (p371 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3331 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p172 G) → (p317 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3332 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p172 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3336 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p173 G) → (p318 G) → (¬p319 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3337 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p319 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3338 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p369 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3339 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p173 G) → (p319 G) → (¬p320 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3340 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p320 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3341 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p370 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3342 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p173 G) → (p320 G) → (¬p321 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3343 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p321 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3344 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p371 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3345 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p173 G) → (p321 G) → (¬p322 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3346 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p322 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3347 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p173 G) → (p372 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3348 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p173 G) → (p322 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3357 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p174 G) → (p325 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3359 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p174 G) → (p325 G) → (¬p326 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3360 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p174 G) → (p326 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3362 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p174 G) → (p326 G) → (¬p327 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3363 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p174 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3367 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p373 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3371 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p175 G) → (p320 G) → (¬p321 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3372 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p321 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3373 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p375 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3374 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p175 G) → (p321 G) → (¬p322 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3375 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p322 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3376 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p376 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3377 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p175 G) → (p322 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3378 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p175 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3386 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p176 G) → (p325 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3389 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p176 G) → (p326 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3391 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p176 G) → (p326 G) → (¬p327 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3392 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p176 G) → (p327 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3393 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p176 G) → (p377 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3394 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p176 G) → (p327 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3404 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p177 G) → (p380 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3407 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p177 G) → (p381 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3408 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p177 G) → (p327 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3409 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p177 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3412 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p178 G) → (p304 G) → (¬p305 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3415 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p178 G) → (p305 G) → (¬p306 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3418 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p178 G) → (p306 G) → (¬p307 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3421 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p178 G) → (p307 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3425 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p179 G) → (p308 G) → (¬p309 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3428 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p179 G) → (p309 G) → (¬p310 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3431 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p179 G) → (p310 G) → (¬p311 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3434 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p179 G) → (p311 G) → (¬p312 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3437 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p179 G) → (p312 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3439 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (¬p313 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3442 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (p313 G) → (¬p314 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3445 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (p314 G) → (¬p315 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3448 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (p315 G) → (¬p316 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3451 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (p316 G) → (¬p317 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3454 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p180 G) → (p317 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3456 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p181 G) → (¬p318 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3459 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p181 G) → (p318 G) → (¬p319 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3462 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p181 G) → (p319 G) → (¬p320 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3465 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p181 G) → (p320 G) → (¬p321 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3468 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p181 G) → (p321 G) → (¬p322 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3478 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p182 G) → (p324 G) → (¬p325 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3481 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p182 G) → (p325 G) → (¬p326 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3485 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3488 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (p393 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3491 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (p394 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3492 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p183 G) → (p311 G) → (¬p312 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3494 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (p395 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3496 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (p396 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3497 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p183 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3502 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p184 G) → (p314 G) → (¬p315 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3504 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p184 G) → (p394 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3505 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p184 G) → (p315 G) → (¬p316 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3507 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p184 G) → (p395 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3508 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p184 G) → (p316 G) → (¬p317 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p184 G) → (p317 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p184 G) → (p396 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p184 G) → (p317 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3512 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p184 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3518 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p394 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3519 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p185 G) → (p319 G) → (¬p320 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3520 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p320 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3521 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p395 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3522 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p185 G) → (p320 G) → (¬p321 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3524 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p396 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3525 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p185 G) → (p321 G) → (¬p322 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3526 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p322 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3527 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p185 G) → (p397 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3528 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p185 G) → (p322 G) → (p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3537 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p186 G) → (p325 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3539 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p186 G) → (p325 G) → (¬p326 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3540 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p186 G) → (p326 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3542 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p186 G) → (p326 G) → (¬p327 G) → (p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3543 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p186 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3548 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p187 G) → (p398 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3551 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p187 G) → (p399 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3554 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p187 G) → (p400 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3556 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p187 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3557 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p187 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3565 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p188 G) → (p320 G) → (¬p321 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3566 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p188 G) → (p321 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3567 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p188 G) → (p400 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3568 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p188 G) → (p321 G) → (¬p322 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3570 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p188 G) → (p401 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3571 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p188 G) → (p322 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3572 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p188 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3580 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p189 G) → (p325 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3583 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p189 G) → (p326 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3585 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p189 G) → (p326 G) → (¬p327 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3586 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p189 G) → (p327 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3588 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p189 G) → (p327 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3590 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3593 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (p403 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3596 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (p404 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3597 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p190 G) → (p321 G) → (¬p322 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3599 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (p405 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3600 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p190 G) → (p322 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3601 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3602 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p190 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3611 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p191 G) → (p326 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3612 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p191 G) → (p405 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3613 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p191 G) → (p326 G) → (¬p327 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3614 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p191 G) → (p327 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3615 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p191 G) → (p406 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3616 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p191 G) → (p327 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3617 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p191 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3628 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p192 G) → (p410 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3630 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p192 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3631 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p192 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3632 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p193 G) → (¬p333 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3633 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p333 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3634 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p358 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3635 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p193 G) → (p333 G) → (¬p334 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3636 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p334 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3637 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p359 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3638 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p193 G) → (p334 G) → (¬p335 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3639 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p335 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3641 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p193 G) → (p335 G) → (¬p336 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3642 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p336 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3643 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p361 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3644 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p193 G) → (p336 G) → (¬p337 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3645 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p193 G) → (p337 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3648 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3649 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p194 G) → (¬p338 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3650 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p338 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3651 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p359 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3652 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p194 G) → (p338 G) → (¬p339 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3653 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p339 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3654 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p360 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3655 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p194 G) → (p339 G) → (¬p340 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3656 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p340 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3657 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p361 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3658 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p194 G) → (p340 G) → (¬p341 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3659 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p341 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3662 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p194 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3663 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3664 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3666 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p343 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3668 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p195 G) → (p343 G) → (¬p344 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3669 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p344 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3670 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p361 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3671 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p195 G) → (p344 G) → (¬p345 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3672 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p345 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3675 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3676 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p195 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3679 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3680 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p196 G) → (¬p348 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3681 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (p348 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3683 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p196 G) → (p348 G) → (¬p349 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3684 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (p349 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3687 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3688 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (p351 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3689 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p196 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3692 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3693 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (¬p361 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3695 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (p353 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3698 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3699 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3700 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3701 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p197 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3702 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (¬p338 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3703 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p338 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3704 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p363 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3705 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (p338 G) → (¬p339 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3706 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p339 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3707 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p364 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3708 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (p339 G) → (¬p340 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3709 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p340 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3710 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p365 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3711 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (p340 G) → (¬p341 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3712 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p341 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3713 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p366 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3714 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (p341 G) → (¬p342 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3715 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p342 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3716 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p198 G) → (p367 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3717 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p198 G) → (p342 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3720 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p343 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3722 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p199 G) → (p343 G) → (¬p344 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3723 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p344 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3724 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p365 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3725 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p199 G) → (p344 G) → (¬p345 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3726 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p345 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3727 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p366 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3728 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p199 G) → (p345 G) → (¬p346 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3729 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p346 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3730 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p367 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3731 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p199 G) → (p346 G) → (¬p347 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3732 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p199 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3739 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p200 G) → (p349 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3742 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p200 G) → (p350 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3745 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p200 G) → (p351 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3746 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p200 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3751 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p201 G) → (p353 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3754 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p201 G) → (p354 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3757 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p201 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3758 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p201 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3759 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p201 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3762 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p368 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3763 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p202 G) → (p343 G) → (¬p344 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3765 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p369 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3766 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p202 G) → (p344 G) → (¬p345 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3767 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p345 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3768 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p370 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3769 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p202 G) → (p345 G) → (¬p346 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3770 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p346 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3771 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p371 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3772 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p202 G) → (p346 G) → (¬p347 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3773 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p347 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3774 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p202 G) → (p372 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3775 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p202 G) → (p347 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3783 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p203 G) → (p349 G) → (¬p350 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3784 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p203 G) → (p350 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3786 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p203 G) → (p350 G) → (¬p351 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3787 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p203 G) → (p351 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3789 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p203 G) → (p351 G) → (¬p352 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3790 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p203 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3794 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p204 G) → (p353 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3797 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p204 G) → (p354 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3800 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p204 G) → (p355 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3803 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p204 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case06x06K16

