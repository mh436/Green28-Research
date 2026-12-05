import Case05x05K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h2172 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p190 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2173 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p218 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p190 G) → (¬p191 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2175 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p191 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2176 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p219 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2177 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p191 G) → (¬p192 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2178 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p192 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2179 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p220 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2180 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p192 G) → (¬p193 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2181 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p193 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2182 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p221 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p193 G) → (¬p194 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2188 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (¬p195 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2189 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p195 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2190 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p217 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2191 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (p195 G) → (¬p196 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2192 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p196 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2193 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p218 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2194 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (p196 G) → (¬p197 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2195 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p197 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2196 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p219 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2197 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (p197 G) → (¬p198 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2198 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p198 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2199 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p220 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2200 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (p198 G) → (¬p199 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2201 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p199 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2202 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p221 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2203 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p82 G) → (p199 G) → (¬p200 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2204 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p200 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2207 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p82 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2208 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2209 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2211 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p202 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2212 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p218 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2213 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p83 G) → (p202 G) → (¬p203 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2214 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p203 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p219 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2216 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p83 G) → (p203 G) → (¬p204 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p204 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2218 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p220 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2219 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p83 G) → (p204 G) → (¬p205 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2220 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p205 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2221 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p221 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2223 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p206 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2226 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2227 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p83 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2229 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2230 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2232 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p209 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2235 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p210 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2238 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p211 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p212 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2244 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2245 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2246 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p84 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2248 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p195 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2249 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p223 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2250 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p195 G) → (¬p196 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2251 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p196 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2252 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p224 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2253 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p196 G) → (¬p197 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2254 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p197 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2255 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p225 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2256 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p197 G) → (¬p198 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2257 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p198 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2258 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p226 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2259 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p198 G) → (¬p199 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2260 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p199 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2261 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p227 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2262 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p199 G) → (¬p200 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2263 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p200 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2264 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p228 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2265 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p200 G) → (¬p201 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2266 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p201 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2267 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p85 G) → (p229 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2268 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p85 G) → (p201 G) → (p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2269 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2271 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p202 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2272 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p224 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2273 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p202 G) → (¬p203 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2274 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p203 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2275 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p225 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2276 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p203 G) → (¬p204 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2277 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p204 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2278 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p226 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2279 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p204 G) → (¬p205 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2280 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p205 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2281 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p227 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2282 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p205 G) → (¬p206 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2283 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p206 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p228 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p206 G) → (¬p207 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2286 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p207 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p229 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p86 G) → (p207 G) → (¬p208 G) → (p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2289 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p86 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2290 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2291 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2293 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p209 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2296 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p210 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2299 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p211 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p227 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2302 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p212 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2304 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p87 G) → (p212 G) → (¬p213 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2305 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p213 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2308 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2309 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p87 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2311 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p202 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2314 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p203 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2315 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p231 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2316 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p203 G) → (¬p204 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2317 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p204 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2318 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p232 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2319 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p204 G) → (¬p205 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2320 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p205 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2321 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p233 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2322 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p205 G) → (¬p206 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2323 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p206 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p234 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2325 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p206 G) → (¬p207 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2326 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p207 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2327 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p235 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2328 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p207 G) → (¬p208 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2329 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p208 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2330 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p88 G) → (p236 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p88 G) → (p208 G) → (p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2332 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (¬p230 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2334 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p209 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p209 G) → (¬p210 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2337 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p210 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p232 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p210 G) → (¬p211 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2340 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p211 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2341 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p233 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p211 G) → (¬p212 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p212 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p234 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p212 G) → (¬p213 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2346 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p213 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p235 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p213 G) → (¬p214 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p214 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p236 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p89 G) → (p214 G) → (¬p215 G) → (p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2352 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p89 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2354 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p209 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2357 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p210 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2358 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p238 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2359 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p210 G) → (¬p211 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2360 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p211 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2361 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p239 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2362 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p211 G) → (¬p212 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2363 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p212 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p240 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p212 G) → (¬p213 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p213 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2367 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p241 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2368 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p213 G) → (¬p214 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2369 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p214 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p242 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p214 G) → (¬p215 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p215 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p90 G) → (p243 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2374 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p90 G) → (p215 G) → (p243 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2376 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p188 G) → (¬p189 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2379 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p189 G) → (¬p190 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2382 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p190 G) → (¬p191 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2385 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p191 G) → (¬p192 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p192 G) → (¬p193 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p91 G) → (p193 G) → (¬p194 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2396 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (¬p195 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2399 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p195 G) → (¬p196 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2402 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p196 G) → (¬p197 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2405 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p197 G) → (¬p198 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2408 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p198 G) → (¬p199 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2411 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p199 G) → (¬p200 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2414 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p200 G) → (¬p201 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2417 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p92 G) → (p201 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2422 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p202 G) → (¬p203 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2425 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p203 G) → (¬p204 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2428 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p204 G) → (¬p205 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2431 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p205 G) → (¬p206 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2434 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p206 G) → (¬p207 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2437 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p93 G) → (p207 G) → (¬p208 G) → (p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2447 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p94 G) → (p210 G) → (¬p211 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2453 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p94 G) → (p212 G) → (¬p213 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2456 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p94 G) → (p213 G) → (¬p214 G) → (p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2459 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2462 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p258 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2463 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p196 G) → (¬p197 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2464 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p197 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2465 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p259 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2466 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p197 G) → (¬p198 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2467 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p198 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2468 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p260 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2469 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p198 G) → (¬p199 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2470 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p199 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2471 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p261 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p199 G) → (¬p200 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p200 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2474 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p262 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2475 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p200 G) → (¬p201 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2476 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p201 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2477 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p263 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2478 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p95 G) → (p201 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2479 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p95 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2481 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p202 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2482 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p258 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2483 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p202 G) → (¬p203 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2484 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p203 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2485 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p259 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2486 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p203 G) → (¬p204 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2487 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p204 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2488 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p260 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2489 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p204 G) → (¬p205 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2490 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p205 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2491 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p261 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2492 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p205 G) → (¬p206 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2493 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p206 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2494 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p262 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2495 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p206 G) → (¬p207 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2496 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p207 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2497 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p263 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2498 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p207 G) → (¬p208 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2499 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p208 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2500 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p96 G) → (p264 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2501 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p96 G) → (p208 G) → (p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2504 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p209 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2507 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p210 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2508 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p260 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2509 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p97 G) → (p210 G) → (¬p211 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2510 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p211 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2511 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p261 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2513 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p212 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2514 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p262 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2515 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p97 G) → (p212 G) → (¬p213 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2516 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p213 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2517 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p97 G) → (p263 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2518 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p97 G) → (p213 G) → (¬p214 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x05K16

