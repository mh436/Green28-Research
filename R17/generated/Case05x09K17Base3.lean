import Case05x09K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K17

theorem h2718 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p138 G) → (¬p396 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2720 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p138 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2728 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p139 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2732 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p139 G) → (p527 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2738 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p139 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2739 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p140 G) → (¬p412 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2742 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p140 G) → (p527 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2743 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p140 G) → (p414 G) → (¬p416 G) → (p527 G) → (¬p528 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2745 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p140 G) → (p528 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2748 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p140 G) → (p529 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2750 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p140 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2754 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p141 G) → (p420 G) → (¬p422 G) → (p527 G) → (¬p528 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2756 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p141 G) → (p528 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2757 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p141 G) → (p422 G) → (¬p424 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2762 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p141 G) → (p530 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2768 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p142 G) → (p428 G) → (¬p430 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2769 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p142 G) → (p430 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2770 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p142 G) → (p529 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2771 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p142 G) → (p430 G) → (¬p432 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2772 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p142 G) → (p432 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2773 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p142 G) → (p530 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2781 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p143 G) → (p436 G) → (¬p438 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2784 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p143 G) → (p438 G) → (¬p440 G) → (p530 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2789 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p144 G) → (¬p408 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2801 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p145 G) → (p531 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2814 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p146 G) → (p532 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2828 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p147 G) → (p533 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2829 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p147 G) → (p432 G) → (¬p434 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2837 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p148 G) → (p436 G) → (¬p438 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2840 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p148 G) → (p438 G) → (¬p440 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2843 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p148 G) → (p440 G) → (¬p442 G) → (p534 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2847 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p149 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2872 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p151 G) → (p536 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2884 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p152 G) → (p438 G) → (¬p440 G) → (p536 G) → (¬p537 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2887 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p152 G) → (p440 G) → (¬p442 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2890 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p152 G) → (p442 G) → (p538 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2905 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p154 G) → (p539 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2919 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p155 G) → (p440 G) → (¬p442 G) → (p540 G) → (¬p541 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2922 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p155 G) → (p442 G) → (p541 G) → (¬p542 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2926 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p156 G) → (¬p432 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm (level_lo (i:=4) (j:=6) (n:=10) G (by decide) (by decide) (by decide)) v1

theorem h2931 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p156 G) → (p544 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2955 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p159 G) → (¬p387 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2956 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p159 G) → (p387 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2957 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p159 G) → (p447 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2960 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p159 G) → (p448 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2968 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p160 G) → (¬p447 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2969 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p160 G) → (¬p395 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2970 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p160 G) → (p395 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2981 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p161 G) → (¬p448 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2983 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p161 G) → (p403 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2993 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p162 G) → (¬p449 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2995 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p162 G) → (p411 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3003 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p163 G) → (¬p449 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3004 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p163 G) → (¬p450 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3042 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p167 G) → (p451 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3053 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p168 G) → (¬p451 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3054 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p168 G) → (¬p403 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3055 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p168 G) → (p403 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3056 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p168 G) → (p452 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3057 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p168 G) → (p403 G) → (¬p405 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3071 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p169 G) → (p413 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3083 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p170 G) → (p421 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h3092 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p171 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3114 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p174 G) → (¬p403 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3115 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p174 G) → (p403 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3116 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p174 G) → (p455 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3117 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p174 G) → (p403 G) → (¬p405 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3119 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p174 G) → (p456 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3120 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p174 G) → (p405 G) → (¬p407 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3128 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p175 G) → (¬p411 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3131 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p175 G) → (p411 G) → (¬p413 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3134 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p175 G) → (p413 G) → (¬p415 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3144 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p176 G) → (p419 G) → (¬p421 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3178 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p180 G) → (¬p411 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3181 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p180 G) → (p411 G) → (¬p413 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3184 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p180 G) → (p413 G) → (¬p415 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3187 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p180 G) → (p415 G) → (¬p417 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3236 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p185 G) → (p419 G) → (¬p421 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3239 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p185 G) → (p421 G) → (¬p423 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3250 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p186 G) → (p427 G) → (¬p429 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3282 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p189 G) → (p427 G) → (¬p429 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3284 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p189 G) → (p468 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3285 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p189 G) → (p429 G) → (¬p431 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3287 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p189 G) → (p469 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3288 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p189 G) → (p431 G) → (¬p433 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3291 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p189 G) → (p433 G) → (p470 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3296 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p190 G) → (p435 G) → (¬p437 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3299 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p190 G) → (p437 G) → (¬p439 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3301 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p190 G) → (p470 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3302 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p190 G) → (p439 G) → (¬p441 G) → (p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3310 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p191 G) → (p444 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3319 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p192 G) → (p437 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3321 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p192 G) → (p437 G) → (¬p439 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3322 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p192 G) → (p439 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3323 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p192 G) → (p473 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3324 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p192 G) → (p439 G) → (¬p441 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3325 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p192 G) → (p441 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3326 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p192 G) → (p474 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3327 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p192 G) → (p441 G) → (p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3335 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p193 G) → (p444 G) → (¬p445 G) → (p473 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3338 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p193 G) → (p445 G) → (¬p446 G) → (p474 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3349 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p194 G) → (p445 G) → (¬p446 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3350 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p194 G) → (p446 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3352 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p194 G) → (p446 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3353 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p195 G) → (¬p387 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h3354 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p195 G) → (p387 G) → (¬p389 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h3356 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p195 G) → (p483 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3365 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p196 G) → (¬p395 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3368 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p196 G) → (p395 G) → (¬p397 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3378 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p197 G) → (¬p483 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3379 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p197 G) → (¬p403 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3380 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p197 G) → (p403 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3392 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p198 G) → (¬p411 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3439 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p203 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3440 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p203 G) → (p395 G) → (¬p397 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3443 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p203 G) → (p397 G) → (¬p399 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3452 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p204 G) → (p403 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3453 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p204 G) → (p487 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3465 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p205 G) → (¬p411 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3468 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p205 G) → (p411 G) → (¬p413 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3471 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p205 G) → (p413 G) → (¬p415 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3478 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p206 G) → (¬p419 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3479 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p206 G) → (p419 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3481 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p206 G) → (p419 G) → (¬p421 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3489 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p207 G) → (¬p489 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3503 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p208 G) → (p437 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3515 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p210 G) → (¬p403 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3516 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p210 G) → (p403 G) → (¬p405 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3518 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p210 G) → (p491 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3519 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p210 G) → (p405 G) → (¬p407 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3530 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p211 G) → (p411 G) → (¬p413 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3533 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p211 G) → (p413 G) → (¬p415 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3541 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p212 G) → (¬p419 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3544 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p212 G) → (p419 G) → (¬p421 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3547 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p212 G) → (p421 G) → (¬p423 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3583 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p216 G) → (p411 G) → (¬p413 G) → (¬p495 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3585 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p216 G) → (p495 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p216 G) → (p413 G) → (¬p415 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3589 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p216 G) → (p415 G) → (¬p417 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3600 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p217 G) → (p421 G) → (¬p423 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3603 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p217 G) → (p423 G) → (¬p425 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3606 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p217 G) → (p425 G) → (p498 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3611 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p218 G) → (p427 G) → (¬p429 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3614 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p218 G) → (p429 G) → (¬p431 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3615 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p218 G) → (p431 G) → (¬p498 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3617 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p218 G) → (p431 G) → (¬p433 G) → (p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3624 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p219 G) → (p435 G) → (¬p437 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3627 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p219 G) → (p437 G) → (¬p439 G) → (p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3644 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p221 G) → (p421 G) → (¬p423 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3647 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p221 G) → (p423 G) → (¬p425 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3655 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p222 G) → (p427 G) → (¬p429 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3656 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p222 G) → (p429 G) → (¬p500 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3657 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p222 G) → (p500 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3658 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p222 G) → (p429 G) → (¬p431 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3660 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p222 G) → (p501 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3661 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p222 G) → (p431 G) → (¬p433 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3663 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p222 G) → (p502 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3664 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p222 G) → (p433 G) → (p502 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3672 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p223 G) → (p437 G) → (¬p439 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3675 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p223 G) → (p439 G) → (¬p441 G) → (p502 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3695 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p225 G) → (p431 G) → (¬p433 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3706 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p226 G) → (p437 G) → (¬p439 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3709 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p226 G) → (p439 G) → (¬p441 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3711 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p226 G) → (p506 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3712 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p226 G) → (p441 G) → (p506 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3723 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p227 G) → (p445 G) → (¬p446 G) → (p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3732 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p228 G) → (p439 G) → (¬p441 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3746 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p229 G) → (p445 G) → (¬p446 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3747 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p229 G) → (p446 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3748 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p229 G) → (p510 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3749 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p229 G) → (p446 G) → (p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3760 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p230 G) → (p446 G) → (p513 G) → (¬p514 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3764 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p231 G) → (p389 G) → (¬p391 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3774 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p232 G) → (p395 G) → (¬p397 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3777 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p232 G) → (p397 G) → (¬p399 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3785 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p233 G) → (¬p403 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3788 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p233 G) → (p403 G) → (¬p405 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3791 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p233 G) → (p405 G) → (¬p407 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3794 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p233 G) → (p407 G) → (¬p409 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3799 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p234 G) → (¬p411 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3802 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p234 G) → (p411 G) → (¬p413 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3805 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p234 G) → (p413 G) → (¬p415 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3812 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p235 G) → (¬p419 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3815 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p235 G) → (p419 G) → (¬p421 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3824 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p236 G) → (¬p427 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3827 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p236 G) → (p427 G) → (¬p429 G) → (p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3853 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p239 G) → (p523 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3860 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p240 G) → (¬p403 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3863 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p240 G) → (p523 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3866 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p240 G) → (p524 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3867 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p240 G) → (p407 G) → (¬p409 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3869 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p240 G) → (p525 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3876 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p241 G) → (p413 G) → (¬p524 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3878 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p241 G) → (p413 G) → (¬p415 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3881 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p241 G) → (p415 G) → (¬p417 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3889 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p242 G) → (p419 G) → (¬p421 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3890 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p242 G) → (p421 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3892 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p242 G) → (p421 G) → (¬p423 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3899 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p243 G) → (¬p427 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3902 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p243 G) → (p427 G) → (¬p429 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3912 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p244 G) → (p435 G) → (¬p526 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3923 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p245 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3927 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p246 G) → (¬p403 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3928 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p246 G) → (¬p405 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3931 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p246 G) → (p527 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3936 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p246 G) → (p529 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3937 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p246 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3941 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p247 G) → (p527 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3944 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p247 G) → (p528 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3947 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p247 G) → (p529 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3949 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p247 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3955 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p248 G) → (p528 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3956 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p248 G) → (p421 G) → (¬p423 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3958 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p248 G) → (p529 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3959 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p248 G) → (p423 G) → (¬p425 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3961 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p248 G) → (p530 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3962 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p248 G) → (p425 G) → (p530 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3967 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p249 G) → (p427 G) → (¬p429 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3968 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p249 G) → (p429 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3969 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p249 G) → (p529 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3970 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p249 G) → (p429 G) → (¬p431 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3973 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p249 G) → (p431 G) → (¬p433 G) → (p530 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3978 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p250 G) → (p435 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3981 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p250 G) → (p437 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3988 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p251 G) → (¬p529 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=1) (j:=8) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3993 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p251 G) → (p444 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3994 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p251 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4000 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p252 G) → (p531 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4013 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p253 G) → (p532 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4014 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p253 G) → (p423 G) → (¬p425 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4027 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p254 G) → (p533 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4031 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p254 G) → (p433 G) → (p534 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4039 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p255 G) → (p437 G) → (¬p439 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4042 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p255 G) → (p439 G) → (¬p441 G) → (p534 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4043 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p255 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4053 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p256 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4084 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p259 G) → (p437 G) → (¬p439 G) → (p536 G) → (¬p537 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4087 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p259 G) → (p439 G) → (¬p441 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4089 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p259 G) → (p538 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4090 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p259 G) → (p441 G) → (p538 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x09K17

