import Case05x06K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h2126 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p70 G) → (p234 G) → (¬p236 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2129 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p70 G) → (p236 G) → (¬p238 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p70 G) → (p238 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2154 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p72 G) → (¬p183 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2155 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p183 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2156 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p246 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2157 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p72 G) → (p183 G) → (¬p185 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2158 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p185 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2159 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p247 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2160 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p72 G) → (p185 G) → (¬p187 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2161 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p187 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2162 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p248 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2163 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p72 G) → (p187 G) → (¬p189 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2164 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p189 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2165 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p249 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2166 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p72 G) → (p189 G) → (¬p191 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2167 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p191 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2168 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p250 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2171 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p251 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p72 G) → (p252 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2176 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2177 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (¬p197 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2178 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p197 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2179 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p247 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2180 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (p197 G) → (¬p199 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2181 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p199 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2182 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p248 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (p199 G) → (¬p201 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2184 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p201 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2185 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p249 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2186 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (p201 G) → (¬p203 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p203 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2188 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p250 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2189 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (p203 G) → (¬p205 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2190 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p205 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2192 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p73 G) → (p205 G) → (¬p207 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2193 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p207 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2196 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p73 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2197 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2198 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2199 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p74 G) → (¬p211 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2200 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p211 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2201 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p248 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2202 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p74 G) → (p211 G) → (¬p213 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2203 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p213 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2204 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p249 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2205 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p74 G) → (p213 G) → (¬p215 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2206 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p215 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p250 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2209 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p217 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2210 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p251 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2212 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p219 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p74 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2217 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2218 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2219 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2220 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p75 G) → (¬p225 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2221 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p225 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2223 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p75 G) → (p225 G) → (¬p227 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2224 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p227 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2225 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p250 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2226 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p75 G) → (p227 G) → (¬p229 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2227 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p229 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2230 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p231 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2233 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2234 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p75 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2237 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2238 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2239 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2241 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p239 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2244 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p240 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2247 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p241 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2250 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2251 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2252 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p76 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2254 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (¬p197 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2255 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p197 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2256 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p253 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2257 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (p197 G) → (¬p199 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2258 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p199 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2259 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p254 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2260 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (p199 G) → (¬p201 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2261 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p201 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2262 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p255 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2263 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (p201 G) → (¬p203 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p203 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2265 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p256 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2266 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (p203 G) → (¬p205 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2267 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p205 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2268 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p257 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2269 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p77 G) → (p205 G) → (¬p207 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2270 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p207 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2271 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p77 G) → (p258 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2276 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2277 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (¬p211 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2278 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p211 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2279 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p254 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2280 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (p211 G) → (¬p213 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2281 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p213 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2282 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p255 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2283 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (p213 G) → (¬p215 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2284 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p215 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2285 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p256 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2286 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (p215 G) → (¬p217 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2287 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p217 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2288 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p257 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2289 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (p217 G) → (¬p219 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p219 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2291 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p258 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2292 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p78 G) → (p219 G) → (¬p221 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p221 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p78 G) → (p259 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2297 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2298 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2300 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p225 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2301 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p255 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2302 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p79 G) → (p225 G) → (¬p227 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2303 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p227 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2304 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p256 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2305 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p79 G) → (p227 G) → (¬p229 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2306 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p229 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2307 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p257 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2308 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p79 G) → (p229 G) → (¬p231 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2309 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p231 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2310 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p258 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2311 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p79 G) → (p231 G) → (¬p233 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2312 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p233 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2313 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p259 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2315 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p79 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2317 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2318 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2319 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2321 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p239 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2323 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p80 G) → (p239 G) → (¬p240 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2324 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p240 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2326 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p80 G) → (p240 G) → (¬p241 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p241 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2329 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p80 G) → (p241 G) → (¬p242 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2330 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p242 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2333 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2334 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p80 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2336 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (¬p211 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2337 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p211 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p260 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p211 G) → (¬p213 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2340 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p213 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2341 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p261 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p213 G) → (¬p215 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p215 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p262 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p215 G) → (¬p217 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2346 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p217 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p263 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p217 G) → (¬p219 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p219 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p264 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p219 G) → (¬p221 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p221 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p265 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p221 G) → (¬p223 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2355 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p223 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2356 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p81 G) → (p266 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2357 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p81 G) → (p223 G) → (p266 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2358 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (¬p260 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2359 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (¬p225 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2360 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p225 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2361 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p261 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2362 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p225 G) → (¬p227 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2363 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p227 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p262 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p227 G) → (¬p229 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p229 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2367 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p263 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2368 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p229 G) → (¬p231 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2369 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p231 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p264 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p231 G) → (¬p233 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p233 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p265 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2374 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p233 G) → (¬p235 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2375 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p235 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2376 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p266 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2377 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p82 G) → (p235 G) → (¬p237 G) → (p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2378 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p82 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2379 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (¬p260 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2380 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2382 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p239 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2384 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p83 G) → (p239 G) → (¬p240 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2385 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p240 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p263 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2387 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p83 G) → (p240 G) → (¬p241 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p241 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p264 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p83 G) → (p241 G) → (¬p242 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p242 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2392 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p265 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2393 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p83 G) → (p242 G) → (¬p243 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2394 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p243 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2395 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p266 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2396 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p83 G) → (p243 G) → (¬p244 G) → (p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2397 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2398 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p83 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2400 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p225 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2401 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p267 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2402 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p225 G) → (¬p227 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p227 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2404 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p268 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2405 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p227 G) → (¬p229 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2406 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p229 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2407 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p269 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2408 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p229 G) → (¬p231 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2409 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p231 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p270 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2411 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p231 G) → (¬p233 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p233 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2413 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p271 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2414 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p233 G) → (¬p235 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2415 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p235 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2416 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p272 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2417 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p235 G) → (¬p237 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2418 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p237 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2419 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p84 G) → (p273 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2420 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p84 G) → (p237 G) → (p273 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2421 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2423 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p239 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2425 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p239 G) → (¬p240 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2426 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p240 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2427 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p269 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2428 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p240 G) → (¬p241 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2429 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p241 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2430 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p270 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2431 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p241 G) → (¬p242 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2432 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p242 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2433 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p271 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2434 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p242 G) → (¬p243 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2435 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p243 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2436 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p272 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2437 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p85 G) → (p243 G) → (¬p244 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2438 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p85 G) → (p244 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

end Green28R16.Case05x06K17

