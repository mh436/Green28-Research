import Case03x09K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K16

theorem h465 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p158 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h466 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p158 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p162 G) → (¬p160 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h468 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p160 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h469 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p160 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h471 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p162 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h472 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p162 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p164 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p164 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h475 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p168 G) → (¬p166 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h477 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p166 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p170 G) → (¬p168 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h479 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p168 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p168 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h481 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p172 G) → (¬p170 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h482 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p170 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p170 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p174 G) → (¬p172 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h485 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p172 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h486 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p172 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p174 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h488 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p174 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h491 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p176 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p180 G) → (¬p178 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h494 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p178 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h495 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p182 G) → (¬p180 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h496 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p180 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p180 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p182 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p182 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h501 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p184 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p184 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p190 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h508 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p188 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h511 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p190 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p192 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p194 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p194 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p196 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p198 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p200 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p202 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p204 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h541 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p211 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p213 G) → (¬p212 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h543 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p212 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p214 G) → (¬p213 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h545 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p213 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p215 G) → (¬p214 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h547 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p214 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p215 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p216 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p218 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h552 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p217 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p219 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h554 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p218 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p220 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h556 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p219 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p220 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p221 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p223 G) → (¬p222 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h561 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p222 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p224 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h563 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p223 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p224 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p225 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p226 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p228 G) → (¬p227 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h570 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p227 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p229 G) → (¬p228 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h572 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p228 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p230 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h574 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p229 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p230 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p231 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p232 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h581 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p233 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h583 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p234 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h584 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p235 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p236 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p237 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p238 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p240 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h592 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p239 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p240 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p244 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h600 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p245 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h601 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p244 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p245 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p13 G) → (¬p124 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h618 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p13 G) → (p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h621 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p13 G) → (p126 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h624 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p13 G) → (p129 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h627 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p13 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h632 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h634 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (p137 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h635 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (p126 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h637 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (p139 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h640 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (p141 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h641 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p14 G) → (p132 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h647 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p15 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h648 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p15 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h650 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p15 G) → (p147 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h653 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p15 G) → (p149 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h661 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p16 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h662 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p16 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h663 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p16 G) → (¬p129 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h665 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p16 G) → (p157 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h668 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p16 G) → (p159 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h675 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p17 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h676 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p17 G) → (¬p129 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h677 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p17 G) → (¬p132 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h679 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p17 G) → (p167 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h682 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p17 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h690 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p18 G) → (¬p134 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h692 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p18 G) → (p177 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h720 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p21 G) → (¬p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h721 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h722 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p136 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h723 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p21 G) → (p137 G) → (¬p139 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h724 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h725 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p138 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h727 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h728 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h731 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p21 G) → (p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h736 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h738 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p147 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h739 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p138 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h741 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p149 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h742 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p140 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h744 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p151 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h745 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p22 G) → (p142 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h751 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p23 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h752 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p23 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h754 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p23 G) → (p157 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h757 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p23 G) → (p159 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h760 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p23 G) → (p161 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p24 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h767 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p24 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h769 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p24 G) → (p167 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p24 G) → (p169 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h775 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p24 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h780 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p25 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h781 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p25 G) → (¬p142 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h783 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p25 G) → (p177 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h796 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p26 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h812 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p28 G) → (¬p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h814 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h815 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p28 G) → (p147 G) → (¬p149 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h816 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p149 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h817 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p148 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h818 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p28 G) → (p149 G) → (¬p151 G) → (p148 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h819 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h820 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h823 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p28 G) → (p152 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h828 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h829 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p29 G) → (¬p157 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h830 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (p157 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h831 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (p148 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h832 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p29 G) → (p157 G) → (¬p159 G) → (p148 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h833 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (p159 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h834 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (p150 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h835 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p29 G) → (p159 G) → (¬p161 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h836 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p29 G) → (p161 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h844 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (¬p148 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h846 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (p167 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h847 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (p150 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h848 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p30 G) → (p167 G) → (¬p169 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h849 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (p169 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h850 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (p152 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h852 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p30 G) → (p171 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h858 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p31 G) → (¬p148 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h859 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p31 G) → (¬p150 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h861 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p31 G) → (p177 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h863 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p31 G) → (p177 G) → (¬p179 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h864 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p31 G) → (p179 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h867 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p31 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h875 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p32 G) → (p187 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h893 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p34 G) → (¬p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h894 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h895 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h896 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p34 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h897 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p159 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h898 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h900 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p161 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h901 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h902 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p34 G) → (p161 G) → (¬p163 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h904 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p34 G) → (p162 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h909 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (¬p156 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h910 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p35 G) → (¬p167 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h911 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p167 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h912 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p158 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h913 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p35 G) → (p167 G) → (¬p169 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h914 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p169 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h915 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p160 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h916 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p35 G) → (p169 G) → (¬p171 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h917 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p171 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h918 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p35 G) → (p162 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h925 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (¬p158 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h926 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p36 G) → (¬p177 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h927 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p177 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h928 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p160 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h929 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p36 G) → (p177 G) → (¬p179 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h930 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p179 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p162 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h933 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p181 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h936 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p36 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h940 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p37 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h942 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p37 G) → (p187 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p37 G) → (p189 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h948 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p37 G) → (p191 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h958 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p38 G) → (p197 G) → (¬p199 G) → (p164 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h963 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p39 G) → (¬p167 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h964 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p167 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h965 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p166 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h966 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p39 G) → (p167 G) → (¬p169 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h967 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p169 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h968 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p168 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h969 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p39 G) → (p169 G) → (¬p171 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h970 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h971 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h972 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p39 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h974 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p39 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h979 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (¬p166 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h981 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p177 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h982 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p168 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h983 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p40 G) → (p177 G) → (¬p179 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h984 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p179 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h985 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p170 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h986 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p40 G) → (p179 G) → (¬p181 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h987 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p181 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h988 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p172 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h989 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p40 G) → (p181 G) → (¬p183 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h990 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p183 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h993 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p40 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h995 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p41 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h997 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p41 G) → (p187 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h999 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p41 G) → (p187 G) → (¬p189 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x09K16

