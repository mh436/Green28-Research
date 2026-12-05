import Case03x12K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x12K17

theorem h2482 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p206 G) → (p277 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2485 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p206 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2498 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p208 G) → (p273 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2499 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p208 G) → (p311 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2509 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p209 G) → (p279 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2525 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p211 G) → (p279 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2528 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p211 G) → (p281 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2529 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p211 G) → (p315 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2530 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p211 G) → (p281 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2536 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p212 G) → (p284 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2539 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (p212 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2549 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬p213 G) → (p285 G) → (p318 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=11) (k:=2) (l:=10) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=11) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=10) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2550 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 11 = G.x 2 + G.y 9)) → (G.x 1 + G.y 11 = G.x 2 + G.y 10) → (G.x 0 + G.y 10 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  have y10_11 := G.yStrict (i:=10) (j:=11) (by decide) (by decide)
  omega

theorem h2555 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2556 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 11 = G.x 2 + G.y 8)) → (G.x 0 + G.y 10 = G.x 1 + G.y 8) → (G.x 1 + G.y 11 = G.x 2 + G.y 10) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y8_10 := G.yStrict (i:=8) (j:=10) (by decide) (by decide)
  have y10_11 := G.yStrict (i:=10) (j:=11) (by decide) (by decide)
  omega

theorem h2557 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 10 = G.x 2 + G.y 7) → (G.x 0 + G.y 8 = G.x 2 + G.y 6) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2558 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 8 = G.x 2 + G.y 6) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2560 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2562 {s : Nat} (G : Grid 3 12 s) (cap : s≤17) :
    (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 8 = G.x 2 + G.y 6) → (G.x 1 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

end Green28R16.Case03x12K17

