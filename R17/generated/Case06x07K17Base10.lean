import Case06x07K17Base9

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h4764 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p513 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4765 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p254 G) → (p427 G) → (¬p428 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4766 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p254 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4776 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p255 G) → (p431 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4778 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p255 G) → (p431 G) → (¬p432 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4779 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p255 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4780 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p255 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4785 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p256 G) → (p514 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4791 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p256 G) → (p516 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4793 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p256 G) → (p517 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4794 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p256 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4802 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p257 G) → (p421 G) → (¬p422 G) → (p515 G) → (¬p516 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4804 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p257 G) → (p516 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4805 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p257 G) → (p422 G) → (¬p423 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4807 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p257 G) → (p517 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4808 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p257 G) → (p423 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4809 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p257 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4817 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p426 G) → (¬p516 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4818 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p516 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4819 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p258 G) → (p426 G) → (¬p427 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4820 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p427 G) → (¬p517 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4821 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p517 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4822 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p258 G) → (p427 G) → (¬p428 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4823 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p428 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4824 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p258 G) → (p518 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4825 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p258 G) → (p428 G) → (p518 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4834 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p259 G) → (p431 G) → (¬p517 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4836 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p259 G) → (p431 G) → (¬p432 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4837 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p259 G) → (p432 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4838 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p259 G) → (p518 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4839 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p259 G) → (p432 G) → (¬p433 G) → (p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4840 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p259 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4848 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p260 G) → (p520 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4851 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p260 G) → (p521 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4853 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p260 G) → (p522 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4854 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p260 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4864 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p261 G) → (p521 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4865 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p261 G) → (p427 G) → (¬p428 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4867 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p261 G) → (p522 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4868 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p261 G) → (p428 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4869 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p261 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4882 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p262 G) → (p432 G) → (¬p433 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4883 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p262 G) → (p433 G) → (¬p523 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4884 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p262 G) → (p523 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4885 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p262 G) → (p433 G) → (p523 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4890 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p263 G) → (p524 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4896 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p263 G) → (p526 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4898 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p263 G) → (p527 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4899 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p263 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4912 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p264 G) → (p527 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4913 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p264 G) → (p433 G) → (p527 G) → (¬p528 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=5) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4914 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p264 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4925 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p265 G) → (p531 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4927 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p265 G) → (p532 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4928 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p265 G) → (p533 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4929 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p266 G) → (¬p439 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4930 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p439 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4931 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p469 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4932 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p266 G) → (p439 G) → (¬p440 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4933 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p440 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4934 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p470 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4935 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p266 G) → (p440 G) → (¬p441 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4936 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p441 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4937 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p471 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4938 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p266 G) → (p441 G) → (¬p442 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4939 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p266 G) → (p442 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4941 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p266 G) → (p442 G) → (¬p443 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4945 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p267 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4946 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p267 G) → (¬p444 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4947 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p267 G) → (p444 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4948 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p267 G) → (p470 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4949 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p267 G) → (p444 G) → (¬p445 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4950 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p267 G) → (p445 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4953 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p267 G) → (p446 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4960 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p268 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4961 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p268 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4963 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p268 G) → (p449 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4966 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p268 G) → (p450 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4969 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p268 G) → (p451 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4974 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4975 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4976 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4978 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (p454 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4981 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (p455 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4984 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (p456 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4985 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (p457 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4986 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p269 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4989 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p270 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4990 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p270 G) → (¬p472 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4995 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p270 G) → (p460 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h5001 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h5002 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (¬p472 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h5003 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (¬p473 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5005 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (p464 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h5006 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (p465 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5007 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (p466 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5008 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p271 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5010 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (¬p444 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h5011 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p444 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h5012 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p474 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h5013 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (p444 G) → (¬p445 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5014 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p445 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h5015 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p475 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h5016 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (p445 G) → (¬p446 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5017 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p446 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5018 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p476 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5019 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (p446 G) → (¬p447 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5020 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p447 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5021 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p477 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5022 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (p447 G) → (¬p448 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5023 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p448 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5024 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p272 G) → (p478 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5025 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p272 G) → (p448 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5026 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h5028 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p449 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h5031 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p450 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5033 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p273 G) → (p450 G) → (¬p451 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5034 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p451 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5035 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p477 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5036 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p273 G) → (p451 G) → (¬p452 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5037 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p452 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5039 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p273 G) → (p452 G) → (¬p453 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5040 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p273 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5041 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h5042 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (¬p475 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h5044 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p454 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5047 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p455 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5049 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p274 G) → (p455 G) → (¬p456 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5050 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p456 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5051 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p478 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5053 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p457 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5054 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p274 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5057 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (¬p476 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h5059 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (p459 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5062 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (p460 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5065 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (p461 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5066 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5067 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p275 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5070 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (¬p476 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h5071 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (¬p477 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5073 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (p464 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5076 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (p465 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5077 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (p466 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5078 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5079 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p276 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5080 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (¬p449 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h5081 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p449 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h5082 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p479 G) → (¬p449 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h5083 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (p449 G) → (¬p450 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5084 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p450 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5085 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p480 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5086 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (p450 G) → (¬p451 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5087 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p451 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5088 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p481 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5089 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (p451 G) → (¬p452 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5090 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p452 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5091 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p482 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5092 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (p452 G) → (¬p453 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5093 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p453 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5094 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p277 G) → (p483 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5095 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p277 G) → (p453 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5098 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p454 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5100 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p278 G) → (p454 G) → (¬p455 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5101 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p455 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5103 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p278 G) → (p455 G) → (¬p456 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5104 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p456 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5105 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p482 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5106 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p278 G) → (p456 G) → (¬p457 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5107 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p457 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5108 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p483 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5109 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p278 G) → (p457 G) → (¬p458 G) → (p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5110 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p278 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5112 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (¬p480 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h5114 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (p459 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5117 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (p460 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5120 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (p461 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5123 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5124 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p279 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5127 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p280 G) → (¬p481 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5132 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p280 G) → (p465 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5135 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p280 G) → (p466 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5136 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p280 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p280 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5140 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p484 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5143 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p485 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5144 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p281 G) → (p455 G) → (¬p456 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5145 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p456 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5146 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p486 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5147 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p281 G) → (p456 G) → (¬p457 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5148 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p457 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5149 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p487 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5150 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p281 G) → (p457 G) → (¬p458 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p458 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5152 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p281 G) → (p488 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5153 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p281 G) → (p458 G) → (p488 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5161 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p282 G) → (p460 G) → (¬p461 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5162 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p282 G) → (p461 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5164 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p282 G) → (p461 G) → (¬p462 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p282 G) → (p462 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5167 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p282 G) → (p462 G) → (¬p463 G) → (p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5168 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p282 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5178 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p283 G) → (p466 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5180 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p283 G) → (p466 G) → (¬p467 G) → (p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5181 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p283 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p283 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5188 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p284 G) → (p490 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5192 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p284 G) → (p461 G) → (¬p462 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5194 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p284 G) → (p492 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5195 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p284 G) → (p462 G) → (¬p463 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5196 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p284 G) → (p463 G) → (¬p493 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5197 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p284 G) → (p493 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5198 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p284 G) → (p463 G) → (p493 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5207 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p285 G) → (p466 G) → (¬p492 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5210 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p285 G) → (p467 G) → (¬p493 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5212 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p285 G) → (p467 G) → (¬p468 G) → (p493 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5213 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p285 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5226 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p286 G) → (p467 G) → (¬p468 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5227 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p286 G) → (p468 G) → (¬p498 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5228 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p286 G) → (p498 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5229 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p286 G) → (p468 G) → (p498 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5231 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p287 G) → (p439 G) → (¬p440 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h5234 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p287 G) → (p440 G) → (¬p441 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5237 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p287 G) → (p441 G) → (¬p442 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5240 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p287 G) → (p442 G) → (¬p443 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5243 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p287 G) → (p443 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h5245 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (¬p444 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h5248 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (p444 G) → (¬p445 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5251 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (p445 G) → (¬p446 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5254 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (p446 G) → (¬p447 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5257 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (p447 G) → (¬p448 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5260 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p288 G) → (p448 G) → (p508 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5262 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p289 G) → (¬p449 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5265 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p289 G) → (p449 G) → (¬p450 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5268 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p289 G) → (p450 G) → (¬p451 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5271 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p289 G) → (p451 G) → (¬p452 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5274 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p289 G) → (p452 G) → (¬p453 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5278 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p290 G) → (¬p454 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5281 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p290 G) → (p454 G) → (¬p455 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5284 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p290 G) → (p455 G) → (¬p456 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5287 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p290 G) → (p456 G) → (¬p457 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case06x07K17

