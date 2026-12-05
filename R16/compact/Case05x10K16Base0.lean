import Case05x10K16Atoms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x10K16

theorem h1 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬ (G.a 4 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬ (G.b 9 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h114 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h116 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 1 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h219 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 7) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h221 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 9 = 1) → (G.x 0 + G.y 9 = G.x 2 + G.y 8) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=9) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h331 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h333 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h335 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠4) no.1

theorem h1241 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p481 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1246 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p485 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1250 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p489 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1251 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p489 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1256 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p493 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1261 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p497 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1262 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p499 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1263 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p499 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1266 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p503 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=9) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1298 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p492 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1299 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p492 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1304 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p496 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1306 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p498 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1311 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p502 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1347 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p518 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1352 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p520 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1354 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (p521 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1708 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p58 G) → (p497 G) → (¬p499 G) → (p496 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p59 G) → (p501 G) → (¬p503 G) → (p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1721 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p60 G) → (p501 G) → (¬p503 G) → (p500 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p60 G) → (p503 G) → (p502 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1992 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p104 G) → (p501 G) → (¬p503 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2000 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p105 G) → (p503 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2281 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p154 G) → (¬p481 G) → (¬p546 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2289 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p155 G) → (¬p485 G) → (p546 G) → (¬p547 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2296 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p156 G) → (¬p489 G) → (p547 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=4) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2803 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬p240 G) → (p505 G) → (p523 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=9) (k:=2) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4193 {s : Nat} (G : Grid 5 10 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 9 = G.x 2 + G.y 7)) → (G.x 1 + G.y 9 = G.x 2 + G.y 8) → (G.x 0 + G.y 8 = G.x 1 + G.y 7) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  have y8_9 := G.yStrict (i:=8) (j:=9) (by decide) (by decide)
  omega

end Green28R16.Case05x10K16

