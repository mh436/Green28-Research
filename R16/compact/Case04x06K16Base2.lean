import Case04x06K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K16

theorem h636 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p251 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h638 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p252 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p254 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h640 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p253 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p254 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p11 G) → (¬p104 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h662 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p104 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h663 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p103 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h665 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p107 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h666 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p106 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h668 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p110 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h669 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p109 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h671 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p113 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h672 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p112 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h675 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p115 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h678 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p11 G) → (p118 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h683 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h684 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p12 G) → (¬p123 G) → (p103 G) → (¬p106 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h685 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p123 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h686 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p106 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h688 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p125 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h689 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p109 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h691 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p127 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h692 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p112 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h694 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p129 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h695 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p115 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h697 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p131 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h698 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p118 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h700 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p12 G) → (p133 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h704 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h705 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (¬p106 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h707 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p137 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h708 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p109 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h710 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p139 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h711 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p112 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h713 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p141 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h714 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p115 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h716 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p143 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h717 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p118 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h719 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p13 G) → (p145 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h724 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h725 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (¬p106 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h726 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (¬p109 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h728 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (p151 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h731 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (p153 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h734 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (p155 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h737 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (p157 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h740 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p14 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h761 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (¬p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h762 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h763 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p122 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h764 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (p123 G) → (¬p125 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h765 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p125 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p124 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h767 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (p125 G) → (¬p127 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h768 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p127 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h769 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p126 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h770 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (p127 G) → (¬p129 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h771 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p129 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h773 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (p129 G) → (¬p131 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h774 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p131 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h775 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p130 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h776 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p16 G) → (p131 G) → (¬p133 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h777 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p133 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h778 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h781 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p16 G) → (p134 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h783 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (¬p122 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h784 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p17 G) → (¬p137 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h785 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p137 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h786 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p124 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h787 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p17 G) → (p137 G) → (¬p139 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h788 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p139 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h789 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p126 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h790 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p17 G) → (p139 G) → (¬p141 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h791 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p141 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h792 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p128 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h793 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p17 G) → (p141 G) → (¬p143 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h794 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p143 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h795 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p130 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h796 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p17 G) → (p143 G) → (¬p145 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h797 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p145 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h798 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p132 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h800 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p147 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h801 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p17 G) → (p134 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h804 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (¬p122 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h805 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (¬p124 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h806 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p18 G) → (¬p151 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h807 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p151 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h809 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p18 G) → (p151 G) → (¬p153 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h810 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p153 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h812 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p18 G) → (p153 G) → (¬p155 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h813 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p155 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h815 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p18 G) → (p155 G) → (¬p157 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h816 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p157 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h817 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p132 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h818 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p18 G) → (p157 G) → (¬p159 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h819 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p159 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h822 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p18 G) → (p161 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h827 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p19 G) → (¬p165 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h836 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p19 G) → (p169 G) → (¬p171 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h843 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (¬p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h844 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h845 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p136 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h846 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (p137 G) → (¬p139 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h847 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h848 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p138 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h849 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (p139 G) → (¬p141 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h850 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h851 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h852 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (p141 G) → (¬p143 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h853 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p143 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h854 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h855 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (p143 G) → (¬p145 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h856 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p145 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h857 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p144 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h858 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p20 G) → (p145 G) → (¬p147 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h860 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p20 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h865 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h866 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (¬p151 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h867 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p151 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h868 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p138 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h869 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (p151 G) → (¬p153 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h870 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p153 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h871 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p140 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h872 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (p153 G) → (¬p155 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h873 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p155 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h874 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p142 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h875 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (p155 G) → (¬p157 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h876 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p157 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h877 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p144 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h878 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (p157 G) → (¬p159 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h879 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p159 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h880 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p146 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h881 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p21 G) → (p159 G) → (¬p161 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h882 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p161 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h883 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p21 G) → (p148 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h888 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p22 G) → (¬p165 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h891 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p22 G) → (p165 G) → (¬p167 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h894 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p22 G) → (p167 G) → (¬p169 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h897 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p22 G) → (p169 G) → (¬p171 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h900 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p22 G) → (p171 G) → (¬p173 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h906 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (¬p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h907 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h908 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h909 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p151 G) → (¬p153 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h910 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p153 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h911 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p152 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h912 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p153 G) → (¬p155 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h913 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p155 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h914 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h915 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p155 G) → (¬p157 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h916 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h917 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h918 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h919 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p159 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h920 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p159 G) → (¬p161 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h923 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p23 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h924 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p161 G) → (¬p163 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h927 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p23 G) → (p163 G) → (p162 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h929 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (¬p165 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h932 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p165 G) → (¬p167 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h935 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p167 G) → (¬p169 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h938 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p169 G) → (¬p171 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h941 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p171 G) → (¬p173 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h944 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p173 G) → (¬p175 G) → (p160 G) → (¬p162 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h947 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p24 G) → (p175 G) → (¬p177 G) → (p162 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h949 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (¬p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h952 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p165 G) → (¬p167 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h955 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p167 G) → (¬p169 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h958 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p169 G) → (¬p171 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h961 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h964 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p173 G) → (¬p175 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h967 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p175 G) → (¬p177 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h970 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p25 G) → (p177 G) → (p176 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h971 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h974 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p185 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h977 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p186 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h980 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p187 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h983 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p188 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h986 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p189 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h989 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p26 G) → (p190 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h992 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p27 G) → (¬p123 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h993 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p123 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h994 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p185 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h995 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p27 G) → (p123 G) → (¬p125 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h996 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p125 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h997 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p186 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h998 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p27 G) → (p125 G) → (¬p127 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h999 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p127 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1000 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p187 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1001 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p27 G) → (p127 G) → (¬p129 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1002 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p129 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1003 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p188 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1004 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p27 G) → (p129 G) → (¬p131 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1005 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p131 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p189 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1009 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p27 G) → (p190 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1014 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1015 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p28 G) → (¬p137 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1016 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p137 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1017 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p186 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1018 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p28 G) → (p137 G) → (¬p139 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1019 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p139 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1020 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p187 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p141 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1023 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p188 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1025 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p143 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p189 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1027 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p28 G) → (p143 G) → (¬p145 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1028 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p145 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1029 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p28 G) → (p190 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1035 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1036 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1037 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p29 G) → (¬p151 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1038 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p151 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1039 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p187 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1041 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p153 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1042 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p188 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1044 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p155 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1045 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p189 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1047 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p157 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1048 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p190 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1050 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p159 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1053 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p29 G) → (p161 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1058 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p30 G) → (¬p165 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1074 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1077 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p192 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1078 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p31 G) → (p125 G) → (¬p127 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1080 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p193 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1083 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p194 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1086 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p195 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1089 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p196 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1092 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p31 G) → (p197 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1095 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p32 G) → (¬p137 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1096 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p137 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1097 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p192 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1098 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p32 G) → (p137 G) → (¬p139 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p139 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

end Green28R16.Case04x06K16

