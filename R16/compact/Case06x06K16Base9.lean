import Case06x06K16Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h3804 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p204 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3812 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p350 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3813 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p375 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3815 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p351 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3816 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p376 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3817 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p205 G) → (p351 G) → (¬p352 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3818 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p352 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3819 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p205 G) → (p377 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3820 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p205 G) → (p352 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3826 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p206 G) → (p354 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3829 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p206 G) → (p355 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3832 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p206 G) → (p356 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3834 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p206 G) → (p356 G) → (¬p357 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3835 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p206 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3843 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p207 G) → (p355 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3845 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p207 G) → (p355 G) → (¬p356 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3846 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p207 G) → (p356 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3847 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p207 G) → (p381 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3848 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p207 G) → (p356 G) → (¬p357 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3849 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p207 G) → (p357 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3850 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p207 G) → (p382 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3851 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p207 G) → (p357 G) → (p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3853 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p208 G) → (p333 G) → (¬p334 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3856 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p208 G) → (p334 G) → (¬p335 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3859 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p208 G) → (p335 G) → (¬p336 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3862 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p208 G) → (p336 G) → (¬p337 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3865 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p208 G) → (p337 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3867 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (¬p338 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3870 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (p338 G) → (¬p339 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3873 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (p339 G) → (¬p340 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3876 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (p340 G) → (¬p341 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3879 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (p341 G) → (¬p342 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3882 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p209 G) → (p342 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3884 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p210 G) → (¬p343 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3887 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p210 G) → (p343 G) → (¬p344 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3890 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p210 G) → (p344 G) → (¬p345 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3893 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p210 G) → (p345 G) → (¬p346 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3896 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p210 G) → (p346 G) → (¬p347 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3900 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p211 G) → (¬p348 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3903 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p211 G) → (p348 G) → (¬p349 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3906 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p211 G) → (p349 G) → (¬p350 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3909 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p211 G) → (p350 G) → (¬p351 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3918 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p212 G) → (p353 G) → (¬p354 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3930 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p340 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3931 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p394 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3932 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p213 G) → (p340 G) → (¬p341 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3934 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p395 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3935 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p213 G) → (p341 G) → (¬p342 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3936 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p342 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3937 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p396 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3938 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p213 G) → (p342 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3939 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p213 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3946 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p214 G) → (p344 G) → (¬p345 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3948 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p214 G) → (p395 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3949 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p214 G) → (p345 G) → (¬p346 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3951 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p214 G) → (p396 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3952 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p214 G) → (p346 G) → (¬p347 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3953 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p214 G) → (p347 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3954 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p214 G) → (p397 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3955 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p214 G) → (p347 G) → (p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3963 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p215 G) → (p349 G) → (¬p350 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3964 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p215 G) → (p350 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3966 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p215 G) → (p350 G) → (¬p351 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3967 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p215 G) → (p351 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3969 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p215 G) → (p351 G) → (¬p352 G) → (p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3970 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p215 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3977 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p216 G) → (p354 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3980 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p216 G) → (p355 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3983 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p216 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3984 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p216 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3994 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p217 G) → (p400 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3995 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p217 G) → (p346 G) → (¬p347 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3997 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p217 G) → (p401 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3998 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p217 G) → (p347 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3999 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p217 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4006 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p218 G) → (p349 G) → (¬p350 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4007 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p218 G) → (p350 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4009 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p218 G) → (p350 G) → (¬p351 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4012 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p218 G) → (p351 G) → (¬p352 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4013 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p218 G) → (p352 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4015 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p218 G) → (p352 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4021 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p219 G) → (p354 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4024 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p219 G) → (p355 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4027 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p219 G) → (p356 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4029 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p219 G) → (p356 G) → (¬p357 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4030 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p219 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4040 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p220 G) → (p405 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4041 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p220 G) → (p351 G) → (¬p352 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4042 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p220 G) → (p352 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4043 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p220 G) → (p406 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4044 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p220 G) → (p352 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4045 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p220 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4053 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p355 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4054 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p405 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4055 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p221 G) → (p355 G) → (¬p356 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4056 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p356 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4057 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p406 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4058 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p221 G) → (p356 G) → (¬p357 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4059 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p357 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4060 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p221 G) → (p407 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4061 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p221 G) → (p357 G) → (p407 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4070 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p222 G) → (p356 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4071 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p222 G) → (p410 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4073 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p222 G) → (p357 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4074 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p222 G) → (p411 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4076 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p222 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4077 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (¬p363 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4080 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (p363 G) → (¬p364 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4083 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (p364 G) → (¬p365 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4086 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (p365 G) → (¬p366 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4089 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (p366 G) → (¬p367 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4092 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p223 G) → (p367 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=1) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4094 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p224 G) → (¬p368 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4097 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p224 G) → (p368 G) → (¬p369 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4100 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p224 G) → (p369 G) → (¬p370 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4103 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p224 G) → (p370 G) → (¬p371 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4106 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p224 G) → (p371 G) → (¬p372 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4113 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p225 G) → (p373 G) → (¬p374 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4116 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p225 G) → (p374 G) → (¬p375 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4119 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p225 G) → (p375 G) → (¬p376 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4131 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p226 G) → (p379 G) → (¬p380 G) → (p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4153 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p228 G) → (p369 G) → (¬p370 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4155 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p228 G) → (p395 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4156 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p228 G) → (p370 G) → (¬p371 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4158 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p228 G) → (p396 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4159 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p228 G) → (p371 G) → (¬p372 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4160 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p228 G) → (p372 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4161 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p228 G) → (p397 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4162 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p228 G) → (p372 G) → (p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=2) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4170 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p229 G) → (p374 G) → (¬p375 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4171 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p229 G) → (p375 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4172 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p229 G) → (p396 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4173 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p229 G) → (p375 G) → (¬p376 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4174 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p229 G) → (p376 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4175 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p229 G) → (p397 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4176 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p229 G) → (p376 G) → (¬p377 G) → (p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4177 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p229 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4187 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p230 G) → (p380 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4190 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p230 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4191 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p230 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4202 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p231 G) → (p385 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=5) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4203 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p231 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4204 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p231 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4211 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p232 G) → (p374 G) → (¬p375 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4213 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p232 G) → (p400 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4214 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p232 G) → (p375 G) → (¬p376 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4216 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p232 G) → (p401 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4217 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p232 G) → (p376 G) → (¬p377 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4219 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p232 G) → (p402 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4220 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p232 G) → (p377 G) → (p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=3) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4232 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p233 G) → (p381 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4234 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p233 G) → (p381 G) → (¬p382 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4235 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p233 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4242 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p234 G) → (p384 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4245 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p234 G) → (p385 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4248 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p234 G) → (p386 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4249 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p234 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4258 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p235 G) → (p405 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4259 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p235 G) → (p380 G) → (¬p381 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4260 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p235 G) → (p381 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4261 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p235 G) → (p406 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4262 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p235 G) → (p381 G) → (¬p382 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4263 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p235 G) → (p382 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4264 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p235 G) → (p407 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4265 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p235 G) → (p382 G) → (p407 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=4) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4271 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p236 G) → (p384 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4274 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p236 G) → (p385 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4277 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p236 G) → (p386 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4279 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p236 G) → (p386 G) → (¬p387 G) → (p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4280 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p236 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=5) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4286 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p409 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4288 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p385 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4289 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p410 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4291 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p386 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4292 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p411 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4294 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p387 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4295 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p237 G) → (p412 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4296 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p237 G) → (p387 G) → (p412 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=4) (j:=5) (k:=5) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4301 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4304 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4305 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4306 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4308 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4309 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4310 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4311 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4312 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 2 + G.y 1 = G.x 3 + G.y 0) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4313 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 3 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4316 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4317 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4318 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4321 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 4 + G.y 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4322 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4325 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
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

theorem h4326 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4327 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4329 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4332 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4334 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4335 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4336 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4338 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 4 + G.y 4 = G.x 5 + G.y 3) → (G.x 2 + G.y 4 = G.x 5 + G.y 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4342 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4343 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4344 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4345 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4346 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4348 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 5 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4350 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4353 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4354 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4360 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 0) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4362 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4363 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4367 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 1 = G.x 4 + G.y 0) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  omega

theorem h4369 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4370 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4376 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 1 + G.y 5 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h4377 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4382 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 4 + G.y 5 = G.x 5 + G.y 4) → (G.x 2 + G.y 5 = G.x 5 + G.y 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4389 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4391 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 5 + G.y 1) → (G.x 3 + G.y 5 = G.x 5 + G.y 3) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4392 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 2 + G.y 3 = G.x 3 + G.y 0) → (G.x 2 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5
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

theorem h4393 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 5 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4395 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 0) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4398 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4399 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have x4_5 := G.xStrict (i:=4) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4402 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 2 = G.x 4 + G.y 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4403 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4404 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4405 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h4407 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4408 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 1 + G.y 4 = G.x 4 + G.y 0) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h4409 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 4 + G.y 0) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4411 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 4 + G.y 0) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4412 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4413 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 3 + G.y 3 = G.x 5 + G.y 1) → (G.x 3 + G.y 4 = G.x 5 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_5 := G.xStrict (i:=3) (j:=5) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4414 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h4415 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h4416 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 4 + G.y 0) → (G.x 2 + G.y 4 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case06x06K16

