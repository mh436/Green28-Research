import Case03x08K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K16

theorem h811 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p26 G) → (p139 G) → (¬p141 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h812 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p141 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h813 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p130 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h814 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p26 G) → (p141 G) → (¬p143 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h815 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p143 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h816 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p132 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h818 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p145 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h819 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p134 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h820 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p26 G) → (p145 G) → (¬p147 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h821 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p147 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h825 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h826 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (¬p128 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h827 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p27 G) → (¬p151 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h828 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p151 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h829 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p130 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h830 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p27 G) → (p151 G) → (¬p153 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h831 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p153 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h832 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p132 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h833 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p27 G) → (p153 G) → (¬p155 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h834 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p155 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h835 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p134 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h837 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p157 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h840 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p27 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h843 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (¬p128 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h844 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (¬p130 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h845 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p28 G) → (¬p163 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h846 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (p163 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h848 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p28 G) → (p163 G) → (¬p165 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h849 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (p165 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (p167 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h855 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h856 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p28 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h862 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p29 G) → (¬p175 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h865 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p29 G) → (p175 G) → (¬p177 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h873 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (¬p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h874 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h875 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p138 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h876 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (p139 G) → (¬p141 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h877 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h878 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h879 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (p141 G) → (¬p143 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h880 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p143 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h882 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (p143 G) → (¬p145 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h883 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p145 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h884 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p144 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h885 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (p145 G) → (¬p147 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h886 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h887 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h888 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p30 G) → (p147 G) → (¬p149 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h890 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p30 G) → (p148 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h892 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h893 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p31 G) → (¬p151 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h894 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p151 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h895 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p140 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h896 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p31 G) → (p151 G) → (¬p153 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h897 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p153 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h898 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p142 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h899 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p31 G) → (p153 G) → (¬p155 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h900 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p155 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h901 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p144 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h902 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p31 G) → (p155 G) → (¬p157 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h903 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p157 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h904 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p146 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h905 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p31 G) → (p157 G) → (¬p159 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h906 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p31 G) → (p159 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h910 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h911 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h912 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p32 G) → (¬p163 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h913 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p163 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h914 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p142 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h915 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p32 G) → (p163 G) → (¬p165 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h916 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p165 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h917 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p144 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h918 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p32 G) → (p165 G) → (¬p167 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h919 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p167 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h920 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p146 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p32 G) → (p167 G) → (¬p169 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h922 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p169 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p32 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h930 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p33 G) → (¬p175 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h933 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p33 G) → (p175 G) → (¬p177 G) → (p144 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h936 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p33 G) → (p177 G) → (¬p179 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h943 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (¬p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h944 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h946 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (p151 G) → (¬p153 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h947 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p153 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h948 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p152 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h949 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (p153 G) → (¬p155 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h950 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p155 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h951 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h952 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (p155 G) → (¬p157 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h953 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h954 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h956 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p159 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h957 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h958 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p34 G) → (p159 G) → (¬p161 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h960 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p34 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h963 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p35 G) → (¬p163 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h966 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p35 G) → (p163 G) → (¬p165 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h969 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p35 G) → (p165 G) → (¬p167 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h972 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p35 G) → (p167 G) → (¬p169 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h975 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p35 G) → (p169 G) → (¬p171 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h982 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p36 G) → (¬p175 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h985 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p36 G) → (p175 G) → (¬p177 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h988 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p36 G) → (p177 G) → (¬p179 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h997 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p37 G) → (¬p163 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h998 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p163 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h999 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p162 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1001 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1002 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1003 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p37 G) → (p165 G) → (¬p167 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1004 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p167 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1005 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p166 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1006 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p37 G) → (p167 G) → (¬p169 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1007 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p169 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1008 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p168 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1009 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p37 G) → (p169 G) → (¬p171 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1010 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1011 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1012 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p37 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1014 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p37 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1017 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (¬p175 G) → (p162 G) → (¬p164 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1020 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (p175 G) → (¬p177 G) → (p164 G) → (¬p166 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1023 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (p177 G) → (¬p179 G) → (p166 G) → (¬p168 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1026 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (p179 G) → (¬p181 G) → (p168 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1029 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (p181 G) → (¬p183 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1032 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p38 G) → (p183 G) → (¬p185 G) → (p172 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1037 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p175 G) → (¬p177 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1040 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p177 G) → (¬p179 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1043 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p179 G) → (¬p181 G) → (p178 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1046 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p181 G) → (¬p183 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1049 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p183 G) → (¬p185 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1052 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p39 G) → (p185 G) → (p184 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1054 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p40 G) → (p99 G) → (¬p102 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1071 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p41 G) → (¬p115 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1074 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p41 G) → (p115 G) → (¬p117 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1091 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p42 G) → (¬p127 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1094 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p42 G) → (p127 G) → (¬p129 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1097 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p42 G) → (p129 G) → (¬p131 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1100 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p42 G) → (p131 G) → (¬p133 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1110 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p43 G) → (¬p139 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1113 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p43 G) → (p139 G) → (¬p141 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1116 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p43 G) → (p141 G) → (¬p143 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1128 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p44 G) → (¬p151 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1131 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p44 G) → (p151 G) → (¬p153 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p44 G) → (p153 G) → (¬p155 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1145 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p45 G) → (¬p163 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1148 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p45 G) → (p163 G) → (¬p165 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1161 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p46 G) → (¬p175 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1164 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p46 G) → (p175 G) → (¬p177 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1170 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (¬p115 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1173 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p198 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1176 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p199 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1179 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p200 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1182 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p201 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1185 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p202 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1187 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p47 G) → (p203 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1188 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p48 G) → (¬p127 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1189 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p127 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1190 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p198 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p48 G) → (p127 G) → (¬p129 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1192 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p129 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1193 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p199 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p131 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1196 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p200 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1197 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p48 G) → (p131 G) → (¬p133 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1198 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p133 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1199 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p201 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1201 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p135 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1202 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p202 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1205 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p48 G) → (p203 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1207 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1209 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p139 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1210 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p199 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1211 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p49 G) → (p139 G) → (¬p141 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1212 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p141 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1213 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p200 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1214 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p49 G) → (p141 G) → (¬p143 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p143 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1216 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p201 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1217 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p49 G) → (p143 G) → (¬p145 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1218 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p145 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1219 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p202 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1220 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p49 G) → (p145 G) → (¬p147 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p147 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1222 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p49 G) → (p203 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1225 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1226 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1227 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p50 G) → (¬p151 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1228 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p151 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1229 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p200 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1230 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p50 G) → (p151 G) → (¬p153 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1231 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p153 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1232 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p201 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1233 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p50 G) → (p153 G) → (¬p155 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p155 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1235 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p202 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1236 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p50 G) → (p155 G) → (¬p157 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p157 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1238 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p203 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p50 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1242 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1243 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1244 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1245 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p51 G) → (¬p163 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1246 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p163 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1247 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p201 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1249 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p165 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1251 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p51 G) → (p165 G) → (¬p167 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1252 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p167 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1253 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p203 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1255 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p51 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1265 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p52 G) → (p175 G) → (¬p177 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1268 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p52 G) → (p177 G) → (¬p179 G) → (p203 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1273 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (¬p127 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1276 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p204 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p205 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p206 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p207 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p208 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p53 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1292 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p139 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1293 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p204 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1295 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p141 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1296 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p205 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1297 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p54 G) → (p141 G) → (¬p143 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1298 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p143 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1299 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p206 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1300 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p54 G) → (p143 G) → (¬p145 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1301 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p145 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1302 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p207 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1303 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p54 G) → (p145 G) → (¬p147 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p147 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1305 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p208 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1308 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p54 G) → (p209 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1312 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p151 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1313 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p205 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

end Green28R16.Case03x08K16

