import Case05x07K17Base10

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h3900 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p335 G) → (¬p336 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3901 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p336 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3902 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p372 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3903 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p336 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3908 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p176 G) → (p337 G) → (¬p338 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3909 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p338 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3911 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p176 G) → (p338 G) → (¬p339 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3912 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p339 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3913 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p370 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3914 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p176 G) → (p339 G) → (¬p340 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3915 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p340 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3916 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p371 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3917 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p176 G) → (p340 G) → (¬p341 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3918 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p341 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3919 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p372 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3920 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p176 G) → (p341 G) → (¬p342 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3921 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p176 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3925 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p343 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3928 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p344 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3930 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p177 G) → (p344 G) → (¬p345 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3931 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p345 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3933 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p177 G) → (p345 G) → (¬p346 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3934 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p346 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3935 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p372 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3936 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p177 G) → (p346 G) → (¬p347 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3937 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3938 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p177 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3940 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p337 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3941 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p373 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3943 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p338 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3944 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p374 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3946 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p339 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3947 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p375 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3948 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p178 G) → (p339 G) → (¬p340 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3949 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p340 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3950 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p376 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3951 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p178 G) → (p340 G) → (¬p341 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3952 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p341 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3953 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p377 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3954 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p178 G) → (p341 G) → (¬p342 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3955 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p342 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3956 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p178 G) → (p378 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3957 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p178 G) → (p342 G) → (p378 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3963 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p344 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3966 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p345 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3967 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p376 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3968 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p179 G) → (p345 G) → (¬p346 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3969 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p346 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3970 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p377 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3971 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p179 G) → (p346 G) → (¬p347 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3972 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p347 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3973 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p378 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3974 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p179 G) → (p347 G) → (¬p348 G) → (p378 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3975 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p179 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3983 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p345 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3984 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p381 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3985 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p180 G) → (p345 G) → (¬p346 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3986 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p346 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3987 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p382 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3988 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p180 G) → (p346 G) → (¬p347 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3989 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p347 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3990 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p383 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3991 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p180 G) → (p347 G) → (¬p348 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3992 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p348 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3993 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p180 G) → (p384 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3994 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p180 G) → (p348 G) → (p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3996 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p313 G) → (¬p314 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3999 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p314 G) → (¬p315 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4002 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p315 G) → (¬p316 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4005 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p316 G) → (¬p317 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4008 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p317 G) → (¬p318 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4011 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p181 G) → (p318 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4013 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (¬p319 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4016 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p319 G) → (¬p320 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4019 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p320 G) → (¬p321 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4022 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p321 G) → (¬p322 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4025 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p322 G) → (¬p323 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4028 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p323 G) → (¬p324 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4031 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p182 G) → (p324 G) → (p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4033 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (¬p325 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4036 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (p325 G) → (¬p326 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4039 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (p326 G) → (¬p327 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4042 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (p327 G) → (¬p328 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4045 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (p328 G) → (¬p329 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4048 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p183 G) → (p329 G) → (¬p330 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4052 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p184 G) → (¬p331 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4055 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p184 G) → (p331 G) → (¬p332 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4058 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p184 G) → (p332 G) → (¬p333 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4061 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p184 G) → (p333 G) → (¬p334 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4064 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p184 G) → (p334 G) → (¬p335 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4073 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p185 G) → (p337 G) → (¬p338 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4076 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p185 G) → (p338 G) → (¬p339 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4079 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p185 G) → (p339 G) → (¬p340 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4093 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p186 G) → (p344 G) → (¬p345 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4098 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4099 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p319 G) → (¬p320 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4100 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p320 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4101 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p397 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4102 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p320 G) → (¬p321 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4103 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p321 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4104 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p398 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4105 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p321 G) → (¬p322 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4106 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p322 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4107 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p399 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4108 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p322 G) → (¬p323 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4109 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p323 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4110 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p400 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4111 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p323 G) → (¬p324 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4112 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p324 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4113 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p401 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4114 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p187 G) → (p324 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4115 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p187 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4118 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p397 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4119 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p325 G) → (¬p326 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4120 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p326 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4121 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p398 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4122 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p326 G) → (¬p327 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4123 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p327 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4124 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p399 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4125 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p327 G) → (¬p328 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4126 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p328 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4127 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p400 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4128 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p328 G) → (¬p329 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4129 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p329 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4130 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p401 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4131 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p329 G) → (¬p330 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4132 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p330 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4133 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p188 G) → (p402 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4134 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p188 G) → (p330 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4137 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p331 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4139 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p189 G) → (p331 G) → (¬p332 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4140 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p332 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4141 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p399 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4142 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p189 G) → (p332 G) → (¬p333 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4143 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p333 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4144 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p400 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4145 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p189 G) → (p333 G) → (¬p334 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4146 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p334 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4147 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p401 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4148 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p189 G) → (p334 G) → (¬p335 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4149 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p335 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4150 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p402 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4151 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p189 G) → (p335 G) → (¬p336 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4152 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p189 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4154 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4156 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p337 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4158 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p190 G) → (p337 G) → (¬p338 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4159 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p338 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4161 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p190 G) → (p338 G) → (¬p339 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4162 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p339 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4163 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p401 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4164 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p190 G) → (p339 G) → (¬p340 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4165 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p340 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4166 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p402 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4167 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p190 G) → (p340 G) → (¬p341 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4168 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4169 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p190 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4171 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (¬p398 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4172 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4174 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p343 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4177 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p344 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4180 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p345 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4182 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p191 G) → (p345 G) → (¬p346 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4183 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4184 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4185 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p191 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4189 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p403 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4190 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p192 G) → (p326 G) → (¬p327 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4191 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p327 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4192 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p404 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4193 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p192 G) → (p327 G) → (¬p328 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4194 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p328 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4195 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p405 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4196 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p192 G) → (p328 G) → (¬p329 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4197 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p329 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4198 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p406 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4199 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p192 G) → (p329 G) → (¬p330 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4200 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p330 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4201 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p407 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4202 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p192 G) → (p330 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4203 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p192 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4210 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p193 G) → (p332 G) → (¬p333 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4211 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p333 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4212 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p405 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4213 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p193 G) → (p333 G) → (¬p334 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4214 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p334 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4215 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p406 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4216 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p193 G) → (p334 G) → (¬p335 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4217 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p335 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4218 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p407 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4219 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p193 G) → (p335 G) → (¬p336 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4220 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p336 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4221 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p193 G) → (p408 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4222 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p193 G) → (p336 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4228 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p338 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4230 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p194 G) → (p338 G) → (¬p339 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4231 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p339 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4232 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p406 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4233 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p194 G) → (p339 G) → (¬p340 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4234 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p340 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4235 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p407 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4236 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p194 G) → (p340 G) → (¬p341 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4237 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p341 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4238 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p408 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4239 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p194 G) → (p341 G) → (¬p342 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4240 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p194 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4244 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p343 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4247 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p344 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4250 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p345 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4253 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p346 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4254 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p408 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4255 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p195 G) → (p346 G) → (¬p347 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4256 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4257 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p195 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4264 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p410 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4265 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p196 G) → (p333 G) → (¬p334 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4266 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p334 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4267 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p411 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4268 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p196 G) → (p334 G) → (¬p335 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4269 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p335 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4270 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p412 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4271 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p196 G) → (p335 G) → (¬p336 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4272 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p336 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4273 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p413 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4274 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p196 G) → (p336 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4275 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p196 G) → (p414 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4281 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p410 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4283 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p339 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4284 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p411 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4285 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p197 G) → (p339 G) → (¬p340 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4286 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p340 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4287 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p412 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4288 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p197 G) → (p340 G) → (¬p341 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4289 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p341 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4290 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p413 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4291 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p197 G) → (p341 G) → (¬p342 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4292 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p342 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4293 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p197 G) → (p414 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4294 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p197 G) → (p342 G) → (p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4298 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p198 G) → (p410 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case05x07K17

