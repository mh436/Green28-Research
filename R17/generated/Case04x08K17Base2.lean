import Case04x08K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h628 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p233 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p237 G) → (¬p235 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h630 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p235 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p235 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p239 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h633 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p237 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h634 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p237 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h635 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p241 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h636 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p239 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p239 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p243 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h639 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p241 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p241 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p245 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h642 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p243 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p243 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p245 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p245 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p249 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h647 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p247 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p247 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p251 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h650 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p249 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p249 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p253 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h653 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p251 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p251 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p255 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h656 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p253 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p253 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p257 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h659 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p255 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p255 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p257 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p257 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p259 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p259 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p261 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p261 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h669 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p265 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h670 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p263 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p263 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p267 G) → (¬p265 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h673 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p265 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p265 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p269 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h676 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p267 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p267 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p269 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p269 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p271 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p272 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h684 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h685 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p273 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h687 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p274 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p276 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h689 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p275 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p276 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p278 G) → (¬p277 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h692 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p277 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p277 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p279 G) → (¬p278 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h695 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p278 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p278 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p280 G) → (¬p279 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h698 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p279 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p279 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p281 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h701 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p280 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p280 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h703 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p282 G) → (¬p281 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h704 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p281 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p281 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h706 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p282 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p282 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p284 G) → (¬p283 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h709 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p283 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p283 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p285 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h712 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p284 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p284 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h714 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p286 G) → (¬p285 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h715 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p285 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p285 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p287 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h718 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p286 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p286 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h720 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p288 G) → (¬p287 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h721 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p287 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p287 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p288 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p288 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h725 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p290 G) → (¬p289 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h726 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p289 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h727 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p289 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p291 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h729 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p290 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p290 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h731 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p292 G) → (¬p291 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h732 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p291 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p291 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p293 G) → (¬p292 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h735 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p292 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p292 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h737 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p294 G) → (¬p293 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h738 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p293 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p293 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p294 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p294 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h742 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p296 G) → (¬p295 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h743 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p295 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p295 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p297 G) → (¬p296 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h746 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p296 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p296 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h748 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p298 G) → (¬p297 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h749 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p297 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p297 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h751 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p299 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h752 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p298 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p298 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h754 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p300 G) → (¬p299 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h755 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p299 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p299 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h757 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p300 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p300 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h760 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p301 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p301 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p303 G) → (¬p302 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h763 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p302 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p302 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h765 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p304 G) → (¬p303 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h766 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p303 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p303 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p305 G) → (¬p304 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h769 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p304 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h770 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p304 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h771 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p306 G) → (¬p305 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h772 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p305 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p305 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p306 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p306 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p307 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p308 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p308 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p310 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h783 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p309 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p309 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p311 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h786 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p310 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p310 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p312 G) → (¬p311 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h789 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p311 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p311 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p312 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p312 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p313 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p314 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p316 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h800 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p315 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p315 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p317 G) → (¬p316 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h803 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p316 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h804 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p316 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p318 G) → (¬p317 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h806 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p317 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p317 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p318 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p318 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h821 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p326 G) → (¬p325 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h822 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p325 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p327 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h824 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p326 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p328 G) → (¬p327 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h826 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p327 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h827 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p329 G) → (¬p328 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h828 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p328 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p330 G) → (¬p329 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h830 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p329 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h831 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p330 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p332 G) → (¬p331 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h833 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p331 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p333 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h835 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p332 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p334 G) → (¬p333 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h837 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p333 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h838 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p335 G) → (¬p334 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h839 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p334 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p336 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h841 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p335 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p336 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h844 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p337 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p339 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h846 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p338 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p340 G) → (¬p339 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h848 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p339 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p341 G) → (¬p340 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h850 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p340 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p342 G) → (¬p341 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h852 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p341 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p342 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p343 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p345 G) → (¬p344 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h857 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p344 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p346 G) → (¬p345 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h859 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p345 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p347 G) → (¬p346 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h861 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p346 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p348 G) → (¬p347 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h863 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p347 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p348 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p349 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p350 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p352 G) → (¬p351 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h870 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p351 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p353 G) → (¬p352 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h872 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p352 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p354 G) → (¬p353 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h874 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p353 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p354 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p355 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h879 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p356 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p358 G) → (¬p357 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h881 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p357 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p359 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h883 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p358 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p360 G) → (¬p359 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h885 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p359 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p360 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p366 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h903 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p13 G) → (¬p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h904 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h905 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h907 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p187 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h908 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h910 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p190 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h911 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h913 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h914 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case04x08K17

