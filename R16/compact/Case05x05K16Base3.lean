import Case05x05K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h1005 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p189 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1006 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p137 G) → (¬p139 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1007 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p139 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1008 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p190 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1009 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p139 G) → (¬p141 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1010 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p141 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1011 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p191 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1012 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p141 G) → (¬p143 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1014 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p192 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1015 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p25 G) → (p143 G) → (¬p145 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1017 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p25 G) → (p193 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1020 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (¬p147 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1021 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p147 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1022 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p188 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1023 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (p147 G) → (¬p149 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1024 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p149 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1025 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p189 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1026 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (p149 G) → (¬p151 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1027 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p151 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1028 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p190 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1029 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (p151 G) → (¬p153 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1030 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p153 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1031 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p191 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1032 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (p153 G) → (¬p155 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1033 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p155 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1034 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p192 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1035 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p26 G) → (p155 G) → (¬p157 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1036 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p157 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1037 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p193 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1039 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p159 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1040 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p26 G) → (p194 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1043 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (¬p161 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1046 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (p161 G) → (¬p163 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1049 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (p163 G) → (¬p165 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1052 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (p165 G) → (¬p167 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1055 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (p167 G) → (¬p169 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1058 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p27 G) → (p169 G) → (¬p171 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1064 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p147 G) → (¬p149 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1065 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p149 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1066 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p195 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1067 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p149 G) → (¬p151 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1068 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p151 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1069 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p196 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1070 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p151 G) → (¬p153 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1071 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p153 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p197 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p153 G) → (¬p155 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p155 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p198 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1076 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p155 G) → (¬p157 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1077 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p157 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1078 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p199 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1079 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p157 G) → (¬p159 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1081 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p200 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1082 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p28 G) → (p159 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1083 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p28 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1084 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (¬p161 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1087 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p161 G) → (¬p163 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1090 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p163 G) → (¬p165 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1093 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p165 G) → (¬p167 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p167 G) → (¬p169 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p169 G) → (¬p171 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1102 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p171 G) → (¬p173 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1105 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p29 G) → (p173 G) → (p201 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1107 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p161 G) → (¬p163 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1110 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p163 G) → (¬p165 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1113 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p165 G) → (¬p167 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1116 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p167 G) → (¬p169 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1119 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p169 G) → (¬p171 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1122 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p171 G) → (¬p173 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1125 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p30 G) → (p173 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1127 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1128 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (¬p117 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1131 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p216 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1134 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p217 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p218 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1140 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p219 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p220 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1145 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p31 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1147 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1148 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p32 G) → (p133 G) → (¬p135 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1149 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p135 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1150 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p216 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1151 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p32 G) → (p135 G) → (¬p137 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1152 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p137 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1153 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p217 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1154 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p32 G) → (p137 G) → (¬p139 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1155 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p139 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1156 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p218 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1157 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p32 G) → (p139 G) → (¬p141 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1158 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p141 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1159 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p219 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1161 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p143 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1162 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p220 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1164 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p145 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1165 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p32 G) → (p221 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1168 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (¬p147 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1169 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p147 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1170 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p216 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1171 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (p147 G) → (¬p149 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1172 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p149 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1173 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p217 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1174 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (p149 G) → (¬p151 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1175 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p151 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p218 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1177 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (p151 G) → (¬p153 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1178 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p153 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1179 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p219 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1180 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (p153 G) → (¬p155 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1181 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p155 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1182 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p220 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1183 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p33 G) → (p155 G) → (¬p157 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1184 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p157 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p33 G) → (p221 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (¬p161 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1194 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (p161 G) → (¬p163 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (p163 G) → (¬p165 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1200 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (p165 G) → (¬p167 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1203 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (p167 G) → (¬p169 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1206 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p34 G) → (p169 G) → (¬p171 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1212 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1213 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p35 G) → (p135 G) → (¬p137 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1215 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p223 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1218 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p224 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1219 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p35 G) → (p139 G) → (¬p141 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1220 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p141 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1221 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p225 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1223 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p143 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1224 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p226 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1227 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p227 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1230 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p35 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1231 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1232 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p36 G) → (p147 G) → (¬p149 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1233 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p149 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1234 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p223 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1235 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p36 G) → (p149 G) → (¬p151 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1236 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p151 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1237 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p224 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1238 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p36 G) → (p151 G) → (¬p153 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1239 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p153 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p225 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1241 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p36 G) → (p153 G) → (¬p155 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1242 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p155 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1243 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p226 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1244 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p36 G) → (p155 G) → (¬p157 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1245 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p157 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1246 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p227 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1248 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p159 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1249 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p228 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p36 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1252 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (¬p161 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1255 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p161 G) → (¬p163 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1258 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p163 G) → (¬p165 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1261 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p165 G) → (¬p167 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1264 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p167 G) → (¬p169 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1267 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p169 G) → (¬p171 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1270 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p171 G) → (¬p173 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1273 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p37 G) → (p173 G) → (p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1274 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1275 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (¬p149 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1278 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p230 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1280 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p153 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p231 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p38 G) → (p153 G) → (¬p155 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p155 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p232 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p38 G) → (p155 G) → (¬p157 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p157 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p233 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1289 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p159 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1290 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p234 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1292 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1293 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p38 G) → (p236 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1298 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p163 G) → (¬p165 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1301 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p165 G) → (¬p167 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p167 G) → (¬p169 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1307 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p169 G) → (¬p171 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1310 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p171 G) → (¬p173 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1313 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p39 G) → (p173 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1326 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p40 G) → (p169 G) → (¬p171 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1329 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p40 G) → (p171 G) → (¬p173 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1332 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p40 G) → (p173 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1356 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p42 G) → (p135 G) → (¬p137 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1359 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p42 G) → (p137 G) → (¬p139 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p42 G) → (p139 G) → (¬p141 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p147 G) → (¬p149 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1378 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p149 G) → (¬p151 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p151 G) → (¬p153 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p153 G) → (¬p155 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1387 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p155 G) → (¬p157 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1390 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p157 G) → (¬p159 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1393 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p43 G) → (p159 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1398 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p161 G) → (¬p163 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p163 G) → (¬p165 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p165 G) → (¬p167 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p167 G) → (¬p169 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p169 G) → (¬p171 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p171 G) → (¬p173 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p44 G) → (p173 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1417 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1418 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1419 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (¬p137 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1422 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p258 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1425 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p259 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1428 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p260 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p261 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1433 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1434 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1435 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p45 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1437 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (¬p149 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1440 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p258 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p46 G) → (p151 G) → (¬p153 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p153 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1443 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p259 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1444 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p46 G) → (p153 G) → (¬p155 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1445 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p155 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1446 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p260 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1447 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p46 G) → (p155 G) → (¬p157 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1448 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p157 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1449 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p261 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1450 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p46 G) → (p157 G) → (¬p159 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1451 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p159 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1452 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p262 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1454 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1455 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p46 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1460 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p47 G) → (p163 G) → (¬p165 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1466 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p47 G) → (p167 G) → (¬p169 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1469 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p47 G) → (p169 G) → (¬p171 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1472 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p47 G) → (p171 G) → (¬p173 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1475 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p47 G) → (p173 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1478 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (¬p149 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1479 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1482 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p265 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1485 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p266 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p267 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p268 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1493 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x05K16

