import Case05x05K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h2103 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p246 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2104 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p181 G) → (p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2105 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2107 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p183 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2108 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p240 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2109 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p183 G) → (¬p184 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2110 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p184 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2111 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p241 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p184 G) → (¬p185 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2113 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p185 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2114 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p242 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p185 G) → (¬p186 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2116 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p186 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2117 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p243 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p186 G) → (¬p187 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2119 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p187 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2120 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p244 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2121 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p187 G) → (¬p188 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2122 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p188 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2123 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p245 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2124 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p188 G) → (¬p189 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2125 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p189 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2126 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p246 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2127 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p67 G) → (p189 G) → (¬p190 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2128 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p67 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2129 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2131 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p169 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2132 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p247 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2133 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p169 G) → (¬p171 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2134 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p171 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2135 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p248 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2136 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p171 G) → (¬p173 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2137 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p173 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2138 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p249 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2139 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p173 G) → (¬p175 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2140 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p175 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2141 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p250 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2142 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p175 G) → (¬p177 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2143 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p177 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2144 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p251 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2145 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p177 G) → (¬p179 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2146 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p179 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2147 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p252 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2148 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p179 G) → (¬p181 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2149 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p181 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2150 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p253 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2151 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p68 G) → (p181 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2152 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p68 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2155 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p247 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2156 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p183 G) → (¬p184 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2157 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p184 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2158 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p248 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2159 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p184 G) → (¬p185 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2160 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p185 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2161 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p249 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2162 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p185 G) → (¬p186 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2163 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p186 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2164 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p250 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2165 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p186 G) → (¬p187 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2166 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p187 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2167 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p251 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2168 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p187 G) → (¬p188 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p188 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2170 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p252 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2171 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p188 G) → (¬p189 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2172 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p189 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2173 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p253 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p189 G) → (¬p190 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2175 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p190 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2176 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p69 G) → (p254 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2177 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p69 G) → (p190 G) → (p254 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2178 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2181 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p255 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p185 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2184 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p256 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2185 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p185 G) → (¬p186 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2186 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p186 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2187 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p257 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2188 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p186 G) → (¬p187 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2189 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p187 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2190 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p258 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2191 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p187 G) → (¬p188 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2192 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p188 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2193 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p259 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2194 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p188 G) → (¬p189 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2195 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p189 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2196 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p260 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2197 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p189 G) → (¬p190 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2198 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p190 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2199 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p261 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2200 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p70 G) → (p190 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2201 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p70 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2204 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p71 G) → (p137 G) → (¬p139 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2207 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p71 G) → (p139 G) → (¬p141 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2219 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p71 G) → (p147 G) → (¬p149 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2226 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p151 G) → (¬p153 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2229 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p153 G) → (¬p155 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2232 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p155 G) → (¬p157 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2235 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p157 G) → (¬p159 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2238 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p159 G) → (¬p161 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2241 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p161 G) → (¬p163 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2244 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p72 G) → (p163 G) → (¬p165 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2249 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (¬p167 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2252 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p167 G) → (¬p169 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2255 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p169 G) → (¬p171 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2258 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p171 G) → (¬p173 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2261 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p173 G) → (¬p175 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p175 G) → (¬p177 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2267 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p177 G) → (¬p179 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2270 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p179 G) → (¬p181 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2273 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p73 G) → (p181 G) → (p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2281 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p184 G) → (¬p185 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2284 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p185 G) → (¬p186 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2287 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p186 G) → (¬p187 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p187 G) → (¬p188 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p188 G) → (¬p189 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p74 G) → (p189 G) → (¬p190 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2298 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2299 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (¬p153 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2302 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p279 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2304 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p157 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2305 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p280 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2307 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p159 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2308 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p281 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2310 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p161 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2311 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p282 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2313 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p163 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2314 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p283 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2316 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p165 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2317 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p284 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2319 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2320 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p75 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2321 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2323 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p169 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p279 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2326 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p171 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2327 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p280 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2328 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p171 G) → (¬p173 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2329 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p173 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2330 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p281 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p173 G) → (¬p175 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p175 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p282 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2334 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p175 G) → (¬p177 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2335 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p177 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p283 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2337 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p177 G) → (¬p179 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2338 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p179 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2339 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p284 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2340 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p179 G) → (¬p181 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2341 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p181 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2342 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p285 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2343 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p76 G) → (p181 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2344 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p76 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2347 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p279 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2349 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p184 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p280 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p184 G) → (¬p185 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p185 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p281 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p185 G) → (¬p186 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p186 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2356 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p282 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2357 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p186 G) → (¬p187 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2358 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p187 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2359 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p283 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2360 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p187 G) → (¬p188 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2361 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p188 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2362 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p284 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2363 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p188 G) → (¬p189 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2364 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p189 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2365 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p285 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2366 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p189 G) → (¬p190 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2367 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p190 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2368 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p77 G) → (p286 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2369 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p77 G) → (p190 G) → (p286 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2370 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2371 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (¬p169 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2374 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p287 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2376 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p173 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2377 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p288 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2379 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p175 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2380 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p289 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2381 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p78 G) → (p175 G) → (¬p177 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2382 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p177 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p290 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2385 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p179 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p291 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2389 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p292 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p78 G) → (p181 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2391 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2392 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p78 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2393 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2396 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p287 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2398 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p185 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2399 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p288 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2401 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p186 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p289 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2403 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p79 G) → (p186 G) → (¬p187 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2404 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p187 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2405 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p290 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2406 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p79 G) → (p187 G) → (¬p188 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2407 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p188 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2408 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p291 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2409 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p79 G) → (p188 G) → (¬p189 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2410 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p189 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2411 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p292 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2412 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p79 G) → (p189 G) → (¬p190 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2413 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p190 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2414 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p293 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2415 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p79 G) → (p190 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2416 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p79 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2418 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2421 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p295 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2424 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p296 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2427 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p297 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2430 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p298 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2433 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p299 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2436 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p300 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2438 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p301 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2439 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p80 G) → (p302 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2440 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (¬p199 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2441 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p199 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2442 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p231 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2443 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p199 G) → (¬p200 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2444 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p200 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2445 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p232 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2446 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p200 G) → (¬p201 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2447 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p201 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2448 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p233 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2449 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p201 G) → (¬p202 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2450 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p202 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2451 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p234 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2452 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p202 G) → (¬p203 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2453 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p203 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2454 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p235 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2455 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p203 G) → (¬p204 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2456 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p204 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2457 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p81 G) → (p236 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2458 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p81 G) → (p204 G) → (¬p205 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x05K17

