import Case05x06K16Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h2598 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p319 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2599 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p111 G) → (p210 G) → (¬p212 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2601 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p320 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2602 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p111 G) → (p212 G) → (¬p214 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2604 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p321 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2605 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p111 G) → (p214 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2606 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2607 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2608 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2611 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p318 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2613 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p220 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2614 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p319 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2615 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p112 G) → (p220 G) → (¬p222 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2616 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p222 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2617 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p320 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2618 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p112 G) → (p222 G) → (¬p224 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2619 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p224 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2620 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p321 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2621 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p112 G) → (p224 G) → (¬p226 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2622 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p226 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p322 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p112 G) → (p226 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2625 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p112 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2631 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p319 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2633 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p230 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2634 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p320 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2635 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p113 G) → (p230 G) → (¬p231 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2636 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p231 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2637 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p321 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2638 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p113 G) → (p231 G) → (¬p232 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2639 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p232 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2640 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p322 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2641 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p113 G) → (p232 G) → (¬p233 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p233 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p113 G) → (p323 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p113 G) → (p233 G) → (p323 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2646 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2649 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p324 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2652 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p325 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2655 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p326 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2656 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p114 G) → (p224 G) → (¬p226 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p327 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2659 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p114 G) → (p226 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2660 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p328 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2661 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p114 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2665 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p324 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2667 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p230 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2668 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p325 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2669 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p115 G) → (p230 G) → (¬p231 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2670 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p231 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2671 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p326 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2672 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p115 G) → (p231 G) → (¬p232 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2673 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p232 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2674 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p327 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2675 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p115 G) → (p232 G) → (¬p233 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2676 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p233 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2677 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p328 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2678 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p115 G) → (p233 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2679 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p115 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2684 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p330 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2687 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p331 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2689 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p232 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2690 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p332 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2693 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p333 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2694 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p116 G) → (p233 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2695 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p334 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2696 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p116 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2697 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (¬p240 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2698 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p240 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2699 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p270 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2700 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (p240 G) → (¬p241 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2701 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p241 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2702 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p271 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2703 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (p241 G) → (¬p242 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2704 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p242 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2705 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p272 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2706 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (p242 G) → (¬p243 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2707 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p243 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2708 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p273 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2709 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (p243 G) → (¬p244 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2710 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p244 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2711 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p117 G) → (p274 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2712 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p117 G) → (p244 G) → (¬p245 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2716 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2717 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p118 G) → (¬p246 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2718 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p246 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2719 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p271 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2720 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p118 G) → (p246 G) → (¬p247 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2721 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p247 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2722 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p272 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2723 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p118 G) → (p247 G) → (¬p248 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2724 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p248 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2725 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p273 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2726 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p118 G) → (p248 G) → (¬p249 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2727 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p249 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2728 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p274 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2730 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p250 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2733 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p118 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2734 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2735 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2736 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p119 G) → (¬p252 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2737 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p252 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2738 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p272 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2739 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p119 G) → (p252 G) → (¬p253 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2740 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p253 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2741 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p273 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2742 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p119 G) → (p253 G) → (¬p254 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2743 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p254 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2744 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p274 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2745 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p119 G) → (p254 G) → (¬p255 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2746 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p255 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2749 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2750 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p119 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2751 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2752 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2753 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2755 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p258 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2757 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p120 G) → (p258 G) → (¬p259 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2758 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p259 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2759 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p274 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2761 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p260 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2764 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2765 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2766 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p120 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2772 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p264 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2775 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p265 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2778 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p266 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2779 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2780 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2781 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p121 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2782 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (¬p246 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2783 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p246 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2784 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p276 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2785 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p246 G) → (¬p247 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2786 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p247 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2787 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p277 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2788 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p247 G) → (¬p248 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2789 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p248 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2790 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p278 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2791 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p248 G) → (¬p249 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2792 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p249 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2793 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p279 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2794 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p249 G) → (¬p250 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2795 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p250 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p280 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2797 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p250 G) → (¬p251 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2798 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p251 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2799 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p122 G) → (p281 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2800 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p122 G) → (p251 G) → (p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2801 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2802 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (¬p252 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2803 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p252 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2804 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p277 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2805 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (p252 G) → (¬p253 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2806 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p253 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2807 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p278 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2808 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (p253 G) → (¬p254 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2809 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p254 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2810 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p279 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2811 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (p254 G) → (¬p255 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2812 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p255 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2813 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p280 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2814 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (p255 G) → (¬p256 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2815 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p256 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2816 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p281 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2817 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p123 G) → (p256 G) → (¬p257 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2818 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p123 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2820 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2822 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p258 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2823 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p278 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2825 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p259 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2826 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p279 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2827 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p124 G) → (p259 G) → (¬p260 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2828 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p260 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2829 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p280 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2830 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p124 G) → (p260 G) → (¬p261 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2831 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p261 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2832 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p281 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2833 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p124 G) → (p261 G) → (¬p262 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2834 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p262 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2835 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p124 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2837 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2838 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2840 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p264 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2843 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p265 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2845 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p125 G) → (p265 G) → (¬p266 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2846 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p266 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2848 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p125 G) → (p266 G) → (¬p267 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2849 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2850 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2851 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p125 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2853 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p252 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2854 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p282 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2855 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p252 G) → (¬p253 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2856 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p253 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2857 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p283 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2858 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p253 G) → (¬p254 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2859 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p254 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2860 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p284 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2861 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p254 G) → (¬p255 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2862 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p255 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2863 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p285 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2864 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p255 G) → (¬p256 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2865 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p256 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2866 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p286 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2867 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p256 G) → (¬p257 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2868 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p257 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2869 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p126 G) → (p287 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2870 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p126 G) → (p257 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2871 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2873 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p258 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2874 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p283 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2876 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p259 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2877 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p284 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2878 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p127 G) → (p259 G) → (¬p260 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2879 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p260 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2880 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p285 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2881 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p127 G) → (p260 G) → (¬p261 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2882 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p261 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2883 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p286 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2884 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p127 G) → (p261 G) → (¬p262 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2885 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p262 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2886 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p287 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2887 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p127 G) → (p262 G) → (¬p263 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2888 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p127 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2892 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p264 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2895 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p265 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2898 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p266 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2900 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p128 G) → (p266 G) → (¬p267 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2901 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p267 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2902 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p287 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2903 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p128 G) → (p267 G) → (¬p268 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2904 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2905 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p128 G) → (p269 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2908 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p288 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2910 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p259 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2911 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p289 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2912 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p129 G) → (p259 G) → (¬p260 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2913 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p260 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2914 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p129 G) → (p290 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case05x06K16

