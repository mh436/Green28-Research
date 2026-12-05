import Case06x07K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h3816 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p510 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3817 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p189 G) → (p370 G) → (¬p372 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3819 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p511 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3821 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p512 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3822 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3823 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3824 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p190 G) → (p374 G) → (¬p376 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3825 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p376 G) → (¬p509 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3826 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p509 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3827 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p190 G) → (p376 G) → (¬p378 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3828 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p378 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3829 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p510 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3830 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p190 G) → (p378 G) → (¬p380 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3831 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p380 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3832 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p511 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3833 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p190 G) → (p380 G) → (¬p382 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3834 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p382 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3835 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p512 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3836 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p190 G) → (p382 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3837 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p190 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3841 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p191 G) → (p384 G) → (¬p386 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3842 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p386 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3843 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p510 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3844 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p191 G) → (p386 G) → (¬p388 G) → (p510 G) → (¬p511 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3845 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p388 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3846 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p511 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3847 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p191 G) → (p388 G) → (¬p390 G) → (p511 G) → (¬p512 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3848 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p390 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3849 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p512 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3850 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p191 G) → (p390 G) → (¬p392 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3851 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p392 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3852 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p191 G) → (p513 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3853 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p191 G) → (p392 G) → (p513 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3856 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p394 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3859 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p395 G) → (¬p511 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3862 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p396 G) → (¬p512 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3863 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p512 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3864 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p192 G) → (p396 G) → (¬p397 G) → (p512 G) → (¬p513 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3865 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p397 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3866 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p513 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3867 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p192 G) → (p397 G) → (¬p398 G) → (p513 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3868 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p192 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3871 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (¬p368 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=2) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3874 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (p514 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3877 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (p515 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3879 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (p516 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3880 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (p517 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3881 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p193 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3886 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p194 G) → (p514 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3889 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p194 G) → (p515 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3892 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p194 G) → (p516 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3894 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p194 G) → (p517 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3895 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p194 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3901 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p388 G) → (¬p515 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3902 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p515 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3903 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p195 G) → (p388 G) → (¬p390 G) → (p515 G) → (¬p516 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3904 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p390 G) → (¬p516 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3905 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p516 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3906 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p195 G) → (p390 G) → (¬p392 G) → (p516 G) → (¬p517 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3907 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p392 G) → (¬p517 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3908 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p517 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3909 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p195 G) → (p392 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3910 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p195 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3921 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p196 G) → (p397 G) → (¬p517 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3922 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p196 G) → (p517 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3923 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p196 G) → (p397 G) → (¬p398 G) → (p517 G) → (¬p518 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3924 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p196 G) → (p398 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3925 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p196 G) → (p518 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3926 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p196 G) → (p398 G) → (p518 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3928 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (¬p376 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=5) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3929 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3932 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (p519 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3935 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (p520 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3937 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (p521 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3938 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (p522 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3939 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p197 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3944 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p198 G) → (p519 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3947 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p198 G) → (p520 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3948 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p198 G) → (p390 G) → (¬p392 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3950 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p198 G) → (p521 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3951 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p198 G) → (p392 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3952 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p198 G) → (p522 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3953 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p198 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3964 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p199 G) → (p397 G) → (¬p398 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3966 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p199 G) → (p522 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3967 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p199 G) → (p398 G) → (p522 G) → (¬p523 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3968 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p199 G) → (p523 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3974 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p200 G) → (p524 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3977 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p200 G) → (p525 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3979 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p200 G) → (p526 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3980 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p200 G) → (p527 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3981 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p200 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3992 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p201 G) → (p526 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3993 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p201 G) → (p398 G) → (p526 G) → (¬p527 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3994 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p201 G) → (p527 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3995 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p201 G) → (p528 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4006 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p202 G) → (p531 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4007 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p202 G) → (p532 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4008 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p202 G) → (p533 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4009 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p203 G) → (¬p404 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h4010 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p203 G) → (p404 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h4012 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p203 G) → (p404 G) → (¬p405 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4013 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p203 G) → (p405 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4016 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p203 G) → (p406 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4025 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p204 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4027 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p204 G) → (p409 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4030 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p204 G) → (p410 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4033 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p204 G) → (p411 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4040 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p205 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4041 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p205 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4043 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p205 G) → (p414 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4046 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p205 G) → (p415 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4054 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4055 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4056 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (¬p436 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4058 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (p419 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4061 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (p420 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4064 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p206 G) → (p421 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4067 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p207 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4068 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p207 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4070 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p207 G) → (¬p437 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4088 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p208 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4090 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p209 G) → (¬p409 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4091 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p409 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4093 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p209 G) → (p409 G) → (¬p410 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4094 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p410 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4095 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p440 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4096 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p209 G) → (p410 G) → (¬p411 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4097 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p411 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4098 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p441 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4099 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p209 G) → (p411 G) → (¬p412 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4100 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p412 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4101 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p209 G) → (p442 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4106 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (¬p439 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4107 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p210 G) → (¬p414 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4108 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p414 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4110 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p210 G) → (p414 G) → (¬p415 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4111 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p415 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4112 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p441 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4113 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p210 G) → (p415 G) → (¬p416 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4114 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p416 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4115 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p442 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4116 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p210 G) → (p416 G) → (¬p417 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4117 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p417 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4120 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p210 G) → (p418 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4122 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (¬p440 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4124 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (p419 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4127 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (p420 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4128 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (p442 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4130 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (p421 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4133 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p211 G) → (p422 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4136 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (¬p440 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (¬p441 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4139 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (p424 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4142 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (p425 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4145 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (p426 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4146 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4147 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p212 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p213 G) → (¬p442 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4156 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p213 G) → (p430 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4157 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p213 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4158 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p213 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4159 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p213 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4161 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p414 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4162 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p444 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4163 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p214 G) → (p414 G) → (¬p415 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4164 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p415 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p445 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4166 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p214 G) → (p415 G) → (¬p416 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4167 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p416 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4168 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p446 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4169 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p214 G) → (p416 G) → (¬p417 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4170 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p417 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4171 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p447 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4172 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p214 G) → (p417 G) → (¬p418 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4173 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p418 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4174 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p214 G) → (p448 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4175 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p214 G) → (p418 G) → (p448 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4178 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p419 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4180 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p215 G) → (p419 G) → (¬p420 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4181 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p420 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p446 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4183 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p215 G) → (p420 G) → (¬p421 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4184 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p421 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4186 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p215 G) → (p421 G) → (¬p422 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4187 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p422 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4189 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p215 G) → (p422 G) → (¬p423 G) → (p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4190 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p215 G) → (p423 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4194 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p216 G) → (p424 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4200 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p216 G) → (p426 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4203 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p216 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4204 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p216 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4212 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p217 G) → (p430 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4215 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p217 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4216 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p217 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4217 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p217 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4220 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p449 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4221 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p218 G) → (p419 G) → (¬p420 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4222 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p420 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4223 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p450 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4224 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p218 G) → (p420 G) → (¬p421 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4225 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p421 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4226 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p451 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4227 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p218 G) → (p421 G) → (¬p422 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4228 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p422 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4229 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p452 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4230 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p218 G) → (p422 G) → (¬p423 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4231 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p423 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4232 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p218 G) → (p453 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4233 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p218 G) → (p423 G) → (p453 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4238 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p219 G) → (p424 G) → (¬p425 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4241 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p219 G) → (p425 G) → (¬p426 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4242 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p219 G) → (p426 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4244 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p219 G) → (p426 G) → (¬p427 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4245 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p219 G) → (p427 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4246 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p219 G) → (p453 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4247 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p219 G) → (p427 G) → (¬p428 G) → (p453 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4248 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p219 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4258 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p220 G) → (p431 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4261 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p220 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4262 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p220 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4266 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p221 G) → (p424 G) → (¬p425 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4267 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p425 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4269 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p221 G) → (p425 G) → (¬p426 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4270 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p426 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4271 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p456 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4272 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p221 G) → (p426 G) → (¬p427 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4273 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p427 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4274 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p457 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4275 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p221 G) → (p427 G) → (¬p428 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4276 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p428 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4277 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p221 G) → (p458 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4278 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p221 G) → (p428 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4289 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p222 G) → (p431 G) → (¬p432 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4290 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p222 G) → (p432 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4292 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p222 G) → (p432 G) → (¬p433 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4293 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p222 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4309 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p223 G) → (p433 G) → (p463 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4310 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p224 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4311 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p224 G) → (p404 G) → (¬p405 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

end Green28R16.Case06x07K17

