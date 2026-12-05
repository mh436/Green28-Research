import Case04x06K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K17

theorem h1090 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p200 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1093 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p201 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1096 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p202 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1099 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p203 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1102 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p27 G) → (¬p126 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1103 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p126 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1104 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p197 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1105 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p27 G) → (p126 G) → (¬p128 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1106 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p128 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1107 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p198 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1108 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p27 G) → (p128 G) → (¬p130 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1109 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p130 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1110 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p199 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1112 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p132 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1113 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p200 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1115 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p134 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1116 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p201 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1118 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p136 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1119 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p202 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p138 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1122 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p27 G) → (p203 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1127 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1128 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p28 G) → (¬p142 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1129 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p142 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1130 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p198 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1132 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p144 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p199 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1135 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p146 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1136 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p200 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1138 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p148 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1139 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p201 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1141 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p150 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1142 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p202 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1144 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p152 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p203 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1147 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p28 G) → (p154 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1152 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1154 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p158 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p199 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1157 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p160 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1158 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p200 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1160 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p162 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1163 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p164 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1164 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p202 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1165 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p29 G) → (p164 G) → (¬p166 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1166 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p166 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1167 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p203 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1169 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p168 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1172 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p29 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1196 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1198 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p128 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1199 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p205 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1200 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p31 G) → (p128 G) → (¬p130 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1201 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p130 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1202 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p206 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1204 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p132 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1205 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p207 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1207 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p134 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1208 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p208 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1210 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p136 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1211 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p209 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1214 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p210 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1217 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p211 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1219 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p31 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1221 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p142 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1222 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p205 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1223 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p32 G) → (p142 G) → (¬p144 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1224 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p144 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1225 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p206 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1226 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p32 G) → (p144 G) → (¬p146 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1227 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p146 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1228 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p207 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p32 G) → (p146 G) → (¬p148 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1230 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p148 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1231 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p208 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1232 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p32 G) → (p148 G) → (¬p150 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1233 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p150 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1234 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p209 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1235 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p32 G) → (p150 G) → (¬p152 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1236 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p152 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1237 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p210 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1239 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p154 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p211 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1243 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p32 G) → (p212 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1245 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1247 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p158 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1248 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p206 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1249 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p33 G) → (p158 G) → (¬p160 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1250 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p160 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1251 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p207 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1252 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p33 G) → (p160 G) → (¬p162 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1253 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p162 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1254 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p208 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1255 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p33 G) → (p162 G) → (¬p164 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1256 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p164 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1257 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p209 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1259 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p166 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1260 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p210 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p33 G) → (p166 G) → (¬p168 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1262 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p168 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1263 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p211 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1265 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p170 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1266 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p212 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1268 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p33 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1274 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p34 G) → (p174 G) → (¬p176 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1277 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p34 G) → (p176 G) → (¬p178 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p34 G) → (p180 G) → (¬p182 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p34 G) → (p182 G) → (¬p184 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1289 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p34 G) → (p184 G) → (¬p186 G) → (p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1292 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (¬p142 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1294 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p144 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1295 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p213 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1296 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p35 G) → (p144 G) → (¬p146 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1297 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p146 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1298 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p214 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1300 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p148 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1301 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p215 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1303 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p150 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1304 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p216 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1305 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p35 G) → (p150 G) → (¬p152 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1306 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p152 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1307 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p217 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1308 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p35 G) → (p152 G) → (¬p154 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1310 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p218 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1313 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p219 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1315 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p35 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1317 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p158 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p213 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1319 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p158 G) → (¬p160 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p160 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p214 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p160 G) → (¬p162 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1323 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p162 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1324 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p215 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p162 G) → (¬p164 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1326 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p164 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1327 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p216 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1328 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p164 G) → (¬p166 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1329 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p166 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1330 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p217 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1331 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p166 G) → (¬p168 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1332 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p168 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1333 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p218 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1334 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p168 G) → (¬p170 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1335 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p170 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1336 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p219 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1337 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p36 G) → (p170 G) → (¬p172 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1339 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p36 G) → (p220 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1342 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (¬p174 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1345 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p174 G) → (¬p176 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1348 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p176 G) → (¬p178 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1351 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p178 G) → (¬p180 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1354 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p180 G) → (¬p182 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1357 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p182 G) → (¬p184 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1360 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p184 G) → (¬p186 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p37 G) → (p186 G) → (¬p188 G) → (p220 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1368 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p221 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1369 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p160 G) → (¬p162 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p222 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1372 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p162 G) → (¬p164 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1374 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p223 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p164 G) → (¬p166 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1377 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p224 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p166 G) → (¬p168 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1380 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p225 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1381 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p168 G) → (¬p170 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1383 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p226 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p38 G) → (p170 G) → (¬p172 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1386 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p227 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1388 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p38 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1398 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p178 G) → (¬p180 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p180 G) → (¬p182 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p182 G) → (¬p184 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p184 G) → (¬p186 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p186 G) → (¬p188 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p39 G) → (p188 G) → (p228 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1424 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p40 G) → (p180 G) → (¬p182 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p40 G) → (p188 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1462 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p42 G) → (p126 G) → (¬p128 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1477 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p42 G) → (p136 G) → (¬p138 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1485 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p43 G) → (¬p142 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1488 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p43 G) → (p142 G) → (¬p144 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1491 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p43 G) → (p144 G) → (¬p146 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1497 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p43 G) → (p148 G) → (¬p150 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1500 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p43 G) → (p150 G) → (¬p152 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (¬p158 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1514 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p158 G) → (¬p160 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p160 G) → (¬p162 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p162 G) → (¬p164 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p164 G) → (¬p166 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p166 G) → (¬p168 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1532 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p44 G) → (p170 G) → (¬p172 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1536 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (¬p174 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1539 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p174 G) → (¬p176 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p176 G) → (¬p178 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1545 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p178 G) → (¬p180 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1548 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p180 G) → (¬p182 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1551 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p182 G) → (¬p184 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p45 G) → (p184 G) → (¬p186 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1558 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (¬p128 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1561 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p253 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1563 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p132 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1564 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p254 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1567 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p255 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1570 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p256 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1573 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p257 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1576 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p258 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1578 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p259 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1579 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p46 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1580 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (¬p142 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1581 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p47 G) → (p142 G) → (¬p144 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1583 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p253 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1585 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p146 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1586 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p254 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1587 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p47 G) → (p146 G) → (¬p148 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1588 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p148 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1589 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p255 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p150 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1592 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p256 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p152 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1595 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p257 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1598 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p258 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1601 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p259 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1603 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p47 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1605 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p158 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1606 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p253 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1607 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p158 G) → (¬p160 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1608 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p160 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1609 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p254 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1610 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p160 G) → (¬p162 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1611 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p162 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1612 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p255 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1613 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p162 G) → (¬p164 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p164 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1615 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p256 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1616 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p164 G) → (¬p166 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1617 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p166 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1618 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p257 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1619 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p166 G) → (¬p168 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x06K17

