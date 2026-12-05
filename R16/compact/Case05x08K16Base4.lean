import Case05x08K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K16

theorem h2819 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p167 G) → (p322 G) → (¬p324 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2825 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p167 G) → (p326 G) → (¬p328 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2830 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p168 G) → (¬p330 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2833 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p168 G) → (p330 G) → (¬p332 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2836 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p168 G) → (p332 G) → (¬p334 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2839 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p168 G) → (p334 G) → (¬p336 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2842 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p168 G) → (p336 G) → (p401 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2847 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p169 G) → (p338 G) → (¬p340 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2850 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p169 G) → (p340 G) → (¬p342 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2851 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p169 G) → (p342 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2860 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p170 G) → (p346 G) → (¬p348 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2863 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p170 G) → (p348 G) → (¬p350 G) → (p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2864 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p170 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2868 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p171 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2870 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p171 G) → (p354 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2873 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p171 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2874 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p171 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2880 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p172 G) → (p332 G) → (¬p334 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p172 G) → (p403 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2883 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p172 G) → (p334 G) → (¬p336 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2886 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p172 G) → (p336 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2888 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p173 G) → (¬p338 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2890 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p402 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2891 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p173 G) → (p338 G) → (¬p340 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2892 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p340 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2893 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p403 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2894 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p173 G) → (p340 G) → (¬p342 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2895 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p342 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2896 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p404 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2897 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p173 G) → (p342 G) → (¬p344 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2898 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p344 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2899 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p173 G) → (p405 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2900 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p173 G) → (p344 G) → (p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2902 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p174 G) → (¬p346 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2905 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p174 G) → (p346 G) → (¬p348 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p174 G) → (p348 G) → (¬p350 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2909 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p174 G) → (p350 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2911 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p174 G) → (p350 G) → (¬p352 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2919 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p175 G) → (p355 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2921 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p175 G) → (p355 G) → (¬p356 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2922 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p175 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2925 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p176 G) → (p338 G) → (¬p340 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2928 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p176 G) → (p340 G) → (¬p342 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2930 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p176 G) → (p407 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2931 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p176 G) → (p342 G) → (¬p344 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p176 G) → (p344 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2939 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p177 G) → (p346 G) → (¬p348 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2942 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p177 G) → (p348 G) → (¬p350 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2943 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p177 G) → (p350 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2945 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p177 G) → (p350 G) → (¬p352 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2946 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p177 G) → (p352 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p177 G) → (p352 G) → (p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2954 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p178 G) → (p355 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2956 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p178 G) → (p355 G) → (¬p356 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2957 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p178 G) → (p356 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2959 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p178 G) → (p356 G) → (¬p357 G) → (p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2960 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p178 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2968 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p179 G) → (p350 G) → (¬p352 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2970 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p179 G) → (p412 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2971 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p179 G) → (p352 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2979 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p180 G) → (p355 G) → (¬p356 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2982 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p180 G) → (p356 G) → (¬p357 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2983 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p180 G) → (p357 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2985 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p180 G) → (p357 G) → (p413 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2992 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p181 G) → (p415 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2993 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p181 G) → (p356 G) → (¬p357 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2995 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p181 G) → (p416 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2996 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p181 G) → (p357 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2997 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p181 G) → (p417 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3000 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p182 G) → (p308 G) → (¬p310 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3010 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p183 G) → (p314 G) → (¬p316 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3013 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p183 G) → (p316 G) → (¬p318 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3016 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p183 G) → (p318 G) → (¬p320 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3021 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p184 G) → (¬p322 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3024 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p184 G) → (p322 G) → (¬p324 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3027 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p184 G) → (p324 G) → (¬p326 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3030 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p184 G) → (p326 G) → (¬p328 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3033 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p184 G) → (p328 G) → (p425 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3035 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p185 G) → (¬p330 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3038 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p185 G) → (p330 G) → (¬p332 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3041 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p185 G) → (p332 G) → (¬p334 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3044 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p185 G) → (p334 G) → (¬p336 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3048 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p186 G) → (¬p338 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3051 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p186 G) → (p338 G) → (¬p340 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3054 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p186 G) → (p340 G) → (¬p342 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3060 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p187 G) → (¬p346 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3063 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p187 G) → (p346 G) → (¬p348 G) → (p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3080 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p189 G) → (p426 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3086 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p189 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3091 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p190 G) → (p324 G) → (¬p326 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3094 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p190 G) → (p326 G) → (¬p328 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p190 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3102 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p191 G) → (p330 G) → (¬p332 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3105 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p191 G) → (p332 G) → (¬p334 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3106 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p191 G) → (p334 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3108 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p191 G) → (p334 G) → (¬p336 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3111 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p191 G) → (p336 G) → (p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3114 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p192 G) → (p338 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3116 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p192 G) → (p338 G) → (¬p340 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3117 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p192 G) → (p340 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p192 G) → (p340 G) → (¬p342 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3120 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p192 G) → (p342 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3121 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p192 G) → (p429 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3122 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p192 G) → (p342 G) → (¬p344 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3126 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p193 G) → (¬p346 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3129 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p193 G) → (p346 G) → (¬p348 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3130 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p193 G) → (p348 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3132 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p193 G) → (p348 G) → (¬p350 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3133 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p193 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3134 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p193 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3137 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p194 G) → (¬p428 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3139 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p194 G) → (p354 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3142 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p194 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3143 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p194 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3160 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p196 G) → (p332 G) → (¬p334 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3171 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p197 G) → (p338 G) → (¬p340 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3174 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p197 G) → (p340 G) → (¬p342 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3177 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p197 G) → (p342 G) → (¬p344 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3180 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p197 G) → (p344 G) → (p433 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3185 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p198 G) → (p346 G) → (¬p348 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3188 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p198 G) → (p348 G) → (¬p350 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3191 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p198 G) → (p350 G) → (¬p352 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3192 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p198 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3199 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p199 G) → (p355 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3201 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p199 G) → (p355 G) → (¬p356 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3202 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p199 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3208 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p200 G) → (p434 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3218 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p201 G) → (p434 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3219 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p201 G) → (p340 G) → (¬p342 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3222 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p201 G) → (p342 G) → (¬p344 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3225 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p201 G) → (p344 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3230 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p202 G) → (p346 G) → (¬p348 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3233 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p202 G) → (p348 G) → (¬p350 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3235 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p202 G) → (p436 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3236 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p202 G) → (p350 G) → (¬p352 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3237 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p202 G) → (p352 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3238 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p202 G) → (p437 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3239 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p202 G) → (p352 G) → (p437 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3245 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p203 G) → (p355 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3247 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p203 G) → (p355 G) → (¬p356 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3248 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p203 G) → (p356 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3250 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p203 G) → (p356 G) → (¬p357 G) → (p437 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3251 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p203 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3262 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p204 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3267 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p205 G) → (p348 G) → (¬p350 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3270 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p205 G) → (p350 G) → (¬p352 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3273 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p205 G) → (p352 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3274 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p205 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3281 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p206 G) → (p355 G) → (¬p356 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3284 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p206 G) → (p356 G) → (¬p357 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3285 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p206 G) → (p357 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3286 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p206 G) → (p441 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3287 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p206 G) → (p357 G) → (p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3292 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p207 G) → (p442 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3298 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p207 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3308 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p208 G) → (p444 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3309 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p208 G) → (p357 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3310 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p208 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3318 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p209 G) → (p447 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3320 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p209 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3321 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p209 G) → (p449 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3322 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p210 G) → (¬p362 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3323 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p210 G) → (p362 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3324 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p210 G) → (p390 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3325 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p210 G) → (p362 G) → (¬p363 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3328 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p210 G) → (p363 G) → (¬p364 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3335 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p211 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3336 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p211 G) → (¬p366 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3337 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p211 G) → (p366 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3339 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p211 G) → (p366 G) → (¬p367 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3348 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p212 G) → (¬p391 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3371 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p214 G) → (¬p393 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3396 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p217 G) → (¬p366 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3397 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p217 G) → (p366 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3398 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p217 G) → (p394 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3399 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p217 G) → (p366 G) → (¬p367 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3400 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p217 G) → (p367 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3401 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p217 G) → (p395 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3402 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p217 G) → (p367 G) → (¬p368 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3403 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p217 G) → (p368 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3405 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p217 G) → (p368 G) → (¬p369 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3409 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p218 G) → (¬p394 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3410 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p218 G) → (¬p370 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3411 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p218 G) → (p370 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3413 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p218 G) → (p370 G) → (¬p371 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3414 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p218 G) → (p371 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3416 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p218 G) → (p371 G) → (¬p372 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3422 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p219 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3424 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p219 G) → (p374 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3427 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p219 G) → (p375 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3434 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p220 G) → (¬p396 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3436 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p220 G) → (p378 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3440 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p220 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3445 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p221 G) → (¬p397 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3447 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p221 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3460 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p223 G) → (¬p370 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3463 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p223 G) → (p370 G) → (¬p371 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3465 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p223 G) → (p399 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3466 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p223 G) → (p371 G) → (¬p372 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3467 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p223 G) → (p372 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3477 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p224 G) → (p374 G) → (¬p375 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3480 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p224 G) → (p375 G) → (¬p376 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3481 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p224 G) → (p376 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3494 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p225 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3500 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p226 G) → (p382 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3504 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p226 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3509 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p227 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3511 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p227 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3513 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p227 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3518 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p228 G) → (p374 G) → (¬p375 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3521 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p228 G) → (p375 G) → (¬p376 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3524 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p228 G) → (p376 G) → (¬p377 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3527 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p228 G) → (p377 G) → (p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3529 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p229 G) → (¬p378 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3530 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p229 G) → (p378 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3532 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p229 G) → (p378 G) → (¬p379 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3535 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p229 G) → (p379 G) → (¬p380 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3538 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p229 G) → (p380 G) → (¬p381 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3539 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p229 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3543 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p230 G) → (p382 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3548 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p230 G) → (p383 G) → (¬p384 G) → (p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3555 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p231 G) → (p386 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3558 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p231 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3559 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p231 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3565 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p379 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3566 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p407 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3567 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p232 G) → (p379 G) → (¬p380 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3568 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p380 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3569 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p408 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3570 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p232 G) → (p380 G) → (¬p381 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3571 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p381 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3572 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p232 G) → (p409 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3573 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p232 G) → (p381 G) → (p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3579 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p233 G) → (p383 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3581 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p233 G) → (p383 G) → (¬p384 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3582 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p233 G) → (p384 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3584 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p233 G) → (p384 G) → (¬p385 G) → (p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3585 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p233 G) → (p385 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3592 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p234 G) → (p387 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3595 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p234 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x08K16

