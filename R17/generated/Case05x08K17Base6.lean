import Case05x08K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h2807 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p127 G) → (p319 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2810 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p127 G) → (p321 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2819 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p127 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2820 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p128 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2821 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p128 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2823 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p128 G) → (p329 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2826 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p128 G) → (p331 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2829 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p128 G) → (p333 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2834 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2835 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2836 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (¬p376 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2838 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (p339 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2841 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (p341 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2844 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p129 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2848 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p130 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2849 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p130 G) → (¬p376 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2850 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p130 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2852 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p130 G) → (p349 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2856 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p130 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2860 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p131 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2863 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p131 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2865 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p131 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2881 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p133 G) → (¬p319 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2882 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p133 G) → (p319 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2883 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p133 G) → (p379 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2884 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p133 G) → (p319 G) → (¬p321 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2885 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p133 G) → (p321 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2887 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p133 G) → (p321 G) → (¬p323 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2889 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p133 G) → (p381 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2890 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p133 G) → (p323 G) → (¬p325 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2897 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2898 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p134 G) → (¬p329 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2899 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (p329 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2901 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p134 G) → (p329 G) → (¬p331 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2902 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (p331 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2903 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (p381 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2904 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p134 G) → (p331 G) → (¬p333 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2905 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (p333 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2907 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p134 G) → (p333 G) → (¬p335 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2908 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p134 G) → (p335 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2912 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2913 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2914 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p135 G) → (¬p339 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2915 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (p339 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2917 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p135 G) → (p339 G) → (¬p341 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2918 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (p341 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2919 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (p382 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2920 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p135 G) → (p341 G) → (¬p343 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2921 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p135 G) → (p343 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2927 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p136 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2928 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p136 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2929 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p136 G) → (¬p349 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2930 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p136 G) → (p349 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2932 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p136 G) → (p349 G) → (¬p351 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2933 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p136 G) → (p351 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2936 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p136 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2939 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2941 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2942 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2944 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (p359 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2947 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2948 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2949 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p137 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2955 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p138 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2957 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p138 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2962 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p139 G) → (¬p329 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2963 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p329 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2964 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p384 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2965 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p139 G) → (p329 G) → (¬p331 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2966 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p331 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2967 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p385 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2968 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p139 G) → (p331 G) → (¬p333 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2969 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p333 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2970 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p386 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2971 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p139 G) → (p333 G) → (¬p335 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2972 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p335 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2973 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p387 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2974 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p139 G) → (p335 G) → (¬p337 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2976 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p139 G) → (p388 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2978 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2979 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p140 G) → (¬p339 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2980 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p339 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2981 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p385 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2982 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p140 G) → (p339 G) → (¬p341 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2983 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p341 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2984 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p386 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2985 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p140 G) → (p341 G) → (¬p343 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2986 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p343 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2987 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p387 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2988 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p140 G) → (p343 G) → (¬p345 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2989 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p345 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2990 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p388 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2991 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p140 G) → (p345 G) → (¬p347 G) → (p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2992 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p140 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2994 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2995 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p141 G) → (¬p349 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2996 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (p349 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2998 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p141 G) → (p349 G) → (¬p351 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2999 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (p351 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3000 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (p387 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3001 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p141 G) → (p351 G) → (¬p353 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3002 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (p353 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3004 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p141 G) → (p353 G) → (¬p355 G) → (p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3005 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p141 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3007 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3008 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3009 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3011 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (p359 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3014 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (p361 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3017 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3018 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p142 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3020 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=7) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3023 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (¬p387 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3028 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (p370 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3029 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3030 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3031 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p143 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3032 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (¬p339 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3033 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p339 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3034 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p389 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3035 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (p339 G) → (¬p341 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3036 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p341 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3037 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p390 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3038 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (p341 G) → (¬p343 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3039 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p343 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3040 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p391 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3041 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (p343 G) → (¬p345 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3042 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p345 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3043 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p144 G) → (p392 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3044 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (p345 G) → (¬p347 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3047 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p144 G) → (p347 G) → (p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3049 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p145 G) → (¬p349 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3050 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p349 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3052 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p145 G) → (p349 G) → (¬p351 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3053 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p351 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3054 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p391 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3055 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p145 G) → (p351 G) → (¬p353 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3056 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p353 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3057 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p392 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3058 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p145 G) → (p353 G) → (¬p355 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3059 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p355 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3060 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p393 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3061 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p145 G) → (p355 G) → (¬p357 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3062 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p145 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3064 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p146 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3065 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p146 G) → (¬p359 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3066 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p146 G) → (p359 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3068 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p146 G) → (p359 G) → (¬p361 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3069 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p146 G) → (p361 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3071 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p146 G) → (p361 G) → (¬p363 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3072 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p146 G) → (p363 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3074 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p146 G) → (p363 G) → (¬p365 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3075 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p146 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3078 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3079 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (¬p391 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3081 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (p369 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3084 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (p370 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3087 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3088 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3089 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p147 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3093 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p148 G) → (p349 G) → (¬p351 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3094 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p351 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3096 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p148 G) → (p351 G) → (¬p353 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3097 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p353 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3098 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p396 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3099 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p148 G) → (p353 G) → (¬p355 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3100 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p355 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3101 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p397 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3102 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p148 G) → (p355 G) → (¬p357 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3103 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p357 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3104 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p148 G) → (p398 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3105 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p148 G) → (p357 G) → (p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3107 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p149 G) → (¬p359 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3110 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p149 G) → (p359 G) → (¬p361 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3111 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p149 G) → (p361 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3113 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p149 G) → (p361 G) → (¬p363 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3114 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p149 G) → (p363 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3115 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p149 G) → (p397 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3116 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p149 G) → (p363 G) → (¬p365 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3117 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p149 G) → (p365 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3119 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p149 G) → (p365 G) → (¬p367 G) → (p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p149 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3124 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p150 G) → (p369 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3127 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p150 G) → (p370 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3130 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p150 G) → (p371 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3133 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p150 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3134 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p150 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3138 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p151 G) → (p359 G) → (¬p361 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3139 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p361 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3140 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p400 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3141 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p151 G) → (p361 G) → (¬p363 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3143 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p401 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3144 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p151 G) → (p363 G) → (¬p365 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3145 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p365 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3146 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p402 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3147 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p151 G) → (p365 G) → (¬p367 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3149 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p151 G) → (p403 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3156 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p370 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3159 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p371 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3160 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p402 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3161 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p152 G) → (p371 G) → (¬p372 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3162 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p372 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3163 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p403 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3164 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p152 G) → (p372 G) → (¬p373 G) → (p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3165 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p152 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3170 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p370 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3173 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p371 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3175 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p153 G) → (p371 G) → (¬p372 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3176 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p372 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3177 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p407 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3178 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p153 G) → (p372 G) → (¬p373 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3179 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p373 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3180 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p153 G) → (p408 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3181 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p153 G) → (p373 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3182 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p154 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h3183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p154 G) → (p309 G) → (¬p311 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3184 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p154 G) → (p311 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3185 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p154 G) → (p414 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3186 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p154 G) → (p311 G) → (¬p313 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p154 G) → (p313 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3188 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p154 G) → (p415 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3197 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p155 G) → (¬p319 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3198 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p155 G) → (p319 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3200 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p155 G) → (p319 G) → (¬p321 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3201 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p155 G) → (p321 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3202 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p155 G) → (p415 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3204 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p155 G) → (p323 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3213 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p156 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3214 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p156 G) → (¬p329 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3215 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p156 G) → (p329 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3217 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p156 G) → (p329 G) → (¬p331 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3218 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p156 G) → (p331 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3221 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p156 G) → (p333 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3229 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p157 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3230 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p157 G) → (¬p339 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3231 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p157 G) → (p339 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3233 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p157 G) → (p339 G) → (¬p341 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3234 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p157 G) → (p341 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3237 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p157 G) → (p343 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3240 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p157 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x08K17

