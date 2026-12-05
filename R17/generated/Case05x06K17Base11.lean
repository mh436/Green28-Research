import Case05x06K17Base10

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h3773 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p149 G) → (p312 G) → (¬p313 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3776 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p149 G) → (p313 G) → (¬p314 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3791 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p150 G) → (p318 G) → (¬p319 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3794 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p150 G) → (p319 G) → (¬p320 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3818 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p337 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3819 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p302 G) → (¬p303 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3820 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p303 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3821 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p338 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3822 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p303 G) → (¬p304 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3823 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p304 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3824 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p339 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3825 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p304 G) → (¬p305 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3826 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p305 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3827 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p340 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3828 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p305 G) → (¬p306 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3829 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p306 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3830 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p341 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3831 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p306 G) → (¬p307 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3832 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p307 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3833 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p342 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3834 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p307 G) → (¬p308 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3835 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p308 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3836 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p152 G) → (p343 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3837 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p152 G) → (p308 G) → (p343 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3842 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p309 G) → (¬p310 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3843 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p310 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3844 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p339 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3845 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p310 G) → (¬p311 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3846 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p311 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3847 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p340 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3848 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p311 G) → (¬p312 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3849 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p312 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3850 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p341 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3851 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p312 G) → (¬p313 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3852 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p313 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3853 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p342 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3854 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p313 G) → (¬p314 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3855 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p314 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3856 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p343 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3857 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p153 G) → (p314 G) → (¬p315 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3858 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p153 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3860 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3862 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p316 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3865 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p317 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3868 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p318 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3869 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p341 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3871 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p319 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3872 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p342 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3873 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p154 G) → (p319 G) → (¬p320 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3874 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p320 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3875 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p343 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3876 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p154 G) → (p320 G) → (¬p321 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3877 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3878 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p154 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3881 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3883 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p323 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3886 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p324 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3889 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p325 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3892 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p326 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3895 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3896 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p328 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3897 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p155 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3902 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p310 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3903 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p345 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3904 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p310 G) → (¬p311 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3905 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p311 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3906 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p346 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3907 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p311 G) → (¬p312 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3908 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p312 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3909 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p347 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3910 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p312 G) → (¬p313 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3911 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p313 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3912 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p348 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3913 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p313 G) → (¬p314 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3914 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p314 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3915 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p349 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3916 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p314 G) → (¬p315 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3917 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p315 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3918 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p156 G) → (p350 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3919 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p156 G) → (p315 G) → (p350 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3922 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p316 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3925 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p317 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3928 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p318 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3929 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p347 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3931 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p319 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3932 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p348 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3933 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p157 G) → (p319 G) → (¬p320 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3934 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p320 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3935 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p349 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3936 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p157 G) → (p320 G) → (¬p321 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3937 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p321 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3938 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p350 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3939 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p157 G) → (p321 G) → (¬p322 G) → (p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3940 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p157 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3942 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3944 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p323 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3947 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p324 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3950 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p325 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3953 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p326 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3956 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p327 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3958 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p158 G) → (p327 G) → (¬p328 G) → (p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3959 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p328 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3960 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p158 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3965 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p317 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3966 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p352 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3968 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p318 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3969 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p353 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3971 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p319 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3972 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p354 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3973 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p159 G) → (p319 G) → (¬p320 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3974 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p320 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3975 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p355 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3976 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p159 G) → (p320 G) → (¬p321 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3977 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p321 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3978 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p356 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3979 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p159 G) → (p321 G) → (¬p322 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3980 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p322 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3981 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p159 G) → (p357 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3982 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p159 G) → (p322 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3985 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p323 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3988 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p324 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3991 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p325 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3992 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p354 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3994 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p326 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3995 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p355 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3997 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p327 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3998 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p356 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4000 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p328 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4001 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p357 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4002 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p160 G) → (p328 G) → (¬p329 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4003 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p160 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4008 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p324 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4009 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p359 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4011 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p325 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4012 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p360 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4014 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p326 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4015 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p361 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4017 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p327 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4018 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p362 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4020 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p328 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4021 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p363 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4023 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p329 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h4024 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p161 G) → (p364 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h4025 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p161 G) → (p329 G) → (p364 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h4026 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_3 := G.yStrict (i:=0) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4027 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 0) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4028 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 0)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h4029 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 4 + G.y 0)) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_4 := G.yStrict (i:=0) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4030 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4031 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4032 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4033 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4034 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4035 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4036 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4037 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 3 + G.y 1 = G.x 4 + G.y 0)) → (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4038 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4039 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4040 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4041 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4042 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4043 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4044 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4045 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4046 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4047 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 3 + G.y 2 = G.x 4 + G.y 1)) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4048 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4049 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4050 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4051 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4052 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4053 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4054 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4055 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4056 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4058 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4059 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 4 + G.y 3) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4060 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4061 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4062 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4064 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4065 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4066 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4068 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4071 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4073 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4074 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4075 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4077 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4078 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4079 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4080 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4081 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4082 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4083 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4084 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4085 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4086 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4087 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 3 + G.y 3)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4088 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 3) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4090 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4091 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4092 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4093 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4094 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4095 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4096 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4097 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4098 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4099 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4100 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h4102 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4104 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 3 = G.x 4 + G.y 0)) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4105 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 4 + G.y 1)) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h4106 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4108 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 3 + G.y 2)) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4112 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4114 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4115 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 4 = G.x 4 + G.y 0)) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4117 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4119 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4120 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 1 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4122 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4123 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4124 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 3 + G.y 2)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4125 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4126 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 1) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4127 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 5 = G.x 3 + G.y 4)) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4128 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 2 + G.y 2 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4129 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 5 = G.x 4 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4130 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4135 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4136 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4137 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4138 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4139 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4140 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4141 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4142 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4144 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case05x06K17

