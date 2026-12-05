import Case04x07K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h1788 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p59 G) → (¬p216 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1791 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p59 G) → (p216 G) → (¬p218 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1794 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p59 G) → (p218 G) → (¬p220 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1797 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p59 G) → (p220 G) → (¬p222 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1800 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p59 G) → (p222 G) → (¬p224 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1804 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1805 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (¬p162 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1808 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p292 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1810 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p166 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1811 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p293 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1814 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p294 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p295 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p296 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1822 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1823 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p60 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1824 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (¬p174 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1827 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p292 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1828 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p61 G) → (p176 G) → (¬p178 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p178 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1830 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p293 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p61 G) → (p178 G) → (¬p180 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1832 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p180 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1833 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p294 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1835 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p182 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1836 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p295 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p296 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p297 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1844 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p61 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1847 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p292 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1848 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p188 G) → (¬p190 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1849 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p190 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1850 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p293 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1851 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p190 G) → (¬p192 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1852 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p192 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1853 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p294 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1854 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p192 G) → (¬p194 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1855 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p194 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1856 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p295 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1857 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p194 G) → (¬p196 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p196 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1859 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p296 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1860 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p196 G) → (¬p198 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p198 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1862 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p297 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1863 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p62 G) → (p198 G) → (¬p200 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1865 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p62 G) → (p298 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1867 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (¬p292 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1869 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p202 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1870 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p293 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p63 G) → (p202 G) → (¬p204 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1872 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p204 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1873 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p294 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1874 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p63 G) → (p204 G) → (¬p206 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1875 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p206 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1876 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p295 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1877 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p63 G) → (p206 G) → (¬p208 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p208 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1879 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p296 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1880 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p63 G) → (p208 G) → (¬p210 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1881 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p210 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1882 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p297 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1883 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p63 G) → (p210 G) → (¬p212 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1884 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p212 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1885 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p63 G) → (p298 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1893 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p64 G) → (p216 G) → (¬p218 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1896 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p64 G) → (p218 G) → (¬p220 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1899 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p64 G) → (p220 G) → (¬p222 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1902 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p64 G) → (p222 G) → (¬p224 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p64 G) → (p224 G) → (¬p226 G) → (p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1908 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (¬p174 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1909 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (¬p176 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1912 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p299 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1915 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p300 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1916 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p65 G) → (p180 G) → (¬p182 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1918 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p301 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1921 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p302 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p303 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1926 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p304 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1927 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p65 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1928 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1931 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p299 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1932 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p66 G) → (p190 G) → (¬p192 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p192 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1934 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p300 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1935 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p66 G) → (p192 G) → (¬p194 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1936 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p194 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1937 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p301 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1938 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p66 G) → (p194 G) → (¬p196 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1939 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p196 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1940 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p302 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1942 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p198 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1943 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p303 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1944 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p66 G) → (p198 G) → (¬p200 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1946 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p304 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1948 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p66 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1951 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p299 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1953 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p204 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1954 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p300 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1955 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p67 G) → (p204 G) → (¬p206 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1956 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p206 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1957 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p301 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1958 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p67 G) → (p206 G) → (¬p208 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1959 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p208 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1960 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p302 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1961 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p67 G) → (p208 G) → (¬p210 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1962 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p210 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1963 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p303 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1964 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p67 G) → (p210 G) → (¬p212 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1965 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p212 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1966 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p304 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1967 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p67 G) → (p212 G) → (¬p214 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1969 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p67 G) → (p305 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1978 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p68 G) → (p218 G) → (¬p220 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1981 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p68 G) → (p220 G) → (¬p222 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1984 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p68 G) → (p222 G) → (¬p224 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1987 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p68 G) → (p224 G) → (¬p226 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1990 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p68 G) → (p226 G) → (¬p228 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1992 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1993 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (¬p190 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1996 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p306 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p307 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p308 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2003 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p69 G) → (p196 G) → (¬p198 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2005 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p309 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2008 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p310 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2010 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2011 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p69 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2012 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2015 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p306 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2018 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p307 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2019 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p70 G) → (p206 G) → (¬p208 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p208 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2021 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p308 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p70 G) → (p208 G) → (¬p210 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p210 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p309 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p70 G) → (p210 G) → (¬p212 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p212 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p310 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p70 G) → (p212 G) → (¬p214 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2030 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p311 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2032 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p70 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2042 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p71 G) → (p220 G) → (¬p222 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p71 G) → (p222 G) → (¬p224 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p71 G) → (p224 G) → (¬p226 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p71 G) → (p226 G) → (¬p228 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p71 G) → (p228 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2055 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2056 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2059 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p313 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p314 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2065 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p315 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p72 G) → (p210 G) → (¬p212 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p212 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p316 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2069 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p72 G) → (p212 G) → (¬p214 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p317 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2074 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p72 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2085 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p73 G) → (p222 G) → (¬p224 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2088 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p73 G) → (p224 G) → (¬p226 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2091 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p73 G) → (p226 G) → (¬p228 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2094 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p73 G) → (p228 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2116 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p75 G) → (¬p159 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2117 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p159 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2118 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p236 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2119 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p75 G) → (p159 G) → (¬p161 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2120 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p161 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2121 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p237 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2122 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p75 G) → (p161 G) → (¬p163 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p163 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2124 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p238 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2125 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p75 G) → (p163 G) → (¬p165 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p165 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2127 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p239 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2129 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p167 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p240 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2132 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p75 G) → (p169 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2138 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2139 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p76 G) → (¬p173 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2140 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p173 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2141 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p237 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2142 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p76 G) → (p173 G) → (¬p175 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2143 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p175 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2144 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p238 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2145 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p76 G) → (p175 G) → (¬p177 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2146 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p177 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2147 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p239 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2148 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p76 G) → (p177 G) → (¬p179 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2149 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p179 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2150 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p240 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2152 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p181 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2153 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p241 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2155 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p76 G) → (p183 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2159 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2160 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2161 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p77 G) → (¬p187 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2162 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p187 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p238 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p77 G) → (p187 G) → (¬p189 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2165 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p189 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2166 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p239 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2167 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p77 G) → (p189 G) → (¬p191 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2168 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p191 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2169 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p240 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2171 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p193 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2174 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p195 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2177 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p77 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2179 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2180 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2181 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2183 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p201 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2185 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p78 G) → (p201 G) → (¬p203 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2186 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p203 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2187 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p240 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2188 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p78 G) → (p203 G) → (¬p205 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2189 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p205 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2192 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p207 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2195 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2196 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p78 G) → (p211 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2198 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2200 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2201 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2202 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p79 G) → (¬p215 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2203 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p215 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2206 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p217 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2209 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p219 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2212 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2213 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p223 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2214 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p79 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2219 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2220 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2222 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (p229 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2225 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (p230 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2228 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2230 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p80 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2233 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (¬p173 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2234 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p173 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2235 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p243 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2236 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p173 G) → (¬p175 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x07K17

