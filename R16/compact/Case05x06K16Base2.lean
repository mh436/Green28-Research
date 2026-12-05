import Case05x06K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h616 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p245 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p247 G) → (¬p246 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h618 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p246 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p246 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p248 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h621 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p247 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p247 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p249 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h624 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p248 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p248 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p250 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h627 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p249 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p249 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p251 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h630 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p250 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p250 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p251 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p251 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p253 G) → (¬p252 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h635 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p252 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p252 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p254 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h638 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p253 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p253 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h641 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p254 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p254 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h644 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p255 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p255 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h647 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p256 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p256 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p257 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p257 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p259 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h652 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p258 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p258 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h655 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p259 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p259 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p261 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h658 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p260 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p260 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h661 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p261 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p261 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p263 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h664 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p262 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p262 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p263 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p263 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h669 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p264 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p265 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p266 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h675 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p267 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p269 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h677 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p268 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p269 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p271 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h680 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p270 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p270 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p272 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h683 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p271 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p271 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p273 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h686 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p272 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p272 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h689 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p273 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p273 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h692 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p274 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p274 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p275 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p275 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p277 G) → (¬p276 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h697 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p276 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p276 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h700 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p277 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p277 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p279 G) → (¬p278 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h703 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p278 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p278 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p280 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h706 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p279 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p279 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p281 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h709 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p280 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p280 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p281 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p281 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p283 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h715 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p282 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p284 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h717 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p283 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p283 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p285 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h720 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p284 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p284 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p286 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h723 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p285 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p285 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p287 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h726 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p286 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p286 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p287 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p287 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p289 G) → (¬p288 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h732 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p288 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p289 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p289 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h737 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p290 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p290 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p292 G) → (¬p291 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h740 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p291 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p291 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h742 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p293 G) → (¬p292 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h743 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p292 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p292 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p293 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h746 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p293 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h751 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p295 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p295 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h754 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p296 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p296 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p298 G) → (¬p297 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h757 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p297 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p297 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p299 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h760 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p298 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p298 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p299 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h763 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p299 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p307 G) → (¬p306 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h776 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p306 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p308 G) → (¬p307 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h778 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p307 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p309 G) → (¬p308 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h780 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p308 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p310 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h782 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p309 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p311 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h784 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p310 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p311 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p312 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p313 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p315 G) → (¬p314 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h791 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p314 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p316 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h793 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p315 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p317 G) → (¬p316 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h795 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p316 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p317 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p318 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p319 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p321 G) → (¬p320 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h802 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p320 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p322 G) → (¬p321 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h804 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p321 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p323 G) → (¬p322 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h806 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p322 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p323 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p324 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h811 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p325 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p326 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p328 G) → (¬p327 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h815 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p327 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p329 G) → (¬p328 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h817 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p328 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p329 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h835 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p12 G) → (¬p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h836 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h837 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h838 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p12 G) → (p165 G) → (¬p168 G) → (p164 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h839 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h840 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h842 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h843 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h845 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p174 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p12 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h854 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h855 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p13 G) → (¬p181 G) → (p164 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h856 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p181 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h857 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p167 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h859 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p183 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h860 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p170 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h862 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p185 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h865 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p13 G) → (p187 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h872 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p14 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h873 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p14 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h874 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p14 G) → (¬p193 G) → (p167 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h875 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p14 G) → (p193 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h877 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p14 G) → (p193 G) → (¬p195 G) → (p170 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h878 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p14 G) → (p195 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p14 G) → (p197 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h889 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h890 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h891 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (¬p170 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h893 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (p205 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h896 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (p207 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h899 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p15 G) → (p209 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h920 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p17 G) → (¬p181 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h921 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p181 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h922 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h923 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p17 G) → (p181 G) → (¬p183 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h924 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p183 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h926 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p17 G) → (p183 G) → (¬p185 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h927 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p185 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h928 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h929 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p17 G) → (p185 G) → (¬p187 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h930 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p187 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h932 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p17 G) → (p187 G) → (¬p189 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h933 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p17 G) → (p189 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h939 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h940 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p18 G) → (¬p193 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h941 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p193 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h942 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p182 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h943 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p18 G) → (p193 G) → (¬p195 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h944 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p195 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p184 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h946 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p18 G) → (p195 G) → (¬p197 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h947 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p197 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h948 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p186 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h949 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p18 G) → (p197 G) → (¬p199 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h950 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p199 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h953 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p18 G) → (p201 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h957 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (¬p182 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h959 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p19 G) → (¬p205 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h960 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p205 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h961 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p184 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h962 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p19 G) → (p205 G) → (¬p207 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h963 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p207 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p186 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h966 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p209 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case05x06K16

