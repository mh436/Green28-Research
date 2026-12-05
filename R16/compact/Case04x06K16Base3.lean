import Case04x06K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K16

theorem h1100 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p193 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1101 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p32 G) → (p139 G) → (¬p141 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1102 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p141 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1103 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p194 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1104 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p32 G) → (p141 G) → (¬p143 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1105 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p143 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p195 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1108 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p145 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p196 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p147 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p32 G) → (p197 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1117 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1118 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (¬p151 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1119 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p151 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1120 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p193 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (p151 G) → (¬p153 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1122 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p153 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p194 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1124 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (p153 G) → (¬p155 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1125 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p155 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1126 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p195 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1127 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (p155 G) → (¬p157 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1128 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p157 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1129 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p196 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1130 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (p157 G) → (¬p159 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1131 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p159 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1132 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p197 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p33 G) → (p159 G) → (¬p161 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p161 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p33 G) → (p198 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p34 G) → (p165 G) → (¬p167 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1146 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p34 G) → (p167 G) → (¬p169 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1149 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p34 G) → (p169 G) → (¬p171 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1152 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p34 G) → (p171 G) → (¬p173 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1158 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (¬p137 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1159 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p35 G) → (p137 G) → (¬p139 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1160 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p139 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1161 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p199 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1162 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p35 G) → (p139 G) → (¬p141 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1163 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p141 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1164 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p200 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1166 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p143 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1167 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p201 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1169 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p145 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1170 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p202 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1173 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p203 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1176 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p204 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1178 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p35 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1180 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p151 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1181 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p199 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1182 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p36 G) → (p151 G) → (¬p153 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1183 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p153 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1184 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p200 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1185 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p36 G) → (p153 G) → (¬p155 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1186 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p155 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1187 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p201 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1188 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p36 G) → (p155 G) → (¬p157 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1189 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p157 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1190 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p202 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p36 G) → (p157 G) → (¬p159 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1192 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p159 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1193 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p203 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1194 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p36 G) → (p159 G) → (¬p161 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1195 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p161 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1196 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p204 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p163 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1199 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p36 G) → (p205 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1208 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p37 G) → (p167 G) → (¬p169 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p37 G) → (p169 G) → (¬p171 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1214 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p37 G) → (p171 G) → (¬p173 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1217 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p37 G) → (p173 G) → (¬p175 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1220 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p37 G) → (p175 G) → (¬p177 G) → (p205 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1225 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p206 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1226 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p153 G) → (¬p155 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1228 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p207 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p155 G) → (¬p157 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1231 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p208 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1232 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p157 G) → (¬p159 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p209 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1235 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p159 G) → (¬p161 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p210 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1238 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p161 G) → (¬p163 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1240 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p211 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1241 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p38 G) → (p163 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1242 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p38 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1252 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p39 G) → (p169 G) → (¬p171 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1255 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p39 G) → (p171 G) → (¬p173 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1258 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p39 G) → (p173 G) → (¬p175 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1261 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p39 G) → (p175 G) → (¬p177 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1264 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p39 G) → (p177 G) → (p212 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1275 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p40 G) → (p171 G) → (¬p173 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1281 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p40 G) → (p175 G) → (¬p177 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1284 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p40 G) → (p177 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1307 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p42 G) → (p123 G) → (¬p125 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1316 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p42 G) → (p129 G) → (¬p131 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1327 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p43 G) → (¬p137 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1330 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p43 G) → (p137 G) → (¬p139 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1333 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p43 G) → (p139 G) → (¬p141 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1342 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p43 G) → (p145 G) → (¬p147 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1350 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (¬p151 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1353 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (p151 G) → (¬p153 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1356 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (p153 G) → (¬p155 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1359 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (p155 G) → (¬p157 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (p157 G) → (¬p159 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p44 G) → (p159 G) → (¬p161 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p45 G) → (p165 G) → (¬p167 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1378 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p45 G) → (p167 G) → (¬p169 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p45 G) → (p169 G) → (¬p171 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p45 G) → (p171 G) → (¬p173 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1387 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p45 G) → (p173 G) → (¬p175 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1390 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1391 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (¬p125 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1394 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p234 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1397 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p235 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1400 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p236 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1403 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p237 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1406 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p238 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1408 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p46 G) → (p239 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1410 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (¬p137 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1411 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p47 G) → (p137 G) → (¬p139 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1413 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p234 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p47 G) → (p139 G) → (¬p141 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1415 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p141 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1416 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p235 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p47 G) → (p141 G) → (¬p143 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1418 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p143 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1419 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p236 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1421 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p145 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1422 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p237 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p47 G) → (p145 G) → (¬p147 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p238 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1428 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p239 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1430 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p47 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1432 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p151 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p234 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p151 G) → (¬p153 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p153 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p235 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p153 G) → (¬p155 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1438 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p155 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1439 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p236 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1440 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p155 G) → (¬p157 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1441 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p157 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1442 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p237 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1443 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p157 G) → (¬p159 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1444 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p159 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1445 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p238 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1446 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p159 G) → (¬p161 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1447 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p161 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1448 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p239 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1449 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p48 G) → (p161 G) → (¬p163 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1450 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p163 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1451 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p48 G) → (p240 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1460 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p49 G) → (p167 G) → (¬p169 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1463 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p49 G) → (p169 G) → (¬p171 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1466 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p49 G) → (p171 G) → (¬p173 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1469 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p49 G) → (p173 G) → (¬p175 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1472 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p49 G) → (p175 G) → (¬p177 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1475 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (¬p139 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1478 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p241 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p242 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1484 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p243 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1487 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p244 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1490 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p245 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1492 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1493 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p50 G) → (p247 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1497 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p241 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1499 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p155 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1500 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p242 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1501 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p51 G) → (p155 G) → (¬p157 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1502 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p157 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p243 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p51 G) → (p157 G) → (¬p159 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p159 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p244 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1507 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p51 G) → (p159 G) → (¬p161 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1508 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p161 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p245 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1512 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p246 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1513 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p51 G) → (p163 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1514 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p51 G) → (p247 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1527 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p52 G) → (p171 G) → (¬p173 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1530 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p52 G) → (p173 G) → (¬p175 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1533 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p52 G) → (p175 G) → (¬p177 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1536 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p52 G) → (p177 G) → (p247 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1538 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (¬p153 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1541 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p248 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1543 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p157 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1544 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p249 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p250 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1550 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p251 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1553 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p252 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p253 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1556 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p53 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1570 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p54 G) → (p173 G) → (¬p175 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1576 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p54 G) → (p177 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1598 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (¬p122 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1599 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p122 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1600 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p185 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1601 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (p122 G) → (¬p124 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1602 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p124 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1603 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p186 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1604 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (p124 G) → (¬p126 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p126 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1606 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p187 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1607 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (p126 G) → (¬p128 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1608 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p128 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1609 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p188 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1610 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (p128 G) → (¬p130 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1611 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p130 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1612 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p189 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1613 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p56 G) → (p130 G) → (¬p132 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p132 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1615 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p190 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p56 G) → (p134 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1620 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1621 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p57 G) → (¬p136 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1622 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p136 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1623 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p186 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1625 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p138 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1626 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p187 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1627 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p57 G) → (p138 G) → (¬p140 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p140 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1629 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p188 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1631 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p142 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1632 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p189 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1634 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p144 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1635 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p190 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p57 G) → (p146 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1641 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1642 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1643 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p58 G) → (¬p150 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1644 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p150 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p187 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1647 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p152 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1648 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p188 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1650 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p154 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1653 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p156 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1654 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p190 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1656 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p158 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

end Green28R16.Case04x06K16

