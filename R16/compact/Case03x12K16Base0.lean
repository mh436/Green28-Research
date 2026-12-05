import Case03x12K16Atoms

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x12K16

theorem h1 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬ (G.a 0 = 1)) → False := by
  intro v0
  exact v0 G.aZero

theorem h2 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → False := by
  intro v0
  exact v0 G.aLast

theorem h3 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬ (G.b 0 = 1)) → False := by
  intro v0
  exact v0 G.bZero

theorem h4 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬ (G.b 11 = 1)) → False := by
  intro v0
  exact v0 G.bLast

theorem h171 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h173 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 1 + G.y 10) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 1≠0) no.1

theorem h178 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h180 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h182 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.b 0 = 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=2) (j:=0) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 0≠2) no.1

theorem h331 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 9) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h333 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (G.a 0 = 1) → (G.b 11 = 1) → (G.x 0 + G.y 11 = G.x 2 + G.y 10) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=0) (j:=11) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 2≠0) no.1

theorem h607 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p221 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p225 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p229 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p229 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p233 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p237 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p241 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p245 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p249 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=9) (k:=0) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p253 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=10) (k:=0) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p255 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=10) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p255 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=10) (k:=0) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p259 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=11) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p232 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p232 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p236 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p240 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p244 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p248 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p252 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p254 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=1) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h706 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p258 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=10) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p258 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=10) (k:=1) (l:=11) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=10) (j:=11) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p270 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p272 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p274 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p276 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p278 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (p280 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=9) (k:=2) (l:=10) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=9) (j:=10) (by decide) (by decide)) _)) v0 v1

theorem h1174 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p79 G) → (p253 G) → (¬p255 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1182 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p80 G) → (p257 G) → (¬p259 G) → (p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=9) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1187 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p81 G) → (p257 G) → (¬p259 G) → (p256 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=10) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p81 G) → (p259 G) → (p258 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=11) (k:=1) (l:=10) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=11) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=10) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1197 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p83 G) → (¬p221 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1205 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p84 G) → (¬p225 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1212 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p85 G) → (¬p229 G) → (p263 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=5) G cap (by decide) (by decide) (by decide))

theorem h1615 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p147 G) → (p259 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=11) (k:=2) (l:=10) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=11) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2062 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬p213 G) → (p261 G) → (p283 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=11) (k:=2) (l:=10) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=11) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2063 {s : Nat} (G : Grid 3 12 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 11 = G.x 2 + G.y 9)) → (G.x 1 + G.y 11 = G.x 2 + G.y 10) → (G.x 0 + G.y 10 = G.x 1 + G.y 9) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y9_10 := G.yStrict (i:=9) (j:=10) (by decide) (by decide)
  have y10_11 := G.yStrict (i:=10) (j:=11) (by decide) (by decide)
  omega

end Green28R16.Case03x12K16

