import Case05x07K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h570 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p249 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p249 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h572 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p253 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h573 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p251 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p251 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p255 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h576 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p253 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p253 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p255 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p255 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p257 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p257 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p261 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h584 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p259 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p259 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p263 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h587 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p261 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p261 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p263 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p263 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p265 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p265 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p267 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p271 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h598 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p269 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p269 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p273 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h601 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p271 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p271 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p275 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h604 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p273 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p273 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p277 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h607 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p275 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p275 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p277 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p277 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p281 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h612 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p279 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p283 G) → (¬p281 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h614 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p281 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p285 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h616 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p283 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p287 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h618 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p285 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p287 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p225 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p225 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p228 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p228 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p231 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p231 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p234 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p234 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p236 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p236 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p240 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h635 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p238 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p238 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p242 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h638 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p240 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p240 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p244 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h641 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p242 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p242 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p246 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h644 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p244 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p244 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p246 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p250 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h649 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p248 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p248 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p252 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h652 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p250 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p250 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p254 G) → (¬p252 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h655 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p252 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p252 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p256 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h658 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p254 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p254 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p256 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p256 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p260 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h663 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p258 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p258 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p262 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h666 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p260 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p260 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p264 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h669 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p262 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p262 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p266 G) → (¬p264 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h672 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p264 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p264 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p266 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p266 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p270 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h677 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p268 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p268 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p272 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h680 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p270 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p270 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p274 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h683 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p272 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p272 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p276 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h686 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p274 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p274 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p276 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p276 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p278 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h692 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p278 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p282 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h694 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p280 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p280 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p284 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h697 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p282 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p282 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p286 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h700 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p284 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p284 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p286 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h703 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p286 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p288 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h706 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p290 G) → (¬p289 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h707 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p289 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p291 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h709 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p290 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p292 G) → (¬p291 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h711 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p291 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p292 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p294 G) → (¬p293 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h714 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p293 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p293 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p295 G) → (¬p294 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h717 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p294 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p294 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p296 G) → (¬p295 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h720 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p295 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p295 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p296 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p296 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p297 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p297 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p299 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h728 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p298 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p298 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p300 G) → (¬p299 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h731 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p299 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h732 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p299 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p301 G) → (¬p300 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h734 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p300 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p300 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h737 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p301 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p301 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p302 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p302 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p304 G) → (¬p303 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h742 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p303 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p303 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p305 G) → (¬p304 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h745 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p304 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h746 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p304 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p306 G) → (¬p305 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h748 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p305 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p305 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p307 G) → (¬p306 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h751 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p306 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p306 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p307 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h754 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p307 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p308 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h757 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p308 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p310 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h759 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p309 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h760 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p309 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p311 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h762 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p310 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h763 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p310 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p312 G) → (¬p311 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h765 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p311 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p311 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p312 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p312 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h770 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p313 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h771 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p313 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p314 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p314 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p316 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h776 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p315 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p315 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p317 G) → (¬p316 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h779 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p316 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p316 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p317 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p317 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p318 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p318 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p319 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p319 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p321 G) → (¬p320 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h790 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p320 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p320 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p322 G) → (¬p321 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h793 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p321 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p321 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p322 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p322 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p323 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p324 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p325 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p327 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h804 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p326 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p327 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p329 G) → (¬p328 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h807 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p328 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p328 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p330 G) → (¬p329 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h810 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p329 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h811 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p329 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h812 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p331 G) → (¬p330 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h813 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p330 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p330 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p331 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p331 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p332 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h819 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p332 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p334 G) → (¬p333 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h821 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p333 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p333 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p335 G) → (¬p334 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h824 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p334 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p334 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p336 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h827 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p335 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p335 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p337 G) → (¬p336 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h830 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p336 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h831 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p336 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case05x07K16

