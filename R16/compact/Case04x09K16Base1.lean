import Case04x09K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K16

theorem h661 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p232 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p235 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p235 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p238 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h667 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p238 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h669 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p240 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p242 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p242 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p244 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p244 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p246 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h678 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p246 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p248 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p250 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p250 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p252 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p252 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p254 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p254 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p256 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h692 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p260 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h693 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p258 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p258 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h695 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p262 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h696 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p260 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h697 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p260 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h699 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p262 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p262 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h701 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p264 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h702 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p264 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h704 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p266 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p266 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p268 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p268 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h709 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p272 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h710 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p270 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h711 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p270 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p272 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h713 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p272 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p274 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h716 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p274 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h718 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p276 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p276 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p278 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p278 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p280 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h724 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p280 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h730 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p284 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h732 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p286 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p286 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h734 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p288 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p288 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h737 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p290 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h738 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p290 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p292 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p292 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p294 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p294 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h745 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p296 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h746 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p296 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p299 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p300 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p301 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p302 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p302 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p303 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p303 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p304 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p304 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p305 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p306 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p306 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p308 G) → (¬p307 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h769 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p307 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h770 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p307 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p308 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p308 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p309 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p310 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h780 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p311 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p311 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p312 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p312 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p313 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p314 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p314 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p316 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h791 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p315 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p315 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h794 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p316 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p316 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p317 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h800 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p318 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p319 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p319 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p320 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p320 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p321 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p321 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h810 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p322 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h811 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p322 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p323 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p323 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p324 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p324 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p325 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h819 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p325 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p327 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h827 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p328 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p328 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p329 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h830 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p329 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h833 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p330 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p331 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p333 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h841 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p333 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h850 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p338 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p340 G) → (¬p339 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h852 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p339 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h854 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p340 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p341 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p342 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p343 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p344 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p345 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p346 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p347 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p348 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p349 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p350 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p351 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p352 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h876 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p353 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p355 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h882 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p356 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p357 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h887 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p359 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p360 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h890 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p361 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p365 G) → (¬p364 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h896 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p364 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p365 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p14 G) → (¬p233 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h909 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p14 G) → (p233 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h910 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p14 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h912 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p14 G) → (p236 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h913 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p14 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h916 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p14 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p15 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h922 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p15 G) → (¬p243 G) → (p232 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h923 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p15 G) → (p243 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h933 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p16 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h934 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p16 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h935 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p16 G) → (¬p251 G) → (p235 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h936 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p16 G) → (p251 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h939 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p16 G) → (p253 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p17 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h946 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p17 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h948 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p17 G) → (p259 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h951 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p17 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 v1 (level_hi (i:=1) (j:=0) (n:=6) G cap (by decide) (by decide) (by decide))

theorem h957 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p18 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h993 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p22 G) → (¬p243 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h994 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p22 G) → (p243 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h995 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p22 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h996 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p22 G) → (p243 G) → (¬p245 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h998 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p22 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1006 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1007 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p23 G) → (¬p251 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1008 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (p251 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1009 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (p244 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1011 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (p253 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1012 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (p246 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1014 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p23 G) → (p255 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1018 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p24 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1019 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p24 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1021 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p24 G) → (p259 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1024 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p24 G) → (p261 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1031 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p25 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1033 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p25 G) → (p267 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1042 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p26 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1067 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p29 G) → (¬p251 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1069 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p29 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1070 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p29 G) → (p251 G) → (¬p253 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1071 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p29 G) → (p253 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p29 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p29 G) → (p253 G) → (¬p255 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p29 G) → (p255 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p29 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1080 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p30 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1081 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p30 G) → (¬p259 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1082 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p30 G) → (p259 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1083 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p30 G) → (p252 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1084 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p30 G) → (p259 G) → (¬p261 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1085 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p30 G) → (p261 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1086 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p30 G) → (p254 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1087 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p30 G) → (p261 G) → (¬p263 G) → (p254 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1093 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p31 G) → (¬p252 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1094 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p31 G) → (¬p267 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1095 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p31 G) → (p267 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1097 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p31 G) → (p267 G) → (¬p269 G) → (p254 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1098 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p31 G) → (p269 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1101 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p31 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1105 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p32 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1107 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p32 G) → (p275 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1111 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p32 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1118 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p33 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1131 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p35 G) → (¬p259 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1132 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p259 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1134 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p35 G) → (p259 G) → (¬p261 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1135 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p261 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1136 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p35 G) → (p261 G) → (¬p263 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1138 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p263 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1139 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1140 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p35 G) → (p263 G) → (¬p265 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1141 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p35 G) → (p265 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1144 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p36 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1145 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p36 G) → (¬p267 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1146 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p36 G) → (p267 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p36 G) → (p267 G) → (¬p269 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1149 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p36 G) → (p269 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p36 G) → (p269 G) → (¬p271 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1159 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p37 G) → (p275 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1161 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p37 G) → (p275 G) → (¬p277 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1162 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p37 G) → (p277 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1171 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p38 G) → (p283 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1186 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p40 G) → (¬p267 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1188 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p40 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p40 G) → (p267 G) → (¬p269 G) → (p266 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p40 G) → (p269 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p40 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p40 G) → (p269 G) → (¬p271 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p40 G) → (p271 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p40 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p40 G) → (p271 G) → (¬p273 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1201 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p41 G) → (p275 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1203 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p41 G) → (p275 G) → (¬p277 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1206 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p41 G) → (p277 G) → (¬p279 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x09K16

