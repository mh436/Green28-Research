import Case03x09K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K17

theorem h869 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (p180 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h872 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h876 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p25 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h878 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p25 G) → (¬p145 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h880 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p25 G) → (p188 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h894 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p26 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h896 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p26 G) → (p200 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h917 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p28 G) → (¬p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h918 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h919 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h920 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p28 G) → (p152 G) → (¬p154 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h921 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p154 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h922 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p153 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h923 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p28 G) → (p154 G) → (¬p156 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h924 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p156 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p155 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h926 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p28 G) → (p156 G) → (¬p158 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h927 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p158 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h928 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h931 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p28 G) → (p159 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h936 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h937 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p29 G) → (¬p164 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h938 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p164 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h939 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p153 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h940 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p29 G) → (p164 G) → (¬p166 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h941 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p166 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h942 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p155 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h943 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p29 G) → (p166 G) → (¬p168 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h944 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p168 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p157 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p170 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h948 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p159 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h949 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p29 G) → (p170 G) → (¬p172 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h950 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p29 G) → (p172 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h954 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h955 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (¬p153 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h956 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p30 G) → (¬p176 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h957 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p176 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h958 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p155 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h959 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p30 G) → (p176 G) → (¬p178 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h960 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p178 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h961 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p157 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h962 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p30 G) → (p178 G) → (¬p180 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h963 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p180 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p159 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h966 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p30 G) → (p182 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h971 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h972 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (¬p153 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h973 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (¬p155 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h975 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (p188 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h977 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p31 G) → (p188 G) → (¬p190 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h978 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (p190 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h981 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (p192 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h984 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p31 G) → (p194 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h988 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (¬p153 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=7) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h989 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (¬p155 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h990 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h992 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (p200 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h995 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (p202 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h999 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p32 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1010 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p33 G) → (p212 G) → (¬p214 G) → (p161 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1016 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p34 G) → (¬p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1017 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1018 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1019 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p34 G) → (p164 G) → (¬p166 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1020 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p166 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p34 G) → (p166 G) → (¬p168 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1023 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1024 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1026 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1027 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p169 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1028 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p34 G) → (p170 G) → (¬p172 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1030 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p171 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1033 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p34 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1035 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1036 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p35 G) → (¬p176 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1037 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p176 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1038 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p165 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1039 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p35 G) → (p176 G) → (¬p178 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1040 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p178 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p167 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1042 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p35 G) → (p178 G) → (¬p180 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1043 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p180 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1044 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p169 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1045 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p35 G) → (p180 G) → (¬p182 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1046 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p182 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1047 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p171 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1048 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p35 G) → (p182 G) → (¬p184 G) → (p171 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1049 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p184 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1050 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p35 G) → (p173 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1053 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1054 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1055 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p36 G) → (¬p188 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1056 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p188 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1057 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p167 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1058 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p36 G) → (p188 G) → (¬p190 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1059 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p190 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1060 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p169 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1061 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p36 G) → (p190 G) → (¬p192 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1062 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p192 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1063 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p171 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1065 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p194 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1068 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p36 G) → (p196 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1070 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=7) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1071 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1072 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1074 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p200 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1077 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p202 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1078 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p171 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1080 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p204 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1081 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p173 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1083 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p37 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1093 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p38 G) → (p212 G) → (¬p214 G) → (p171 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1101 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p39 G) → (¬p176 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1102 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p176 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1103 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1104 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p39 G) → (p176 G) → (¬p178 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1105 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p178 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1107 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p39 G) → (p178 G) → (¬p180 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1108 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p180 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1110 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p39 G) → (p180 G) → (¬p182 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1111 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p182 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1113 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p39 G) → (p182 G) → (¬p184 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1114 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p39 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p40 G) → (¬p188 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1122 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p188 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p177 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1124 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p40 G) → (p188 G) → (¬p190 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1125 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p190 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1126 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p179 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1127 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p40 G) → (p190 G) → (¬p192 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1128 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p192 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1129 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p181 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1130 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p40 G) → (p192 G) → (¬p194 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1131 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p194 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1132 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p183 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p40 G) → (p194 G) → (¬p196 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p196 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p40 G) → (p185 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (¬p177 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1141 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p200 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1142 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p179 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p41 G) → (p200 G) → (¬p202 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p202 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p181 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1146 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p41 G) → (p202 G) → (¬p204 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1147 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p204 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p183 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1149 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p41 G) → (p204 G) → (¬p206 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1150 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p206 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p185 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1153 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p41 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1161 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p42 G) → (p212 G) → (¬p214 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1164 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p42 G) → (p214 G) → (¬p216 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1167 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p42 G) → (p216 G) → (¬p218 G) → (p185 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1171 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p43 G) → (¬p188 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1172 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p188 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1173 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1174 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p43 G) → (p188 G) → (¬p190 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1176 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1177 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p43 G) → (p190 G) → (¬p192 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1178 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p192 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1179 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1180 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p43 G) → (p192 G) → (¬p194 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1181 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p194 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1182 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1183 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p43 G) → (p194 G) → (¬p196 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1184 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p196 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1188 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p43 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p200 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p44 G) → (p200 G) → (¬p202 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1195 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p202 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1196 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p191 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1197 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p44 G) → (p202 G) → (¬p204 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1198 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p204 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1199 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p193 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1200 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p44 G) → (p204 G) → (¬p206 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1201 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p206 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1202 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p195 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1203 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p44 G) → (p206 G) → (¬p208 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1204 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p208 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1205 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p44 G) → (p197 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1206 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p44 G) → (p208 G) → (¬p210 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1213 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p45 G) → (p212 G) → (¬p214 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1216 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p45 G) → (p214 G) → (¬p216 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1219 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p45 G) → (p216 G) → (¬p218 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1222 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p45 G) → (p218 G) → (¬p220 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1228 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p46 G) → (p200 G) → (¬p202 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1230 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p46 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1231 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p46 G) → (p202 G) → (¬p204 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p46 G) → (p204 G) → (¬p206 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1236 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p46 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1237 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p46 G) → (p206 G) → (¬p208 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1239 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p46 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p46 G) → (p208 G) → (¬p210 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1248 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p47 G) → (p212 G) → (¬p214 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1251 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p47 G) → (p214 G) → (¬p216 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p47 G) → (p216 G) → (¬p218 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1257 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p47 G) → (p218 G) → (¬p220 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p212 G) → (¬p214 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1268 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p214 G) → (¬p216 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1271 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p216 G) → (¬p218 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1274 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p218 G) → (¬p220 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1277 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p220 G) → (¬p222 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1280 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p48 G) → (p222 G) → (p221 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1282 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p49 G) → (p124 G) → (¬p127 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1299 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p50 G) → (¬p140 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1302 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p50 G) → (p140 G) → (¬p142 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1305 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p50 G) → (p142 G) → (¬p144 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1319 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p51 G) → (¬p152 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1322 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p51 G) → (p152 G) → (¬p154 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1325 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p51 G) → (p154 G) → (¬p156 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1338 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p52 G) → (¬p164 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1341 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p52 G) → (p164 G) → (¬p166 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1344 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p52 G) → (p166 G) → (¬p168 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1356 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p53 G) → (¬p176 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1359 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p53 G) → (p176 G) → (¬p178 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p53 G) → (p178 G) → (¬p180 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1373 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p54 G) → (¬p188 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1376 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p54 G) → (p188 G) → (¬p190 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1389 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p55 G) → (¬p200 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1392 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p55 G) → (p200 G) → (¬p202 G) → (p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1404 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p56 G) → (¬p212 G) → (p234 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1411 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1414 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (p235 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (p236 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (p237 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (p238 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1426 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p57 G) → (p239 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p235 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1432 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p58 G) → (p152 G) → (¬p154 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1433 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p154 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p236 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1435 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p58 G) → (p154 G) → (¬p156 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x09K17

