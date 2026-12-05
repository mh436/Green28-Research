import Case04x07K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h318 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.a 2 = 1) → (G.b 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h|h <;> subst t <;> assumption)
  exact v6 equal

theorem h319 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h320 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.a 2 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h321 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 4 = 1)) → (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=1) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 4=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h322 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 4 = 1)) → (G.a 2 = 1) → (G.b 5 = 1) → (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 4)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h324 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 5 = 1)) → (G.a 2 = 1) → (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 5)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=1) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rcases (show t=2 ∨ t=3 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v3 equal

theorem h325 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have equal := G.first_contact (i:=2) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v3 equal'

theorem h326 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 1 = 1)) → (G.b 2 = 1) → (G.b 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.last_contact (i:=2) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h|h|h <;> subst t <;> assumption)
  exact v6 equal

theorem h327 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h328 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h329 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h330 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h331 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 4 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.first_contact (i:=2) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 4=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v6 equal'

theorem h332 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 4 = 1)) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 3 + G.y 4)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h334 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 5 = 1)) → (¬ (G.x 2 + G.y 6 = G.x 3 + G.y 5)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=2) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 3=1 := G.aLast
    rw [show t=3 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v2 equal

theorem h355 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p144 G) → (¬p141 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h356 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p141 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h357 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p141 G) → (¬p160 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h358 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p147 G) → (¬p144 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h359 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p144 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h360 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p144 G) → (¬p162 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h361 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p150 G) → (¬p147 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h362 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p147 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h363 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p147 G) → (¬p164 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h364 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p153 G) → (¬p150 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h365 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p150 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h366 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p150 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h368 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p153 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h369 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p153 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h372 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p156 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h374 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p158 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h375 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p162 G) → (¬p160 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h376 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p160 G) → (¬p173 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h377 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p160 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h378 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p164 G) → (¬p162 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h379 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p162 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h380 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p162 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h381 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p166 G) → (¬p164 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h382 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p164 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h383 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p164 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h384 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p168 G) → (¬p166 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h385 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p166 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h386 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p166 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h387 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p170 G) → (¬p168 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h388 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p168 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h389 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p168 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h391 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p170 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h392 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p170 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h394 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p172 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h395 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p176 G) → (¬p174 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h396 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p174 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h397 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p174 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h398 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p178 G) → (¬p176 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h399 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p176 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h400 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p176 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h401 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p180 G) → (¬p178 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h402 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p178 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h403 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p178 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h404 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p182 G) → (¬p180 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h405 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p180 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h406 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p180 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h407 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p184 G) → (¬p182 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h408 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p182 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h409 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p182 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h411 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p184 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h412 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p184 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h414 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p186 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h415 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p190 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h416 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p188 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h417 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p188 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h418 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p192 G) → (¬p190 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h419 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p190 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h420 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p190 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h421 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p194 G) → (¬p192 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h422 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p192 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h423 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p192 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h424 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p196 G) → (¬p194 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h425 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p194 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h426 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p194 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p198 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h428 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p196 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h429 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p196 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h431 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p198 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h432 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p198 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h434 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p200 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h435 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p204 G) → (¬p202 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h436 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p202 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h437 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p202 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h438 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p206 G) → (¬p204 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h439 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p204 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h440 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p204 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h441 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p208 G) → (¬p206 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h442 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p206 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h443 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p206 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h444 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p210 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h445 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p208 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h446 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p208 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p212 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h448 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p210 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h449 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p210 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h451 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p212 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h452 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p212 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h453 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p214 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h454 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p214 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h457 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p220 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h458 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p218 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h459 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p222 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h460 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p220 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h461 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p224 G) → (¬p222 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h462 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p222 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p226 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h464 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p224 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h465 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p228 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h466 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p226 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p228 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h469 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p140 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h470 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p140 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h471 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p146 G) → (¬p143 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h472 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p143 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p143 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p149 G) → (¬p146 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h475 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p146 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h476 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p146 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p152 G) → (¬p149 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h478 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p149 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p149 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p155 G) → (¬p152 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h481 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p152 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h482 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p152 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p155 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p155 G) → (¬p169 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p157 G) → (¬p171 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h489 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p159 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p159 G) → (¬p173 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h491 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p163 G) → (¬p161 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h492 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p161 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p161 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h494 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p165 G) → (¬p163 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h495 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p163 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p163 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p167 G) → (¬p165 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h498 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p165 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p165 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p169 G) → (¬p167 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h501 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p167 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p167 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p169 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h505 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p169 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p171 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p171 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h508 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p175 G) → (¬p173 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h509 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p173 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p173 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h511 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p177 G) → (¬p175 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h512 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p175 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p175 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p179 G) → (¬p177 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h515 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p177 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p177 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h517 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p181 G) → (¬p179 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h518 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p179 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p179 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p183 G) → (¬p181 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h521 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p181 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p181 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p183 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p183 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h526 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p185 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p185 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p189 G) → (¬p187 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h529 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p187 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p187 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h531 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p191 G) → (¬p189 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h532 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p189 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p189 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h534 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p193 G) → (¬p191 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h535 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p191 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p191 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p195 G) → (¬p193 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h538 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p193 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h539 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p193 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p197 G) → (¬p195 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h541 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p195 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p195 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p199 G) → (¬p197 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h544 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p197 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p197 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p199 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p199 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p203 G) → (¬p201 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h549 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p201 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p201 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p205 G) → (¬p203 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h552 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p203 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p203 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p207 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h555 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p205 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p205 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p209 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h558 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p207 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p207 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p211 G) → (¬p209 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h561 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p209 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p209 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p213 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h564 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p211 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p211 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p213 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p213 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p217 G) → (¬p215 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h569 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p215 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p215 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p219 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h572 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p217 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p217 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p221 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h575 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p219 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h576 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p219 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p223 G) → (¬p221 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h578 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p221 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p221 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p225 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h581 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p223 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p223 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p227 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h584 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p225 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p225 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p227 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h587 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p227 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p230 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h589 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p229 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p231 G) → (¬p230 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h591 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p230 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h593 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p231 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h595 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p232 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h597 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p233 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

end Green28R16.Case04x07K17

