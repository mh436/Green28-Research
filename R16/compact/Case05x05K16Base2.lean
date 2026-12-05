import Case05x05K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h585 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p226 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p228 G) → (¬p227 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h587 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p227 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p227 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p229 G) → (¬p228 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h590 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p228 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p228 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p229 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h593 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p229 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p231 G) → (¬p230 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h595 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p230 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p230 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h598 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p231 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p231 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h601 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p232 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p232 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h604 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p233 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p233 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h607 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p234 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p234 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p236 G) → (¬p235 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h610 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p235 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p235 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p236 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p236 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p237 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p238 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p238 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p240 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h621 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p239 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p239 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p241 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h624 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p240 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p240 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p242 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h627 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p241 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p241 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p243 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h630 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p242 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p242 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p243 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p243 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h640 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p248 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h647 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p252 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h648 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p251 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p252 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p254 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h652 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p253 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h653 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h654 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p254 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h656 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p255 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h658 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p256 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p257 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p259 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h661 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p258 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h663 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p259 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p261 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h665 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p260 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h667 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p261 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p263 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h669 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p262 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p264 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h671 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p263 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p264 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p265 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p266 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h678 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p267 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p269 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h680 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p268 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p270 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h682 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p269 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p271 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h684 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p270 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p271 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h705 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p11 G) → (¬p114 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h706 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p114 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h707 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p113 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h709 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p117 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h710 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p116 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h712 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p120 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h713 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p119 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h715 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h716 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p122 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h718 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h719 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p125 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h721 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p129 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h722 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p11 G) → (p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h727 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (¬p113 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h729 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p133 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h730 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p116 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h732 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p135 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h733 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p119 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h735 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p137 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h736 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p122 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h738 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p139 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h741 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p141 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h744 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p12 G) → (p143 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h748 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (¬p113 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h749 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h751 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p147 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h754 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p149 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h757 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p151 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h760 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p153 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h763 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p155 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p13 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h787 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (¬p133 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h788 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p133 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h789 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h790 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p133 G) → (¬p135 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h791 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p135 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h792 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p134 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h793 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p135 G) → (¬p137 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h794 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h795 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p136 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h796 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p137 G) → (¬p139 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h797 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h798 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p138 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h799 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p139 G) → (¬p141 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h800 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h801 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h802 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p141 G) → (¬p143 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h803 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p143 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h804 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p15 G) → (p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h805 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p15 G) → (p143 G) → (¬p145 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h809 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (¬p132 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h810 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p16 G) → (¬p147 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h811 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p147 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h812 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p134 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h813 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p16 G) → (p147 G) → (¬p149 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h814 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p149 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h815 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p136 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h816 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p16 G) → (p149 G) → (¬p151 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h817 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p151 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h818 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p138 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h819 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p16 G) → (p151 G) → (¬p153 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h820 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p153 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h821 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p140 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h822 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p16 G) → (p153 G) → (¬p155 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h823 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p155 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h824 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p142 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h826 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p157 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h829 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p16 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h832 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p17 G) → (¬p161 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h835 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p17 G) → (p161 G) → (¬p163 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h838 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p17 G) → (p163 G) → (¬p165 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h844 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p17 G) → (p167 G) → (¬p169 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h850 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (¬p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h851 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h853 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p147 G) → (¬p149 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h854 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p149 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h855 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p148 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p149 G) → (¬p151 G) → (p148 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h857 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h858 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h859 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p151 G) → (¬p153 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h860 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p153 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h861 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p152 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h862 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p153 G) → (¬p155 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h863 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p155 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h864 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h865 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p155 G) → (¬p157 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h866 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h867 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h868 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p18 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h870 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p18 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h873 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (¬p161 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h876 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p161 G) → (¬p163 G) → (p148 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h879 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p163 G) → (¬p165 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h882 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p165 G) → (¬p167 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h885 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p167 G) → (¬p169 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h888 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p169 G) → (¬p171 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h891 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p19 G) → (p171 G) → (¬p173 G) → (p158 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h893 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (¬p161 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h896 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p161 G) → (¬p163 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h899 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p163 G) → (¬p165 G) → (p162 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h902 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p165 G) → (¬p167 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h905 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p167 G) → (¬p169 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h908 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p169 G) → (¬p171 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h911 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h914 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p20 G) → (p173 G) → (p172 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h915 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h916 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p21 G) → (p114 G) → (¬p117 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h917 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p117 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h918 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p181 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h920 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p120 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h921 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p182 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h923 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p123 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h924 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p183 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h927 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p184 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h930 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p185 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h933 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p21 G) → (p186 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h936 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p22 G) → (¬p133 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h937 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p133 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h938 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p181 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h939 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p22 G) → (p133 G) → (¬p135 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h940 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p135 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h941 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p182 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h942 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p22 G) → (p135 G) → (¬p137 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h943 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p137 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h944 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p183 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h945 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p22 G) → (p137 G) → (¬p139 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h946 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p139 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h947 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p184 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h948 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p22 G) → (p139 G) → (¬p141 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h949 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p141 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h950 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p185 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h952 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p143 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h953 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p186 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p22 G) → (p145 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h958 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h959 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p23 G) → (¬p147 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h960 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p147 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h961 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p182 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h962 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p23 G) → (p147 G) → (¬p149 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h963 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p149 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p183 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h965 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p23 G) → (p149 G) → (¬p151 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h966 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p151 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h967 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p184 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h969 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p153 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h972 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p155 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h973 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p186 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h975 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p23 G) → (p157 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h981 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p24 G) → (¬p161 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h999 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1000 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p133 G) → (¬p135 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1001 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p135 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1002 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p188 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1003 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p135 G) → (¬p137 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1004 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p137 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

end Green28R16.Case05x05K16

