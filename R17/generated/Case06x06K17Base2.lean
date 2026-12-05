import Case06x06K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h738 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p300 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h739 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p300 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p302 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p302 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p304 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h744 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p306 G) → (¬p305 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h745 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p305 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h746 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p307 G) → (¬p306 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h747 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p306 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h748 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p308 G) → (¬p307 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h749 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p307 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p309 G) → (¬p308 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h751 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p308 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h752 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p309 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h753 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p311 G) → (¬p310 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h754 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p310 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p310 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h756 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p312 G) → (¬p311 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h757 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p311 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h758 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p311 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h759 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p313 G) → (¬p312 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h760 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p312 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h761 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p312 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h762 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p314 G) → (¬p313 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h763 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p313 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h764 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p313 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h765 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p315 G) → (¬p314 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h766 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p314 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h767 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p314 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p315 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h769 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p315 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h770 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p317 G) → (¬p316 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h771 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p316 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p316 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h773 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p318 G) → (¬p317 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h774 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p317 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p317 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h776 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p319 G) → (¬p318 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h777 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p318 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h778 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p318 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p320 G) → (¬p319 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h780 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p319 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p319 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h782 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p321 G) → (¬p320 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h783 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p320 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p320 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h785 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p321 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p321 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h787 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p323 G) → (¬p322 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h788 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p322 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h789 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p322 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p324 G) → (¬p323 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h791 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p323 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h792 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p323 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h793 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p325 G) → (¬p324 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h794 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p324 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p324 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h796 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p326 G) → (¬p325 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h797 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p325 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h798 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p325 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p327 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h800 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p326 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h801 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p326 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h802 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p327 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h803 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p327 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h804 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p329 G) → (¬p328 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h805 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p328 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p328 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p330 G) → (¬p329 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h808 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p329 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p329 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h810 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p331 G) → (¬p330 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h811 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p330 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h812 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p330 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p332 G) → (¬p331 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h814 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p331 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h815 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p331 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h816 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p333 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h817 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p332 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p332 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h819 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p333 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p333 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p334 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p334 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h824 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p336 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h825 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p335 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p335 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h827 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p337 G) → (¬p336 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h828 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p336 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p336 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h830 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p338 G) → (¬p337 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h831 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p337 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p337 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h833 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p339 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h834 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p338 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h835 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p338 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p339 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h837 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p339 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h839 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p340 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p342 G) → (¬p341 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h841 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p341 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p343 G) → (¬p342 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h843 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p342 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h844 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p344 G) → (¬p343 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h845 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p343 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p345 G) → (¬p344 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h847 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p344 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h848 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p345 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p347 G) → (¬p346 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h850 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p346 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p346 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h852 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p348 G) → (¬p347 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h853 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p347 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h854 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p347 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p349 G) → (¬p348 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h856 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p348 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p348 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p350 G) → (¬p349 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h859 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p349 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p349 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p351 G) → (¬p350 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h862 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p350 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h863 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p350 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p351 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h865 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p351 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p353 G) → (¬p352 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h867 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p352 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p352 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p354 G) → (¬p353 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h870 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p353 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p353 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h872 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p355 G) → (¬p354 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h873 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p354 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p354 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p356 G) → (¬p355 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h876 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p355 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p355 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h878 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h879 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p356 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p356 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p357 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p357 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p359 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h884 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p358 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p358 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p360 G) → (¬p359 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h887 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p359 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p359 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p361 G) → (¬p360 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h890 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p360 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h891 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p360 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h892 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p362 G) → (¬p361 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h893 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p361 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p361 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p363 G) → (¬p362 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h896 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p362 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p362 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h898 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p363 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p363 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p364 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p364 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p366 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h904 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p365 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h905 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p365 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h906 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p367 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h907 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p366 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p366 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h909 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p368 G) → (¬p367 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h910 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p367 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h911 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p367 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p369 G) → (¬p368 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h913 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p368 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p368 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p369 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h916 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p369 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p370 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p371 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h922 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p371 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p373 G) → (¬p372 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h924 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p372 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h925 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p372 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p374 G) → (¬p373 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h927 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p373 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p373 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p375 G) → (¬p374 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h930 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p374 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p374 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p375 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h933 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p375 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h935 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p376 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p377 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p378 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h940 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p380 G) → (¬p379 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h941 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p379 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p381 G) → (¬p380 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h943 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p380 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p381 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p383 G) → (¬p382 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h946 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p382 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h947 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p382 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p384 G) → (¬p383 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h949 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p383 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h950 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p383 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h951 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p385 G) → (¬p384 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h952 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p384 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h953 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p384 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p386 G) → (¬p385 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h955 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p385 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p385 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p387 G) → (¬p386 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h958 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p386 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p386 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h960 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p387 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h961 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p387 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p389 G) → (¬p388 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h963 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p388 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p388 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p390 G) → (¬p389 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h966 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p389 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h967 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p389 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p391 G) → (¬p390 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h969 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p390 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h970 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p390 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p392 G) → (¬p391 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h972 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p391 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p391 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p393 G) → (¬p392 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h975 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p392 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p392 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h977 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p393 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h978 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p393 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p395 G) → (¬p394 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h980 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p394 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p394 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h982 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p396 G) → (¬p395 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h983 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p395 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p395 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h985 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p397 G) → (¬p396 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h986 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p396 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h987 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p396 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case06x06K17

