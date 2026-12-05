import Case03x10K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x10K17

theorem h508 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p154 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p157 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h511 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p157 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p160 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p160 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p162 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p164 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p164 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p168 G) → (¬p166 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h521 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p166 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p166 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p168 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p168 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p170 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p170 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p172 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p174 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p174 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p176 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p176 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p180 G) → (¬p178 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h538 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p178 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h539 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p178 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h541 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p180 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p180 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p182 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p186 G) → (¬p184 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h546 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p184 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p184 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p188 G) → (¬p186 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h549 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p186 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p186 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p190 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h552 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p188 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p188 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p190 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p190 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p192 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p196 G) → (¬p194 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h561 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p194 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p198 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h563 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p196 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h564 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p196 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p200 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h566 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p198 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p198 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p200 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p200 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p202 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h572 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p202 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p206 G) → (¬p204 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h575 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p204 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p206 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h578 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p206 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p210 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h580 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p208 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p208 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p210 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h584 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p210 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p212 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p212 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p216 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p218 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p220 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p220 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p222 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p222 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p224 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p224 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p228 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h606 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p226 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p228 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p228 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p230 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p230 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p232 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p232 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p234 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p236 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p238 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p240 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p242 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p249 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p251 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h641 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p250 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p252 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h643 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p251 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p252 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p253 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p254 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h650 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p255 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h652 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p256 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p257 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p258 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p259 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p261 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h659 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p260 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h661 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p261 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p262 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p263 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p264 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p265 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h669 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p267 G) → (¬p266 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h670 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p266 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h672 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p267 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p268 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p269 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p271 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h677 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p270 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p272 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h679 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p271 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p273 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h681 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p272 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p273 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p274 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p275 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p277 G) → (¬p276 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h688 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p276 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h690 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p277 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p278 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p280 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p281 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p283 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h699 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p282 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p283 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p287 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h706 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p286 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p288 G) → (¬p287 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h708 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p287 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h709 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p288 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p14 G) → (¬p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h725 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p14 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h728 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p14 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h731 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p14 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h734 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p14 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h739 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h741 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (p165 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h742 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (p154 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h744 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (p167 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h745 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (p157 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h747 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p15 G) → (p169 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h754 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h755 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h756 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p16 G) → (¬p175 G) → (p154 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h757 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (p175 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h758 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (p157 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h761 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (p160 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h763 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p16 G) → (p179 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h769 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p17 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h770 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p17 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h772 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p17 G) → (p185 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h783 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p18 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h784 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p18 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h786 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p18 G) → (p195 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h789 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p18 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h796 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p19 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h797 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p19 G) → (¬p162 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h840 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p23 G) → (¬p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h841 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h842 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h843 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p23 G) → (p165 G) → (¬p167 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h844 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p167 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h845 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p166 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h847 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p169 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h848 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p168 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h850 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h851 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p23 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h857 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p24 G) → (¬p175 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h858 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p175 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h859 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p166 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h860 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p24 G) → (p175 G) → (¬p177 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h861 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p177 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h862 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p168 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h864 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p179 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h865 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p24 G) → (p170 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h871 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h872 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (¬p166 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h873 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p25 G) → (¬p185 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h874 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (p185 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h875 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (p168 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h877 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (p187 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h878 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (p170 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h880 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p25 G) → (p189 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h886 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p26 G) → (¬p166 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h887 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p26 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h889 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p26 G) → (p195 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h892 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p26 G) → (p197 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h900 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p27 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h901 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p27 G) → (¬p170 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h903 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p27 G) → (p205 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h906 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p27 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h916 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p28 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h944 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p31 G) → (¬p175 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h945 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p175 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h946 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p31 G) → (p175 G) → (¬p177 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h948 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p177 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h949 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h950 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p31 G) → (p177 G) → (¬p179 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h951 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p179 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h952 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p178 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p31 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h960 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (¬p174 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h961 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p32 G) → (¬p185 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h962 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p185 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p176 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h964 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p32 G) → (p185 G) → (¬p187 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h965 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p187 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h966 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p178 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h967 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p32 G) → (p187 G) → (¬p189 G) → (p178 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h968 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p189 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h969 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p180 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h971 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p32 G) → (p191 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h975 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (¬p174 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h976 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (¬p176 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h978 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (p195 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h979 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (p178 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h980 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p33 G) → (p195 G) → (¬p197 G) → (p178 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h981 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (p197 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h982 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (p180 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h983 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p33 G) → (p197 G) → (¬p199 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h984 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p33 G) → (p199 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h990 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p34 G) → (¬p176 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h991 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p34 G) → (¬p178 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h993 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p34 G) → (p205 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h995 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p34 G) → (p205 G) → (¬p207 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h996 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p34 G) → (p207 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1005 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p35 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1007 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p35 G) → (p215 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1020 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p36 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1036 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p38 G) → (¬p185 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1037 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p185 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1038 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1039 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p38 G) → (p185 G) → (¬p187 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x10K17

