import Case03x11K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x11K16

theorem h1621 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p121 G) → (p240 G) → (¬p242 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1641 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p123 G) → (p242 G) → (p272 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1651 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p125 G) → (¬p189 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1654 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p125 G) → (p189 G) → (¬p191 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1662 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p126 G) → (¬p195 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1665 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p126 G) → (p195 G) → (¬p197 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1672 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p127 G) → (¬p201 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1744 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p135 G) → (p249 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p135 G) → (p197 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1747 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p135 G) → (p250 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1756 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p136 G) → (p201 G) → (¬p203 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p137 G) → (p207 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1773 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p138 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=2) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1827 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p144 G) → (p203 G) → (¬p205 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1895 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p152 G) → (p209 G) → (¬p211 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1953 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p159 G) → (p215 G) → (¬p217 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1978 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p162 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2002 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p165 G) → (p221 G) → (¬p223 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2018 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p167 G) → (p231 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p168 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2049 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p171 G) → (p231 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2059 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p172 G) → (p237 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p173 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2079 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p174 G) → (p269 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2086 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p175 G) → (p239 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p176 G) → (p243 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2113 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (p178 G) → (p244 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2126 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬p179 G) → (p245 G) → (p275 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=10) (k:=2) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2127 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2129 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2133 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 10 = G.x 2 + G.y 7)) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 9 = G.x 2 + G.y 6) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 7 = G.x 1 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_9 := G.yStrict (i:=7) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2145 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 10 = G.x 1 + G.y 9)) → (G.x 1 + G.y 10 = G.x 2 + G.y 9) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_9 := G.yStrict (i:=3) (j:=9) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  omega

theorem h2147 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_8 := G.yStrict (i:=3) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

theorem h2148 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h2149 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2150 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2152 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2155 {s : Nat} (G : Grid 3 11 s) (cap : s≤16) :
    (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_8 := G.yStrict (i:=6) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

end Green28R16.Case03x11K16

