import Case04x08K17Base10

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h4051 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4052 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4053 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 5)) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4054 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4055 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4056 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4057 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4058 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 2)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4059 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4060 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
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

theorem h4061 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4062 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4063 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4064 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4065 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4066 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4067 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4068 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4070 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4071 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4072 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4073 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4074 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4076 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4077 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4078 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4079 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4080 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4081 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4082 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4083 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4084 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4085 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4086 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4087 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4088 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4089 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4090 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4091 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4092 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4093 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (¬ (G.x 0 + G.y 7 = G.x 3 + G.y 4)) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4094 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4096 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (¬ (G.x 0 + G.y 7 = G.x 3 + G.y 4)) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h4097 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4098 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 4)) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4100 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4101 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4102 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4103 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4104 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4105 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4106 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4107 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4108 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4109 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4111 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4112 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4113 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4114 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4115 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4116 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4117 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4118 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4119 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4120 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4121 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4122 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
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

theorem h4123 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4124 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4126 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 0)) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4127 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4129 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4131 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4132 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4134 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4135 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4136 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4137 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4138 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4139 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4140 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4141 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4142 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4143 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4144 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4145 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4146 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4148 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4149 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 3 + G.y 3)) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4150 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 5)) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4151 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4152 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4153 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4155 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4156 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4158 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4159 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4161 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4163 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4164 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4165 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4166 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4167 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4170 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4171 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4172 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4173 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4175 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4179 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4180 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4181 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4182 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4183 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (¬ (G.x 0 + G.y 7 = G.x 2 + G.y 4)) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4184 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 7 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4185 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 4)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4186 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4187 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4188 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4189 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4190 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4191 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4192 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4193 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4194 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4195 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 5 = G.x 3 + G.y 4)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4198 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4199 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  omega

theorem h4200 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4202 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4203 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4204 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4205 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 0)) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4206 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4207 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 7 = G.x 2 + G.y 3)) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h4208 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 3 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4209 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 5)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4211 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4212 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4214 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4216 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4217 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h4218 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4221 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4222 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4223 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4224 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4225 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4227 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4228 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4229 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4230 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4231 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  omega

theorem h4232 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4233 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4235 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4236 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4237 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4238 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4239 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4242 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4244 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4247 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4248 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4250 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4251 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4252 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4253 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4254 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4255 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4257 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4258 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4259 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4260 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4261 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4262 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4263 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4264 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4265 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4266 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4267 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4269 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4270 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4271 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 0)) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4272 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4273 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4274 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4276 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4277 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4278 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4280 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4281 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4282 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4283 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4284 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4285 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 6 = G.x 2 + G.y 3)) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4286 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4287 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4288 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 0)) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4289 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4291 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4292 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 3)) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4293 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4294 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4295 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 1 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4296 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 7 = G.x 3 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h4297 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 6 = G.x 3 + G.y 1)) → (G.x 1 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  omega

theorem h4298 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4299 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4301 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4303 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4304 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4305 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4306 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4307 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4308 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4309 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4313 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4314 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h4315 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4316 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4317 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4318 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h4321 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4322 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4323 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h4326 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4327 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4328 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4329 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4330 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4331 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4332 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4333 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4335 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4336 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4338 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4339 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4340 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4341 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h4342 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 3 + G.y 4) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 5) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

end Green28R16.Case04x08K17

