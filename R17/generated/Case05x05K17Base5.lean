import Case05x05K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h1846 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p169 G) → (¬p171 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p171 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1848 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p202 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1849 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p171 G) → (¬p173 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1850 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p173 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1851 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p203 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1852 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p173 G) → (¬p175 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1853 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p175 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1854 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p204 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1855 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p175 G) → (¬p177 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p177 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1857 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p205 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1858 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p177 G) → (¬p179 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1859 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p179 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1860 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p206 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1863 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1864 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1866 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p183 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1867 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p201 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1869 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p184 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1870 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p202 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1872 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p185 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1873 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p203 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1874 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p57 G) → (p185 G) → (¬p186 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1875 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p186 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1876 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p204 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1877 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p57 G) → (p186 G) → (¬p187 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p187 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1879 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p205 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1881 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p188 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1884 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1885 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p57 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1886 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (¬p167 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1887 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p167 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1888 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p207 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1889 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p167 G) → (¬p169 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1890 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p169 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1891 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p208 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1892 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p169 G) → (¬p171 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1893 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p171 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1894 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p209 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1895 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p171 G) → (¬p173 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1896 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p173 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1897 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p210 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p173 G) → (¬p175 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1899 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p175 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p211 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p175 G) → (¬p177 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1902 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p177 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p212 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1904 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p177 G) → (¬p179 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p179 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1906 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p213 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1907 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p179 G) → (¬p181 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1908 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p181 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1909 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p58 G) → (p214 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1910 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p58 G) → (p181 G) → (p214 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1912 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (¬p183 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1913 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p183 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1915 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p183 G) → (¬p184 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1916 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p184 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1917 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p209 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1918 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p184 G) → (¬p185 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1919 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p185 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1920 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p210 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1921 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p185 G) → (¬p186 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1922 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p186 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1923 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p211 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1924 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p186 G) → (¬p187 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p187 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1926 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p212 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1927 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p187 G) → (¬p188 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1928 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p188 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1929 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p213 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1930 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p188 G) → (¬p189 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1931 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p189 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1932 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p214 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1933 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p59 G) → (p189 G) → (¬p190 G) → (p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1934 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p59 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1936 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p183 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1938 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p183 G) → (¬p184 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1939 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p184 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1940 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p216 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1941 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p184 G) → (¬p185 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1942 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p185 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1943 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p217 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1944 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p185 G) → (¬p186 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p186 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1946 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p218 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1947 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p186 G) → (¬p187 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1948 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p187 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1949 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p219 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1950 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p187 G) → (¬p188 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p188 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1952 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p220 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1953 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p188 G) → (¬p189 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1954 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p189 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p221 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p189 G) → (¬p190 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1957 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p190 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1958 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p60 G) → (p222 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p60 G) → (p190 G) → (p222 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1960 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1961 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p135 G) → (¬p137 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1962 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p137 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1963 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p231 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1964 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p137 G) → (¬p139 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1965 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p139 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1966 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p232 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1967 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p139 G) → (¬p141 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1968 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p141 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1969 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p233 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1970 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p141 G) → (¬p143 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1971 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p143 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1972 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p234 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1973 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p143 G) → (¬p145 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1974 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p145 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1975 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p235 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1976 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p61 G) → (p145 G) → (¬p147 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1977 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p147 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1978 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p236 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1980 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p149 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1981 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p237 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1983 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p61 G) → (p238 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1984 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (¬p151 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1985 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p151 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1986 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p231 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1987 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p151 G) → (¬p153 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1988 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p153 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1989 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p232 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1990 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p153 G) → (¬p155 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1991 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p155 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1992 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p233 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1993 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p155 G) → (¬p157 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1994 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p157 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1995 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p234 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1996 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p157 G) → (¬p159 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1997 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p159 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p235 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p159 G) → (¬p161 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2000 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p161 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2001 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p236 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p161 G) → (¬p163 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2003 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p163 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2004 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p237 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2005 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p62 G) → (p163 G) → (¬p165 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2006 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p165 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2007 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p62 G) → (p238 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2009 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2010 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (¬p167 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2011 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p167 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2012 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p232 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p167 G) → (¬p169 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2014 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p169 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2015 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p233 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2016 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p169 G) → (¬p171 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2017 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p171 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2018 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p234 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2019 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p171 G) → (¬p173 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p173 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2021 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p235 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p173 G) → (¬p175 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p175 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p236 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p175 G) → (¬p177 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p177 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p237 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p177 G) → (¬p179 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p179 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p238 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p63 G) → (p179 G) → (¬p181 G) → (p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2032 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p63 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2033 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2034 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2035 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (¬p183 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2036 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p183 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2037 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p233 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2038 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p183 G) → (¬p184 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2039 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p184 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2040 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p234 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p184 G) → (¬p185 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p185 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2043 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p235 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2044 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p185 G) → (¬p186 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p186 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2046 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p236 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p186 G) → (¬p187 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p187 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2049 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p237 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p187 G) → (¬p188 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p188 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2053 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p64 G) → (p188 G) → (¬p189 G) → (p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2054 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2055 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p64 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2056 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2057 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p151 G) → (¬p153 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2058 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p153 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2059 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p239 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2060 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p153 G) → (¬p155 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2061 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p155 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2062 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p240 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2063 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p155 G) → (¬p157 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2064 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p157 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2065 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p241 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p157 G) → (¬p159 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p159 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p242 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2069 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p159 G) → (¬p161 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2070 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p161 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2071 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p243 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2072 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p65 G) → (p161 G) → (¬p163 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p163 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2074 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p244 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2076 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p165 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2077 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p245 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2079 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p65 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2080 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (¬p167 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2081 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p167 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2082 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p239 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2083 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p167 G) → (¬p169 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2084 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p169 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2085 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p240 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2086 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p169 G) → (¬p171 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p171 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2088 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p241 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2089 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p171 G) → (¬p173 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2090 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p173 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2091 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p242 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p173 G) → (¬p175 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2093 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p175 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2094 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p243 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2095 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p175 G) → (¬p177 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2096 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p177 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2097 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p244 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2098 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p177 G) → (¬p179 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2099 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p179 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2100 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p245 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2101 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p66 G) → (p179 G) → (¬p181 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2102 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p66 G) → (p181 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

end Green28R16.Case05x05K17

