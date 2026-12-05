import Case04x08K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h472 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p203 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p203 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p205 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p207 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p207 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p211 G) → (¬p209 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h480 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p209 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h481 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p209 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h482 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p213 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h483 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p211 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p211 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p215 G) → (¬p213 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h486 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p213 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p213 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h488 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p215 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p219 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h491 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p217 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p217 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p221 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h494 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p219 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h495 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p219 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p223 G) → (¬p221 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h497 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p221 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p221 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p225 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h500 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p223 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h501 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p223 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p225 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h503 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p225 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p229 G) → (¬p227 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h505 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p227 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p227 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p231 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h508 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p229 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h509 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p229 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p233 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h511 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p231 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p231 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p235 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h514 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p233 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p233 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p235 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h517 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p235 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p239 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h519 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p237 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p237 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h521 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p241 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h522 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p239 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p239 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p243 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h525 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p241 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h526 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p241 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p245 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h528 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p243 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h529 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p243 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p245 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h531 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p245 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p249 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h533 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p247 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h534 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p251 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h535 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p249 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p253 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h537 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p251 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h538 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p255 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h539 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p253 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p255 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p183 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p183 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p186 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p186 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p192 G) → (¬p189 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h548 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p189 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h549 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p189 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p192 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p192 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p194 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p194 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p196 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p196 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p198 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p198 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h561 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p202 G) → (¬p200 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h562 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p200 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p200 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p202 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p202 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p204 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p204 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p206 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p206 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h572 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p210 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h573 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p208 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p208 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p212 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h576 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p210 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p210 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p212 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p212 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p214 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p214 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h584 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p216 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p216 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p220 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h587 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p218 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p218 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p222 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h590 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p220 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p220 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p222 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p222 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p224 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p224 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p228 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h598 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p226 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p226 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p230 G) → (¬p228 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h601 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p228 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p228 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p232 G) → (¬p230 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h604 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p230 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p230 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p232 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p232 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p234 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p234 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p236 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p236 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p240 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h615 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p238 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p238 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p242 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h618 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p240 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p240 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p242 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p242 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p244 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p244 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p246 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p246 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p248 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p248 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p250 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p250 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p254 G) → (¬p252 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h635 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p252 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p252 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p254 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p254 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p256 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p257 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p258 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h646 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p259 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p260 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h649 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p261 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p261 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p263 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h652 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p262 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p262 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p264 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h655 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p263 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p263 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p264 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p264 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p265 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p266 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p266 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h666 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p267 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p267 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p269 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h669 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p268 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p268 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p270 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h672 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p269 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p269 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p270 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p270 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p271 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p273 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h680 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p272 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p272 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h683 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p273 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p273 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h686 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p274 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p274 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p275 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p275 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h692 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p276 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h694 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p277 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p277 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p278 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p278 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p280 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h700 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p279 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p279 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p280 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h703 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p280 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p282 G) → (¬p281 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h706 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p281 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p283 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h708 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p282 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h709 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p282 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p284 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h711 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p283 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p283 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p285 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h714 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p284 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p284 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p285 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p285 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h720 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p286 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p287 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p287 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p288 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p288 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p289 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p289 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p290 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h731 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p290 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p291 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h737 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p292 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p293 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p295 G) → (¬p294 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h742 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p294 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p294 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p295 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p295 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p300 G) → (¬p299 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h755 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p302 G) → (¬p301 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h756 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p301 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h757 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p303 G) → (¬p302 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h758 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p302 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p304 G) → (¬p303 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h760 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p303 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p304 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case04x08K16

