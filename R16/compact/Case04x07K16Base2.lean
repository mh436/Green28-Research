import Case04x07K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h607 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p239 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h608 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p238 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p238 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p239 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p239 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p240 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p242 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h616 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p241 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p241 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p243 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h619 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p242 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p242 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p244 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h622 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p243 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p243 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p245 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h625 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p244 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p244 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p245 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p245 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p246 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p248 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h633 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p247 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p247 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h635 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p249 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h636 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p248 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p248 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p250 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h639 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p249 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p249 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p251 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h642 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p250 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p250 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p251 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p251 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p252 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p253 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p253 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h653 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p254 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p254 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h656 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p255 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p255 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h659 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p256 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p256 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p257 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p257 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h674 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p265 G) → (¬p264 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h675 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p264 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p266 G) → (¬p265 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h677 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p265 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p267 G) → (¬p266 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h679 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p266 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h681 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p267 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p269 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h683 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p268 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p269 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p270 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p272 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h688 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p271 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p273 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h690 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p272 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h692 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p273 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h694 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p274 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p275 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p276 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h699 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p277 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p279 G) → (¬p278 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h701 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p278 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p280 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h703 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p279 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p281 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h705 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p280 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h706 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p281 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p282 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h709 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p284 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h710 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p283 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p285 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h712 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p284 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p286 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h714 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p285 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p287 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h716 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p286 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p287 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p288 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p289 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p290 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p291 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p292 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p293 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p12 G) → (¬p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h746 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h747 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h749 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p144 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h750 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p143 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h752 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h753 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h755 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p150 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h756 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p149 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h758 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p12 G) → (p153 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h764 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h765 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p13 G) → (¬p157 G) → (p140 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h766 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p157 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h767 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p143 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h769 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p159 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h770 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p146 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h772 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p161 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h773 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p149 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h775 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p13 G) → (p163 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h782 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h783 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (¬p143 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h784 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p14 G) → (¬p169 G) → (p143 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h785 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (p169 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h787 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p14 G) → (p169 G) → (¬p171 G) → (p146 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h788 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (p171 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h791 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (p173 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h794 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p14 G) → (p175 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h799 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h800 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (¬p143 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h801 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h802 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p15 G) → (¬p181 G) → (p146 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h803 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (p181 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h806 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (p183 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h809 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (p185 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h812 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p15 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h815 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=5) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h816 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (¬p143 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h817 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h818 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (¬p149 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h820 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (p193 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h823 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (p195 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h826 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h827 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p16 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h844 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p18 G) → (¬p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h845 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h847 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p18 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h848 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p159 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h849 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h850 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p18 G) → (p159 G) → (¬p161 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h851 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p161 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h853 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p18 G) → (p161 G) → (¬p163 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h854 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p163 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h855 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p162 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p18 G) → (p163 G) → (¬p165 G) → (p162 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h857 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h858 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p18 G) → (p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h863 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (¬p156 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h864 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p19 G) → (¬p169 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h865 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p169 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h866 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p158 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h867 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p19 G) → (p169 G) → (¬p171 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h868 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p171 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h869 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p160 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h870 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p19 G) → (p171 G) → (¬p173 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h871 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p173 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h872 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p162 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h874 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p175 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h877 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p19 G) → (p177 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (¬p156 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h882 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (¬p158 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h883 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p20 G) → (¬p181 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h884 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p181 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h885 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p160 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h886 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p20 G) → (p181 G) → (¬p183 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h887 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p183 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h888 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p162 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h890 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p185 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h891 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p164 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h893 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p187 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h896 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p20 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h898 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (¬p156 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h899 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (¬p158 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h900 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h901 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p21 G) → (¬p193 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h902 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (p193 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h904 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p21 G) → (p193 G) → (¬p195 G) → (p162 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h905 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (p195 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h908 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (p197 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h911 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h912 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p21 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h918 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p22 G) → (¬p205 G) → (p162 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h929 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p23 G) → (¬p169 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h930 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p169 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p168 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h932 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p23 G) → (p169 G) → (¬p171 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h933 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h934 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h935 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p23 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h936 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p173 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h937 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h938 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p23 G) → (p173 G) → (¬p175 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h939 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p175 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h940 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h941 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p23 G) → (p175 G) → (¬p177 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h942 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p177 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h943 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h946 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p23 G) → (p178 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h948 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h949 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p24 G) → (¬p181 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h950 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p181 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h951 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p170 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h952 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p24 G) → (p181 G) → (¬p183 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h953 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p183 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h954 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p172 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p24 G) → (p183 G) → (¬p185 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h956 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p185 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h957 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p174 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h958 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p24 G) → (p185 G) → (¬p187 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h959 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p187 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h960 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p176 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h961 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p24 G) → (p187 G) → (¬p189 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h962 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p189 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p24 G) → (p178 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h966 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h967 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (¬p170 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h968 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p25 G) → (¬p193 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h969 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p193 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h970 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p172 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h971 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p25 G) → (p193 G) → (¬p195 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h972 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p195 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h973 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p174 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h974 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p25 G) → (p195 G) → (¬p197 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h975 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p197 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h976 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p176 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h977 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p25 G) → (p197 G) → (¬p199 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h978 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p199 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h981 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p25 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h986 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p26 G) → (¬p205 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h989 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p26 G) → (p205 G) → (¬p207 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h992 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p26 G) → (p207 G) → (¬p209 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h995 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p26 G) → (p209 G) → (¬p211 G) → (p178 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x07K16

