import Case03x09K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K16

theorem h1000 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p41 G) → (p189 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1002 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p41 G) → (p189 G) → (¬p191 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1003 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p41 G) → (p191 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1014 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p42 G) → (p197 G) → (¬p199 G) → (p172 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1017 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p42 G) → (p199 G) → (¬p201 G) → (p174 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1024 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p43 G) → (p177 G) → (¬p179 G) → (p176 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1026 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p43 G) → (p178 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1027 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p43 G) → (p179 G) → (¬p181 G) → (p178 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1028 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p43 G) → (p181 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1029 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p43 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1030 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p43 G) → (p181 G) → (¬p183 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1032 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p43 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1033 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p43 G) → (p183 G) → (¬p185 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1039 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p187 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p44 G) → (p187 G) → (¬p189 G) → (p178 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1042 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p189 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1043 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p180 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1044 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p44 G) → (p189 G) → (¬p191 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1045 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p191 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1046 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p182 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1047 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p44 G) → (p191 G) → (¬p193 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1048 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p193 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1049 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p184 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1051 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p44 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1057 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p45 G) → (p197 G) → (¬p199 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1060 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p45 G) → (p199 G) → (¬p201 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p45 G) → (p201 G) → (¬p203 G) → (p184 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1069 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p46 G) → (p187 G) → (¬p189 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1071 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p46 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1072 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p46 G) → (p189 G) → (¬p191 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p46 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1075 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p46 G) → (p191 G) → (¬p193 G) → (p190 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1078 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p46 G) → (p193 G) → (¬p195 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1086 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p47 G) → (p197 G) → (¬p199 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1089 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p47 G) → (p199 G) → (¬p201 G) → (p190 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1092 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p47 G) → (p201 G) → (¬p203 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1095 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p47 G) → (p203 G) → (¬p205 G) → (p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1100 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p48 G) → (p197 G) → (¬p199 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1103 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p48 G) → (p199 G) → (¬p201 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1106 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p48 G) → (p201 G) → (¬p203 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1109 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p48 G) → (p203 G) → (¬p205 G) → (p202 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1112 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p48 G) → (p205 G) → (p204 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1114 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p49 G) → (p124 G) → (¬p127 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1128 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p50 G) → (¬p137 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1131 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p50 G) → (p137 G) → (¬p139 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1145 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p51 G) → (¬p147 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1148 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p51 G) → (p147 G) → (¬p149 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1161 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p52 G) → (¬p157 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1164 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p52 G) → (p157 G) → (¬p159 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1176 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p53 G) → (¬p167 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1179 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p53 G) → (p167 G) → (¬p169 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p54 G) → (¬p177 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1203 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p55 G) → (¬p187 G) → (p215 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1220 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p57 G) → (¬p137 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1223 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p57 G) → (p216 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1224 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p57 G) → (p139 G) → (¬p141 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1226 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p57 G) → (p217 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p57 G) → (p218 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1232 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p57 G) → (p219 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1237 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p216 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1239 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p149 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p217 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1242 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p151 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1243 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p218 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1246 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p58 G) → (p219 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1253 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p157 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1254 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p217 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1255 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p59 G) → (p157 G) → (¬p159 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1256 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p159 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1257 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p218 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1258 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p59 G) → (p159 G) → (¬p161 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1259 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p161 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1260 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p59 G) → (p219 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p59 G) → (p161 G) → (¬p163 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1267 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p60 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1269 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p60 G) → (p167 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p60 G) → (p167 G) → (¬p169 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1272 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p60 G) → (p169 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1273 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p60 G) → (p219 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1274 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p60 G) → (p169 G) → (¬p171 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1275 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p60 G) → (p171 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1282 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p61 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1284 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p61 G) → (p177 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1286 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p61 G) → (p177 G) → (¬p179 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1287 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p61 G) → (p179 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1290 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p61 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1295 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p62 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1298 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p62 G) → (p187 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1316 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p64 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1319 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p64 G) → (p221 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p64 G) → (p222 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p64 G) → (p223 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1328 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p64 G) → (p224 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1333 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p65 G) → (p221 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1336 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p65 G) → (p222 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1339 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p65 G) → (p223 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1340 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p65 G) → (p161 G) → (¬p163 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1342 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p65 G) → (p224 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1349 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p167 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1350 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p222 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1351 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p66 G) → (p167 G) → (¬p169 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p169 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1353 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p223 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p66 G) → (p169 G) → (¬p171 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p171 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1356 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p66 G) → (p224 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1357 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p66 G) → (p171 G) → (¬p173 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p67 G) → (p177 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1367 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p67 G) → (p177 G) → (¬p179 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1368 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p67 G) → (p179 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1369 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p67 G) → (p224 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1370 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p67 G) → (p179 G) → (¬p181 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p67 G) → (p181 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1374 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p67 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1377 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p68 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1378 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p68 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1380 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p68 G) → (p187 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1382 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p68 G) → (p187 G) → (¬p189 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1383 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p68 G) → (p189 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1386 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p68 G) → (p191 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1396 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p69 G) → (p197 G) → (¬p199 G) → (p225 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1401 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1404 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (p226 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1407 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (p227 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1410 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (p228 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1413 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (p229 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1415 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p70 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1418 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p226 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1421 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p227 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p171 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1424 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p228 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1425 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p71 G) → (p171 G) → (¬p173 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1427 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p229 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1430 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p71 G) → (p230 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p177 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p72 G) → (p177 G) → (¬p179 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1437 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p179 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1438 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p228 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1439 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p72 G) → (p179 G) → (¬p181 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1440 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p181 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1441 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p229 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1442 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p72 G) → (p181 G) → (¬p183 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1443 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p183 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1444 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p72 G) → (p230 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1450 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p187 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1452 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p73 G) → (p187 G) → (¬p189 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1453 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p189 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1454 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p229 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1455 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p73 G) → (p189 G) → (¬p191 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p191 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1457 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p230 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1459 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p73 G) → (p193 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1467 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p74 G) → (p197 G) → (¬p199 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1470 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p74 G) → (p199 G) → (¬p201 G) → (p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1477 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p75 G) → (p231 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1480 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p75 G) → (p232 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1483 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p75 G) → (p233 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1486 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p75 G) → (p234 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p75 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1494 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p76 G) → (p232 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p76 G) → (p179 G) → (¬p181 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1496 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p76 G) → (p181 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1497 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p76 G) → (p233 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1498 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p76 G) → (p181 G) → (¬p183 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1500 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p76 G) → (p234 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1503 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p76 G) → (p235 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p189 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1511 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p233 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1512 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p77 G) → (p189 G) → (¬p191 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1513 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p191 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1514 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p234 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1515 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p77 G) → (p191 G) → (¬p193 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1516 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p193 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1517 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p235 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1519 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p77 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1528 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p78 G) → (p199 G) → (¬p201 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1531 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p78 G) → (p201 G) → (¬p203 G) → (p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1537 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p79 G) → (p236 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1540 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p79 G) → (p237 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1543 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p79 G) → (p238 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1546 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p79 G) → (p239 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1548 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p79 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1554 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p80 G) → (p237 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1557 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p80 G) → (p238 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p80 G) → (p193 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1560 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p80 G) → (p239 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1561 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p80 G) → (p193 G) → (¬p195 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1563 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p80 G) → (p240 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1575 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p81 G) → (p201 G) → (¬p203 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p81 G) → (p203 G) → (¬p205 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1583 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p82 G) → (p241 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p82 G) → (p242 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p82 G) → (p243 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1592 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p82 G) → (p244 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p82 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1607 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p83 G) → (p203 G) → (¬p205 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1610 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p83 G) → (p205 G) → (p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1624 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p84 G) → (p205 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1626 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p85 G) → (¬p136 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1629 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p85 G) → (p136 G) → (¬p138 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1635 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p85 G) → (p140 G) → (¬p142 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1643 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p86 G) → (¬p146 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1649 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p86 G) → (p148 G) → (¬p150 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1652 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p86 G) → (p150 G) → (¬p152 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1659 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p87 G) → (¬p156 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1662 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p87 G) → (p156 G) → (¬p158 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1665 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p87 G) → (p158 G) → (¬p160 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p88 G) → (¬p166 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1677 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p88 G) → (p166 G) → (¬p168 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1733 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p93 G) → (p146 G) → (¬p148 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1736 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p93 G) → (p148 G) → (¬p150 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1739 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p93 G) → (p150 G) → (¬p152 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1742 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p93 G) → (p152 G) → (¬p154 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1746 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1748 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p156 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1749 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p217 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p94 G) → (p156 G) → (¬p158 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1751 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p158 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1752 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p218 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1753 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p94 G) → (p158 G) → (¬p160 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1754 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p160 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1755 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p219 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1756 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p94 G) → (p160 G) → (¬p162 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1757 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p94 G) → (p162 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1763 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p95 G) → (¬p166 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1766 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p95 G) → (p166 G) → (¬p168 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p95 G) → (p168 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1769 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p95 G) → (p168 G) → (¬p170 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p95 G) → (p170 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1779 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (p176 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1780 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (p219 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1781 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (¬p96 G) → (p176 G) → (¬p178 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (p178 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1786 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p96 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1790 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p97 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1793 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p97 G) → (p186 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1796 {s : Nat} (G : Grid 3 9 s) (cap : s≤16) :
    (p97 G) → (p188 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

end Green28R16.Case03x09K16

