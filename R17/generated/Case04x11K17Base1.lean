import Case04x11K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x11K17

theorem h2970 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p221 G) → (p387 G) → (¬p389 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3019 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p227 G) → (p397 G) → (¬p399 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3042 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p230 G) → (p397 G) → (¬p399 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3045 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p230 G) → (p399 G) → (¬p401 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3048 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p230 G) → (p401 G) → (p435 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3069 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p233 G) → (p403 G) → (¬p405 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3072 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p233 G) → (p405 G) → (¬p407 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3075 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p233 G) → (p407 G) → (p438 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3083 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p234 G) → (p410 G) → (¬p411 G) → (p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3094 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p235 G) → (p411 G) → (p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3096 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p236 G) → (p355 G) → (¬p357 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3099 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p236 G) → (p357 G) → (¬p359 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3104 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p237 G) → (¬p361 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3107 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p237 G) → (p361 G) → (¬p363 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3110 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p237 G) → (p363 G) → (¬p365 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3115 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p238 G) → (¬p367 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3118 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p238 G) → (p367 G) → (¬p369 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3125 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p239 G) → (¬p373 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3198 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p247 G) → (p369 G) → (¬p371 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3206 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p248 G) → (p373 G) → (¬p375 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3350 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p265 G) → (p385 G) → (¬p387 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3400 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p271 G) → (p387 G) → (¬p389 G) → (p458 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3458 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p278 G) → (p397 G) → (¬p399 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3540 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p287 G) → (p410 G) → (¬p411 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=10) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3560 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p289 G) → (p411 G) → (p471 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=3) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3569 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (p290 G) → (p474 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3570 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p291 G) → (¬p415 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3573 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p291 G) → (p415 G) → (¬p416 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3576 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p291 G) → (p416 G) → (¬p417 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3584 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p292 G) → (p418 G) → (¬p419 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3591 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p293 G) → (¬p421 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3667 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p301 G) → (p419 G) → (¬p420 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3675 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p302 G) → (p421 G) → (¬p422 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3746 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p310 G) → (p422 G) → (¬p423 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3872 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p325 G) → (p428 G) → (¬p429 G) → (p458 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4045 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬p345 G) → (p444 G) → (p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=10) (k:=3) (l:=9) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=10) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=9) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h4046 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4047 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_9 := G.yStrict (i:=3) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4048 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4049 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_9 := G.yStrict (i:=4) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4050 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4051 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_9 := G.yStrict (i:=6) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4052 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_7 := G.yStrict (i:=4) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4053 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4054 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4055 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 10 = G.x 2 + G.y 8) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4056 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 10 = G.x 3 + G.y 7) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4057 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 10 = G.x 3 + G.y 7)) → (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4058 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (G.x 1 + G.y 8 = G.x 2 + G.y 6) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 1 + G.y 8 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_3 := G.yStrict (i:=0) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  omega

theorem h4059 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_9 := G.yStrict (i:=3) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4060 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 2 + G.y 10 = G.x 3 + G.y 9) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_9 := G.yStrict (i:=4) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h4061 {s : Nat} (G : Grid 4 11 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

end Green28R16.Case04x11K17

