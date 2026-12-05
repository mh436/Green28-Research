import Case05x05K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h580 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p222 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p224 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h582 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p223 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p225 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h584 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p224 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p226 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h586 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p225 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h587 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p227 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h588 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p226 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p228 G) → (¬p227 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h590 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p227 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p229 G) → (¬p228 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h592 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p228 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p230 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h594 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p229 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p230 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h597 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p231 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p231 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h600 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p232 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h601 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p232 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h603 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p233 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p233 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h606 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p234 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p234 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p236 G) → (¬p235 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h609 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p235 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p235 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p237 G) → (¬p236 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h612 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p236 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p236 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p238 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h615 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p237 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p237 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p238 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p238 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p240 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h620 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p239 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p239 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p241 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h623 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p240 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p240 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p242 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h626 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p241 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p241 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p243 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h629 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p242 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p242 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p244 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h632 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p243 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p243 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p245 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h635 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p244 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p244 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p246 G) → (¬p245 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h638 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p245 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p245 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p246 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p246 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p248 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h643 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p247 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p247 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p249 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h646 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p248 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p248 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p250 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h649 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p249 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p249 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p251 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h652 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p250 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p250 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p252 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h655 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p251 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p251 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p253 G) → (¬p252 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h658 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p252 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p252 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p254 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h661 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p253 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p253 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p254 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p254 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h667 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p255 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h669 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p256 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p256 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p258 G) → (¬p257 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h672 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p257 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p257 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p258 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p258 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h678 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p259 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p259 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p261 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h681 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p260 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p260 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h684 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p261 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p261 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p262 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p262 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p264 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h704 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p271 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p273 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h706 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p272 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h708 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p273 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h709 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h710 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p274 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p276 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h712 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p275 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p277 G) → (¬p276 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h714 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p276 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h716 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p277 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p278 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p280 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h719 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p279 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h720 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p281 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h721 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p280 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p282 G) → (¬p281 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h723 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p281 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p283 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h725 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p282 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p284 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h727 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p283 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p285 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h729 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p284 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p286 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h731 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p285 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h732 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p286 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p287 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p289 G) → (¬p288 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h736 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p288 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p289 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p291 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h740 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p290 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p292 G) → (¬p291 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h742 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p291 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p293 G) → (¬p292 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h744 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p292 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p294 G) → (¬p293 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h746 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p293 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p294 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p298 G) → (¬p297 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h754 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p299 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h756 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p300 G) → (¬p299 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h770 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p11 G) → (¬p114 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h771 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p114 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p113 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h774 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p117 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h775 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p116 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h777 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p120 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h778 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p119 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h780 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h781 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p122 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h783 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h784 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p125 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h786 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p129 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h787 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h789 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p132 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h790 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p131 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h792 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p134 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h793 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p11 G) → (p133 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h795 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (¬p113 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h796 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p12 G) → (¬p136 G) → (p113 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h797 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p136 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h798 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p116 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h800 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p138 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h801 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p119 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h803 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p140 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h804 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p122 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h806 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p142 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h807 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p125 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h809 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p144 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h810 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p128 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h812 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p146 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h815 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p12 G) → (p148 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h819 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (¬p113 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h820 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h822 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p152 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h825 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p154 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h828 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p156 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h831 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p158 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h834 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p160 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h837 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p162 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h840 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p13 G) → (p164 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h864 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (¬p136 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h865 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p136 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h866 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p135 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h867 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p136 G) → (¬p138 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h868 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p138 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h869 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p137 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h870 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p138 G) → (¬p140 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h871 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p140 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h872 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p139 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h873 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p140 G) → (¬p142 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h874 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p142 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h875 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p141 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h876 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p142 G) → (¬p144 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h877 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p144 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h878 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p143 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h879 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p144 G) → (¬p146 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h880 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p146 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h882 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p15 G) → (p146 G) → (¬p148 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h883 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p148 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h884 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p147 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h886 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p150 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h887 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p15 G) → (p149 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h889 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h890 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (¬p152 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h891 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p152 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h892 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p137 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h893 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (p152 G) → (¬p154 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h894 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p154 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h895 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p139 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h896 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (p154 G) → (¬p156 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h897 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p156 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h898 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p141 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h899 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (p156 G) → (¬p158 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h900 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p158 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h901 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p143 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h902 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (p158 G) → (¬p160 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h903 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p160 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h904 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p145 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h905 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p16 G) → (p160 G) → (¬p162 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h906 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p162 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h907 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p147 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h909 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p164 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h910 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p16 G) → (p149 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h915 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p17 G) → (¬p168 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h936 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (¬p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h937 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h938 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

end Green28R16.Case05x05K17

