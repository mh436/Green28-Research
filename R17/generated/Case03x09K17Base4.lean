import Case03x09K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K17

theorem h2086 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p96 G) → (p187 G) → (¬p189 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p189 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2088 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p239 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2089 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p96 G) → (p189 G) → (¬p191 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2090 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p191 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p193 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2094 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2101 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p97 G) → (p199 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2104 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p97 G) → (p201 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2107 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p97 G) → (p203 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2108 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p97 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2109 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p97 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2115 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p98 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2117 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p98 G) → (p211 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2120 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p98 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2132 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p99 G) → (p223 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2140 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p241 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2142 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p165 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2143 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p242 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2144 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p100 G) → (p165 G) → (¬p167 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2145 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p167 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2146 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p243 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2147 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p100 G) → (p167 G) → (¬p169 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2148 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p169 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2149 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p244 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2150 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p100 G) → (p169 G) → (¬p171 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2151 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p171 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2152 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p245 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2153 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p100 G) → (p171 G) → (¬p173 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2155 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p100 G) → (p246 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2156 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p100 G) → (p173 G) → (p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2159 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p175 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2160 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p242 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2162 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p177 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p243 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p101 G) → (p177 G) → (¬p179 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2165 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p179 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2166 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p244 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2167 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p101 G) → (p179 G) → (¬p181 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2168 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p181 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2169 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p245 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2170 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p101 G) → (p181 G) → (¬p183 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2171 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p183 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2172 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p246 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2173 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p101 G) → (p183 G) → (¬p185 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2174 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p101 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2178 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p187 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2180 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p102 G) → (p187 G) → (¬p189 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2181 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p189 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2182 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p244 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p102 G) → (p189 G) → (¬p191 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2184 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p191 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2185 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p245 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2186 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p102 G) → (p191 G) → (¬p193 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p193 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2189 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p102 G) → (p193 G) → (¬p195 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2190 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2191 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p102 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2194 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2196 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p199 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2199 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p201 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2200 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p245 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2202 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p203 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2205 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2206 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2207 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p103 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2210 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2211 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2213 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p211 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2216 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p213 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2219 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2220 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p217 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2221 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2222 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p104 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2229 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p105 G) → (p223 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2232 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p105 G) → (p224 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2233 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p105 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2236 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p105 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2243 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p106 G) → (p177 G) → (¬p179 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2244 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p179 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2245 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p249 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2246 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p106 G) → (p179 G) → (¬p181 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2247 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p181 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2248 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p250 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2249 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p106 G) → (p181 G) → (¬p183 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2250 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p183 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2251 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p251 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2252 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p106 G) → (p183 G) → (¬p185 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2253 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p185 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2254 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p106 G) → (p252 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2255 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p106 G) → (p185 G) → (p252 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2258 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p187 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2261 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p189 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2262 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p249 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2263 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p107 G) → (p189 G) → (¬p191 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p191 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2265 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p250 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2266 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p107 G) → (p191 G) → (¬p193 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2267 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p193 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2268 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p251 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2269 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p107 G) → (p193 G) → (¬p195 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2270 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p195 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2271 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p252 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p107 G) → (p195 G) → (¬p197 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2273 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p107 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2277 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p199 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p201 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2281 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p250 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2283 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p203 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p251 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2286 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p205 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p252 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p108 G) → (p205 G) → (¬p207 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2289 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2290 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p108 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2295 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p211 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2298 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p213 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2299 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p251 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p215 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2304 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p217 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2305 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2306 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p109 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2312 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p223 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2315 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p224 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2318 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2319 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2320 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2321 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p110 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2327 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p254 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2329 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p191 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2330 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p255 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p111 G) → (p191 G) → (¬p193 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p193 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p256 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2334 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p111 G) → (p193 G) → (¬p195 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2335 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p195 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p257 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2337 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p111 G) → (p195 G) → (¬p197 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2339 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p111 G) → (p258 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2340 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p111 G) → (p197 G) → (p258 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2346 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p201 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p255 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p112 G) → (p201 G) → (¬p203 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p203 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p256 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p112 G) → (p203 G) → (¬p205 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p205 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p257 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p112 G) → (p205 G) → (¬p207 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p207 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2356 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p258 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2357 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p112 G) → (p207 G) → (¬p209 G) → (p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2358 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p112 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2365 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p213 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2368 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p215 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2371 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p217 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p258 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2373 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p113 G) → (p217 G) → (¬p219 G) → (p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2374 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2375 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p113 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2380 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p223 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p224 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p225 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2390 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2391 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p114 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2397 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p260 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2399 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p203 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2400 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p261 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2401 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p115 G) → (p203 G) → (¬p205 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2402 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p205 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2403 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p262 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2405 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p207 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2406 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p263 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2407 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p115 G) → (p207 G) → (¬p209 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2408 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p209 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2409 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p115 G) → (p264 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2410 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p115 G) → (p209 G) → (p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2419 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p215 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2420 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p262 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2422 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p217 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2423 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p263 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2424 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p116 G) → (p217 G) → (¬p219 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2425 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p219 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2426 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p264 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2427 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p116 G) → (p219 G) → (¬p221 G) → (p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2428 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p116 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2435 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p117 G) → (p224 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2438 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p117 G) → (p225 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2441 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p117 G) → (p226 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2444 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p117 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2445 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p117 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2454 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p267 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2456 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p217 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2457 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p268 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2459 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p219 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2460 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p269 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2463 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p118 G) → (p270 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2464 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p118 G) → (p221 G) → (p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2470 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p224 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p225 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2474 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p268 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2476 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p226 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2477 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p269 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2478 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p119 G) → (p226 G) → (¬p227 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2479 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p227 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2480 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p270 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2481 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p119 G) → (p227 G) → (¬p228 G) → (p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2482 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p119 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2488 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p120 G) → (p272 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2491 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p120 G) → (p273 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p120 G) → (p274 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p120 G) → (p275 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2500 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p120 G) → (p276 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h2501 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p120 G) → (p228 G) → (p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2502 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h2503 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2504 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2505 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2506 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2507 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2508 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2509 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 7 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h2511 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2512 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2513 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2514 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2515 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2516 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2517 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2518 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h2520 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2521 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2522 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2523 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2524 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  omega

theorem h2525 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2526 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h2527 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2529 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 8 = G.x 1 + G.y 5)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 0 + G.y 7 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

end Green28R16.Case03x09K17

