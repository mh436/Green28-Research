import Case04x08K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h2735 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p146 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2742 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p147 G) → (p322 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2743 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p147 G) → (p240 G) → (¬p242 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2745 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p147 G) → (p323 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2746 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p147 G) → (p242 G) → (¬p244 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2748 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p147 G) → (p324 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2749 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p147 G) → (p244 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2750 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p147 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2753 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p321 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2756 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p322 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2758 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p250 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2759 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p323 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2760 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p148 G) → (p250 G) → (¬p252 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2761 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p252 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2762 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p324 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2763 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p148 G) → (p252 G) → (¬p254 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2764 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p254 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2765 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p148 G) → (p325 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2766 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p148 G) → (p254 G) → (p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2772 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p149 G) → (p257 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2775 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p149 G) → (p258 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2777 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p149 G) → (p258 G) → (¬p259 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2778 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p149 G) → (p259 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p149 G) → (p325 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2780 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p149 G) → (p259 G) → (¬p260 G) → (p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2781 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p149 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2788 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p150 G) → (p327 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2791 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p150 G) → (p328 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2792 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p150 G) → (p252 G) → (¬p254 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2794 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p150 G) → (p329 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2795 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p150 G) → (p254 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2796 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p150 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2808 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p151 G) → (p329 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2809 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p151 G) → (p259 G) → (¬p260 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2810 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p151 G) → (p260 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2811 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p151 G) → (p330 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2812 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p151 G) → (p260 G) → (p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2822 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p152 G) → (p333 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2825 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p152 G) → (p334 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2827 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p152 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2828 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (¬p266 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2831 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (p266 G) → (¬p267 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2834 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (p267 G) → (¬p268 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2837 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (p268 G) → (¬p269 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2840 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (p269 G) → (¬p270 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2843 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p153 G) → (p270 G) → (p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2845 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p154 G) → (¬p271 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2848 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p154 G) → (p271 G) → (¬p272 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2851 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p154 G) → (p272 G) → (¬p273 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2854 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p154 G) → (p273 G) → (¬p274 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2857 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p154 G) → (p274 G) → (¬p275 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2861 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p155 G) → (¬p276 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2864 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p155 G) → (p276 G) → (¬p277 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2867 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p155 G) → (p277 G) → (¬p278 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2870 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p155 G) → (p278 G) → (¬p279 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2876 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p156 G) → (¬p281 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2879 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p156 G) → (p281 G) → (¬p282 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p156 G) → (p282 G) → (¬p283 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2890 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p157 G) → (¬p286 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2922 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p306 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2923 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p160 G) → (p271 G) → (¬p272 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2924 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p272 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2925 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p307 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2926 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p160 G) → (p272 G) → (¬p273 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2927 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p273 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2928 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p308 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2929 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p160 G) → (p273 G) → (¬p274 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2930 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p274 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2931 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p309 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2932 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p160 G) → (p274 G) → (¬p275 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2934 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p160 G) → (p310 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2935 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p160 G) → (p275 G) → (p310 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2938 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p276 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2939 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p307 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2940 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p161 G) → (p276 G) → (¬p277 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2941 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p277 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2942 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p308 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2943 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p161 G) → (p277 G) → (¬p278 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2944 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p278 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2945 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p309 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2946 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p161 G) → (p278 G) → (¬p279 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2947 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p279 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2948 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p310 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2949 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p161 G) → (p279 G) → (¬p280 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2950 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p161 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2952 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2954 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p281 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2955 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p308 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2956 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p162 G) → (p281 G) → (¬p282 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2957 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p282 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2958 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p309 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2959 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p162 G) → (p282 G) → (¬p283 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2960 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p283 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2962 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p162 G) → (p283 G) → (¬p284 G) → (p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2963 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2964 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p162 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2967 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2969 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (p286 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2972 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (p287 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2975 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (p288 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2976 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2977 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p163 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2980 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2981 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2983 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (p291 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2986 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2987 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2988 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2989 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p164 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2994 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p165 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2996 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p165 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2998 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p165 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2999 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p165 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3000 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p165 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3005 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p277 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3006 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p312 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3007 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p166 G) → (p277 G) → (¬p278 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3008 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p278 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3009 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p313 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3010 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p166 G) → (p278 G) → (¬p279 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3011 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p279 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3012 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p314 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3013 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p166 G) → (p279 G) → (¬p280 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3015 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p166 G) → (p315 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3016 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p166 G) → (p280 G) → (p315 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3020 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p312 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3022 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p282 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3023 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p313 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3024 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p167 G) → (p282 G) → (¬p283 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3025 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p283 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3026 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p314 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3027 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p167 G) → (p283 G) → (¬p284 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3028 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p284 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3029 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p315 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3030 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p167 G) → (p284 G) → (¬p285 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3031 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p167 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3038 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p168 G) → (p287 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3040 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p168 G) → (p287 G) → (¬p288 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3041 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p168 G) → (p288 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3043 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p168 G) → (p288 G) → (¬p289 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3044 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p168 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3045 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p168 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3050 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p169 G) → (p291 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3053 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p169 G) → (p292 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p169 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3057 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p169 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3058 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p169 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3062 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3064 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (p296 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3067 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3068 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3069 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3070 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p170 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3077 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p171 G) → (p282 G) → (¬p283 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3078 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p283 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3079 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p318 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3080 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p171 G) → (p283 G) → (¬p284 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3081 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p284 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3082 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p319 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3083 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p171 G) → (p284 G) → (¬p285 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3084 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p285 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3085 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p171 G) → (p320 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3086 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p171 G) → (p285 G) → (p320 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3092 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p287 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3093 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p318 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3094 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p172 G) → (p287 G) → (¬p288 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p288 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p319 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3097 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p172 G) → (p288 G) → (¬p289 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3098 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p289 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3099 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p320 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3100 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p172 G) → (p289 G) → (¬p290 G) → (p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3101 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p172 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3108 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p173 G) → (p292 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3111 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p173 G) → (p293 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3114 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p173 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3115 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p173 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3120 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p174 G) → (p296 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3123 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p174 G) → (p297 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3126 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p174 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3127 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p174 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3128 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p174 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3133 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p287 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3134 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p322 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3135 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p175 G) → (p287 G) → (¬p288 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3136 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p288 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3137 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p323 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3138 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p175 G) → (p288 G) → (¬p289 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3139 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p289 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3140 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p324 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3141 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p175 G) → (p289 G) → (¬p290 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3142 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p290 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3143 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p175 G) → (p325 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3144 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p175 G) → (p290 G) → (p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3150 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p292 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3153 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p293 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3154 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p324 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3155 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p176 G) → (p293 G) → (¬p294 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3156 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p294 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3157 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p325 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3158 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p176 G) → (p294 G) → (¬p295 G) → (p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3159 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p176 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3169 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p177 G) → (p298 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3172 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p177 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3173 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p177 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3182 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p178 G) → (p328 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3183 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p178 G) → (p293 G) → (¬p294 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3184 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p178 G) → (p294 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3185 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p178 G) → (p329 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3186 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p178 G) → (p294 G) → (¬p295 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3187 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p178 G) → (p295 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3188 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p178 G) → (p330 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3189 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p178 G) → (p295 G) → (p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3198 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p179 G) → (p298 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3201 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p179 G) → (p299 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3202 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p179 G) → (p330 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3203 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p179 G) → (p299 G) → (¬p300 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3204 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p179 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3213 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p180 G) → (p333 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3215 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p180 G) → (p299 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3216 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p180 G) → (p334 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3218 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p180 G) → (p300 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3219 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p180 G) → (p335 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3220 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p180 G) → (p300 G) → (p335 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3223 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3225 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3228 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3229 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3230 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 2 + G.y 7 = G.x 3 + G.y 6) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h3232 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h3237 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 3) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3240 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 7 = G.x 1 + G.y 6)) → (G.x 1 + G.y 6 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_6 := G.yStrict (i:=2) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h3242 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3243 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3244 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3245 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 6 = G.x 3 + G.y 4) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h3246 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h3249 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h3250 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h3252 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case04x08K16

