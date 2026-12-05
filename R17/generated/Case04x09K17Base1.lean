import Case04x09K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h581 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p250 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h582 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p248 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p248 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p250 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p250 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p252 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p252 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p254 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p258 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h593 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p256 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p256 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p260 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h596 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p258 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p258 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p260 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p260 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p262 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p264 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p264 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p268 G) → (¬p266 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h607 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p266 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p266 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p270 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h610 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p268 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p268 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p272 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h613 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p270 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p270 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p272 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p272 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p274 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p274 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p278 G) → (¬p276 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h621 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p276 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p276 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p280 G) → (¬p278 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h624 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p278 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p278 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p280 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p280 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p284 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h630 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p282 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p282 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p284 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p288 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h635 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p286 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p286 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p290 G) → (¬p288 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h638 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p288 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p288 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p292 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h641 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p290 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p290 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p292 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p292 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h647 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p294 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=0) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p298 G) → (¬p296 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h649 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p296 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p296 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p300 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h652 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p298 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p298 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p302 G) → (¬p300 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h655 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p300 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p300 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p302 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p302 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p304 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=7) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p304 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=7) (k:=0) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p306 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p310 G) → (¬p308 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h665 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p308 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p312 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h667 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p310 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p314 G) → (¬p312 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h669 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p312 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p314 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p232 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p232 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p235 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p235 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p238 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p238 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p241 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p241 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p243 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p247 G) → (¬p245 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h686 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p245 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p245 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p247 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p247 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p251 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h692 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p249 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p249 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p251 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p251 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p253 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p253 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p257 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h700 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p255 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p255 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h703 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p257 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p257 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p261 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h706 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p259 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p259 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p263 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h709 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p261 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p261 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p263 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p263 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p267 G) → (¬p265 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h714 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p265 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p265 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p269 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h717 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p267 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p267 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p271 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h720 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p269 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p269 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p273 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h723 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p271 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p271 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p273 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p273 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p277 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h728 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p275 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p275 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p279 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h731 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p277 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h732 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p277 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p279 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p279 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p283 G) → (¬p281 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h737 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p281 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p281 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p283 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p283 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p287 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h742 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p285 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p285 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p289 G) → (¬p287 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h745 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p287 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h746 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p287 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p291 G) → (¬p289 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h748 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p289 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p289 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h751 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p291 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p291 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p293 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h754 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p293 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p295 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h757 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p295 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p297 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h760 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p297 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p299 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h763 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p299 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h765 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p301 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p301 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p303 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p303 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p307 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p307 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p311 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h776 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p309 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p309 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p313 G) → (¬p311 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h779 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p311 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p311 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p313 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p313 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p315 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p316 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p317 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p319 G) → (¬p318 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h790 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p318 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p319 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p321 G) → (¬p320 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h793 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p320 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p320 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p322 G) → (¬p321 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h796 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p321 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h797 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p321 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p322 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p322 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p323 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p323 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p324 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p326 G) → (¬p325 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h807 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p325 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p325 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p327 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h810 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p326 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h811 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p326 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p327 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p327 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p328 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p328 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p329 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h819 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p329 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h821 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p330 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p330 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p332 G) → (¬p331 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h824 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p331 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p331 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p333 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h827 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p332 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p332 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p334 G) → (¬p333 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h830 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p333 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h831 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p333 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p334 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h833 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p334 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p336 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h835 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p335 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p335 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h837 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p337 G) → (¬p336 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h838 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p336 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h839 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p336 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h841 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p337 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p337 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h843 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p339 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h844 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p338 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p338 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p339 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p339 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h850 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p340 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p341 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h854 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p343 G) → (¬p342 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h855 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p342 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p342 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p343 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p343 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p344 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p344 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p345 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p346 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p346 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p347 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h870 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p347 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case04x09K17

