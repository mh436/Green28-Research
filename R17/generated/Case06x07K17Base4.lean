import Case06x07K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h1873 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p54 G) → (p389 G) → (¬p391 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1876 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p54 G) → (p391 G) → (¬p393 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1879 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p54 G) → (p393 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1884 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p55 G) → (p387 G) → (¬p389 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1887 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p55 G) → (p389 G) → (¬p391 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1890 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p55 G) → (p391 G) → (¬p393 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1893 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p55 G) → (p393 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1895 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p56 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1896 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p56 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1909 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p57 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1910 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p57 G) → (p345 G) → (¬p347 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1912 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p57 G) → (p434 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1921 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p57 G) → (p437 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p58 G) → (¬p355 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1925 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p355 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1926 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p434 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1927 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p58 G) → (p355 G) → (¬p357 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1928 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p357 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1929 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p435 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1932 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p436 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1935 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p58 G) → (p437 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1940 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p59 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1941 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p59 G) → (¬p365 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1942 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p59 G) → (p365 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1945 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p59 G) → (p367 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (¬p434 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1956 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (¬p435 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1957 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p60 G) → (¬p375 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1958 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (p375 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1960 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p60 G) → (p375 G) → (¬p377 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1961 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (p377 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1964 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (p379 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1967 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p60 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1972 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p61 G) → (¬p385 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1975 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p61 G) → (p385 G) → (¬p387 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1982 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p62 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1983 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p62 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1986 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p62 G) → (p439 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1989 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p62 G) → (p440 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1992 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p62 G) → (p441 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1996 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p63 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1997 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p63 G) → (p355 G) → (¬p357 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1999 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p63 G) → (p439 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2000 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p63 G) → (p357 G) → (¬p359 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2002 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p63 G) → (p440 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2005 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p63 G) → (p441 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2008 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p63 G) → (p442 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2011 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p64 G) → (¬p365 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2012 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p64 G) → (p365 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2013 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p64 G) → (p439 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2014 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p64 G) → (p365 G) → (¬p367 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2015 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p64 G) → (p367 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2016 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p64 G) → (p440 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2017 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p64 G) → (p367 G) → (¬p369 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2018 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p64 G) → (p369 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (¬p439 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2028 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p65 G) → (¬p375 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2029 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p375 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p440 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p65 G) → (p375 G) → (¬p377 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p377 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2033 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p441 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2034 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p65 G) → (p377 G) → (¬p379 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2035 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p379 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2036 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p442 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2037 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p65 G) → (p379 G) → (¬p381 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2038 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p65 G) → (p381 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2044 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p66 G) → (¬p385 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2047 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p66 G) → (p385 G) → (¬p387 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2050 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p66 G) → (p387 G) → (¬p389 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2053 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p66 G) → (p389 G) → (¬p391 G) → (p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2056 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p67 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2057 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p67 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2058 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p67 G) → (p357 G) → (¬p359 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2060 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p67 G) → (p444 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2061 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p67 G) → (p359 G) → (¬p361 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2063 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p67 G) → (p445 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p67 G) → (p446 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2070 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2071 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p68 G) → (p365 G) → (¬p367 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2072 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (p367 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2073 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (p444 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2074 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p68 G) → (p367 G) → (¬p369 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2075 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (p369 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2076 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (p445 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2077 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p68 G) → (p369 G) → (¬p371 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2079 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p68 G) → (p446 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2085 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p69 G) → (¬p375 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2086 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p375 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2087 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p444 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p69 G) → (p375 G) → (¬p377 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2089 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p377 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2090 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p445 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2091 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p69 G) → (p377 G) → (¬p379 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2092 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p379 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p446 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2094 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p69 G) → (p379 G) → (¬p381 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2095 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p381 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2096 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p447 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2097 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p69 G) → (p381 G) → (¬p383 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2099 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p69 G) → (p448 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2102 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p70 G) → (¬p385 G) → (p444 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2105 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p70 G) → (p385 G) → (¬p387 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2108 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p70 G) → (p387 G) → (¬p389 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2111 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p70 G) → (p389 G) → (¬p391 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2114 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p70 G) → (p391 G) → (¬p393 G) → (p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2116 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p71 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2117 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p71 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2118 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p71 G) → (p367 G) → (¬p369 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2120 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p71 G) → (p449 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2121 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p71 G) → (p369 G) → (¬p371 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p71 G) → (p450 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2124 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p71 G) → (p371 G) → (¬p373 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2130 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2131 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p72 G) → (p375 G) → (¬p377 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2133 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p449 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p72 G) → (p377 G) → (¬p379 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p379 G) → (¬p450 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p450 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p72 G) → (p379 G) → (¬p381 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p381 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p451 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p72 G) → (p381 G) → (¬p383 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2142 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p72 G) → (p452 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2148 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p73 G) → (p385 G) → (¬p387 G) → (p449 G) → (¬p450 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p73 G) → (p387 G) → (¬p389 G) → (p450 G) → (¬p451 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2154 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p73 G) → (p389 G) → (¬p391 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2157 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p73 G) → (p391 G) → (¬p393 G) → (p452 G) → (¬p453 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2160 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p73 G) → (p393 G) → (p453 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2161 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2162 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2164 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p379 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p454 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2166 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p74 G) → (p379 G) → (¬p381 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2168 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p455 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2169 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p74 G) → (p381 G) → (¬p383 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2171 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p456 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2173 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p457 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2174 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p74 G) → (p458 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2176 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p75 G) → (p385 G) → (¬p387 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2179 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p75 G) → (p387 G) → (¬p389 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p75 G) → (p389 G) → (¬p391 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2185 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p75 G) → (p391 G) → (¬p393 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2188 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p75 G) → (p393 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2195 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p76 G) → (p389 G) → (¬p391 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2198 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p76 G) → (p391 G) → (¬p393 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2201 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p76 G) → (p393 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2206 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p77 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2217 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p78 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2218 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p78 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2219 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p78 G) → (p347 G) → (¬p349 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2221 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p78 G) → (p469 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2229 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p78 G) → (p472 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2231 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p79 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2232 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p79 G) → (p355 G) → (¬p357 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2233 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p79 G) → (p357 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2234 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p79 G) → (p469 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2235 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p79 G) → (p357 G) → (¬p359 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2237 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p79 G) → (p470 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2243 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p79 G) → (p472 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2246 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p80 G) → (¬p365 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2247 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p365 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2248 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p469 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2249 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p80 G) → (p365 G) → (¬p367 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2250 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p367 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2251 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p470 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2252 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p80 G) → (p367 G) → (¬p369 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2254 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p471 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2257 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p80 G) → (p472 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2262 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p81 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2263 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p81 G) → (¬p375 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2264 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p81 G) → (p375 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2266 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p81 G) → (p375 G) → (¬p377 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2267 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p81 G) → (p377 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2269 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p81 G) → (p377 G) → (¬p379 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p82 G) → (¬p385 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2282 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p82 G) → (p385 G) → (¬p387 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p82 G) → (p387 G) → (¬p389 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2288 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p82 G) → (p389 G) → (¬p391 G) → (p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2291 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2292 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (¬p347 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2293 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2296 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (p474 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2299 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (p475 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (p476 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2302 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p83 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2304 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2305 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2306 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p84 G) → (p357 G) → (¬p359 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2308 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (p474 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2309 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p84 G) → (p359 G) → (¬p361 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2311 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (p475 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2314 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (p476 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2316 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p84 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2319 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p85 G) → (p365 G) → (¬p367 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2320 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p367 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2321 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p474 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2322 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p85 G) → (p367 G) → (¬p369 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2323 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p369 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p475 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2325 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p85 G) → (p369 G) → (¬p371 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p476 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p85 G) → (p477 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2333 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p86 G) → (¬p375 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2334 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p375 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2335 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p474 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p86 G) → (p375 G) → (¬p377 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2337 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p377 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p475 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p86 G) → (p377 G) → (¬p379 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2340 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p379 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2341 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p476 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p86 G) → (p379 G) → (¬p381 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p381 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p86 G) → (p477 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p86 G) → (p381 G) → (¬p383 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p87 G) → (¬p385 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2353 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p87 G) → (p385 G) → (¬p387 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2356 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p87 G) → (p387 G) → (¬p389 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2359 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p87 G) → (p389 G) → (¬p391 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2362 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p87 G) → (p391 G) → (¬p393 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2364 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2365 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2366 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2367 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p88 G) → (p359 G) → (¬p361 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2369 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (p479 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2370 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p88 G) → (p361 G) → (¬p363 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (p480 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2374 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (p481 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2376 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p88 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2377 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2378 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2379 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p89 G) → (p367 G) → (¬p369 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2380 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (p369 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2381 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (p479 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2382 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p89 G) → (p369 G) → (¬p371 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2384 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (p480 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2385 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p89 G) → (p371 G) → (¬p373 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2387 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p89 G) → (p481 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case06x07K17

