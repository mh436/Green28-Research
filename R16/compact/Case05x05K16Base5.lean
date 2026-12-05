import Case05x05K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h1828 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1829 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1830 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p146 G) → (¬p148 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1831 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p148 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1832 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p223 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1833 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p148 G) → (¬p150 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1834 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p150 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1835 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p224 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1836 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p150 G) → (¬p152 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1837 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p152 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1838 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p225 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p152 G) → (¬p154 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1840 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p154 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1841 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p226 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p154 G) → (¬p156 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p156 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p227 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p65 G) → (p156 G) → (¬p158 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p158 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1847 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p228 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1849 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p65 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1850 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (¬p160 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1851 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p160 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1852 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p223 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p160 G) → (¬p162 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1854 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p162 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1855 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p224 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1856 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p162 G) → (¬p164 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1857 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p164 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1858 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p225 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p164 G) → (¬p166 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1860 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p166 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1861 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p226 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p166 G) → (¬p168 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1863 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p168 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1864 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p227 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1865 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p168 G) → (¬p170 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1866 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p170 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1867 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p228 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1868 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p170 G) → (¬p172 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1869 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p172 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1870 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p66 G) → (p229 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p66 G) → (p172 G) → (p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1874 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p174 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1876 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p174 G) → (¬p175 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1877 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p175 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1878 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p225 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1879 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p175 G) → (¬p176 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1880 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p176 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1881 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p226 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1882 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p176 G) → (¬p177 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1883 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p177 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1884 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p227 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1885 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p177 G) → (¬p178 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1886 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p178 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1887 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p228 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1888 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p178 G) → (¬p179 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1889 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p179 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1890 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p229 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1891 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p67 G) → (p179 G) → (¬p180 G) → (p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1892 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p67 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1893 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1895 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p162 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1896 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p230 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1897 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p162 G) → (¬p164 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1898 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p164 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1899 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p231 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1900 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p164 G) → (¬p166 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1901 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p166 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1902 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p232 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1903 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p166 G) → (¬p168 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1904 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p168 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1905 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p233 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1906 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p168 G) → (¬p170 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1907 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p170 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1908 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p234 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1909 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p170 G) → (¬p172 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1910 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p172 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1911 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p235 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1912 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p68 G) → (p172 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1913 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p68 G) → (p236 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1918 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p175 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1919 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p231 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1920 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p175 G) → (¬p176 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p176 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1922 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p232 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1923 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p176 G) → (¬p177 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1924 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p177 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1925 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p233 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1926 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p177 G) → (¬p178 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p178 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1928 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p234 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1929 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p178 G) → (¬p179 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1930 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p179 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1931 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p235 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1932 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p179 G) → (¬p180 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p180 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1934 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p69 G) → (p236 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1935 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p69 G) → (p180 G) → (p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1939 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p237 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1940 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p175 G) → (¬p176 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1941 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p176 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1942 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p238 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1943 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p176 G) → (¬p177 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p177 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1945 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p239 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1946 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p177 G) → (¬p178 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1947 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p178 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1948 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p240 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1949 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p178 G) → (¬p179 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1950 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p179 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1951 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p241 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1952 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p179 G) → (¬p180 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1953 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p180 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1954 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p242 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1955 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p70 G) → (p180 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1956 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p70 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1959 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p71 G) → (p134 G) → (¬p136 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1962 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p71 G) → (p136 G) → (¬p138 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1965 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p71 G) → (p138 G) → (¬p140 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1968 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p71 G) → (p140 G) → (¬p142 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1978 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p146 G) → (¬p148 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1981 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p148 G) → (¬p150 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1984 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p150 G) → (¬p152 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1987 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p152 G) → (¬p154 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1990 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p154 G) → (¬p156 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1993 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p156 G) → (¬p158 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1996 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p72 G) → (p158 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1998 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (¬p160 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2001 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p160 G) → (¬p162 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2004 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p162 G) → (¬p164 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2007 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p164 G) → (¬p166 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2010 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p166 G) → (¬p168 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2013 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p168 G) → (¬p170 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2016 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p170 G) → (¬p172 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2019 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p73 G) → (p172 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2030 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p74 G) → (p176 G) → (¬p177 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p74 G) → (p177 G) → (¬p178 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2036 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p74 G) → (p178 G) → (¬p179 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2039 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p74 G) → (p179 G) → (¬p180 G) → (p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2041 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2042 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (¬p148 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2045 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p258 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p152 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2048 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p259 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p154 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2051 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p260 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p156 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2054 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p261 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2055 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p75 G) → (p156 G) → (¬p158 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2056 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p158 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2057 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p262 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2058 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p75 G) → (p158 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2059 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2060 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p75 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2061 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2063 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p162 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2064 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p258 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2065 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p162 G) → (¬p164 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2066 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p164 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2067 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p259 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2068 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p164 G) → (¬p166 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2069 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p166 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2070 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p260 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2071 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p166 G) → (¬p168 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2072 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p168 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2073 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p261 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2074 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p168 G) → (¬p170 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2075 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p170 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2076 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p262 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2077 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p170 G) → (¬p172 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2078 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p172 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2079 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p263 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2080 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p76 G) → (p172 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2081 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p76 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2086 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p175 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2087 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p259 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p175 G) → (¬p176 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2089 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p176 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2090 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p260 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2091 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p176 G) → (¬p177 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2092 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p177 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p261 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2094 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p177 G) → (¬p178 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2095 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p178 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2096 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p262 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2097 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p178 G) → (¬p179 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2098 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p179 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2099 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p263 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2100 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p179 G) → (¬p180 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p180 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2102 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p77 G) → (p264 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2103 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p77 G) → (p180 G) → (p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2104 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2105 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (¬p162 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2108 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p265 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2110 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p166 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2111 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p266 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p78 G) → (p166 G) → (¬p168 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2113 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p168 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2114 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p267 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2116 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p170 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2117 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p268 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2119 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p172 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2120 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p269 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2122 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2123 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p78 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2127 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p265 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2129 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p176 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p266 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2131 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p79 G) → (p176 G) → (¬p177 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p177 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p267 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p79 G) → (p177 G) → (¬p178 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p178 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p268 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p79 G) → (p178 G) → (¬p179 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p179 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p269 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p79 G) → (p179 G) → (¬p180 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2141 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p180 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2142 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p270 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2143 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p79 G) → (p180 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2144 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p79 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2146 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (¬p175 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2149 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p272 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2152 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p273 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2155 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p274 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2158 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p275 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2161 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p276 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2162 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p80 G) → (p180 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2163 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p277 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2164 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p80 G) → (p278 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2165 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (¬p188 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2166 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p188 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2167 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p216 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2168 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p188 G) → (¬p189 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p189 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2170 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p81 G) → (p217 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2171 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p81 G) → (p189 G) → (¬p190 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x05K16

